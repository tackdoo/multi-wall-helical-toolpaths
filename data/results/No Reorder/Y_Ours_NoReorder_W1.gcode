; Pipeline: multi-wall with local infill, no helical, no reordering
; Source input: Y(GenBambu).gcode
; LayerHeight: 0.200000
; Wall count: 1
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
G0 X137.662003 Y129.716003 Z0.800000 F2400.000000
G1 E0.80000 F1800.00000
G1 X136.76700 Y182.59599 Z0.80000 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z0.80000 E0.58709 F2400.00000
G1 X119.87400 Y129.41499 Z0.80000 E1.74529 F2400.00000
G1 X119.98700 Y129.41701 Z0.80000 E0.00373 F2400.00000
G1 X137.66200 Y129.71600 Z0.80000 E0.58336 F2400.00000
G1 X137.66100 Y129.71600 Z0.80000 E0.00003 F2400.00000
; Layers: 4
G0 X137.66100 Y129.71600 Z1.00000 F2400.00000
G1 X136.76700 Y182.59599 Z1.00000 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z1.00000 E0.58709 F2400.00000
G1 X119.87400 Y129.41499 Z1.00000 E1.74529 F2400.00000
G1 X120.08000 Y129.41901 Z1.00000 E0.00680 F2400.00000
G1 X137.66100 Y129.71600 Z1.00000 E0.58026 F2400.00000
; Layers: 5
G0 X137.66100 Y129.71600 Z1.20000 F2400.00000
G1 X136.76601 Y182.59599 Z1.20000 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z1.20000 E0.58706 F2400.00000
G1 X119.87400 Y129.41499 Z1.20000 E1.74529 F2400.00000
G1 X120.17200 Y129.42000 Z1.20000 E0.00984 F2400.00000
G1 X137.66100 Y129.71600 Z1.20000 E0.57722 F2400.00000
; Layers: 6
G0 X137.66100 Y129.71600 Z1.40000 F2400.00000
G1 X136.76601 Y182.59599 Z1.40000 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z1.40000 E0.58706 F2400.00000
G1 X119.87400 Y129.41499 Z1.40000 E1.74529 F2400.00000
G1 X120.26400 Y129.42200 Z1.40000 E0.01287 F2400.00000
G1 X137.66100 Y129.71600 Z1.40000 E0.57418 F2400.00000
; Layers: 7
G0 X137.66100 Y129.71600 Z1.60000 F2400.00000
G1 X136.76601 Y182.59599 Z1.60000 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z1.60000 E0.58706 F2400.00000
G1 X119.87300 Y129.41499 Z1.60000 E1.74529 F2400.00000
G1 X120.35700 Y129.42300 Z1.60000 E0.01597 F2400.00000
G1 X137.66100 Y129.71600 Z1.60000 E0.57111 F2400.00000
; Layers: 8
G0 X137.66100 Y129.71600 Z1.80000 F2400.00000
G1 X136.76601 Y182.59599 Z1.80000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z1.80000 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z1.80000 E1.74529 F2400.00000
G1 X120.44900 Y129.42500 Z1.80000 E0.01901 F2400.00000
G1 X137.66100 Y129.71600 Z1.80000 E0.56808 F2400.00000
; Layers: 9
G0 X137.66100 Y129.71600 Z2.00000 F2400.00000
G1 X136.76601 Y182.59599 Z2.00000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.00000 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.00000 E1.74529 F2400.00000
G1 X120.54200 Y129.42599 Z2.00000 E0.02208 F2400.00000
G1 X137.66100 Y129.71600 Z2.00000 E0.56501 F2400.00000
; Layers: 10
G0 X137.66100 Y129.71600 Z2.20000 F2400.00000
G1 X136.76601 Y182.59599 Z2.20000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.20000 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.20000 E1.74529 F2400.00000
G1 X120.63400 Y129.42799 Z2.20000 E0.02512 F2400.00000
G1 X137.66100 Y129.71600 Z2.20000 E0.56197 F2400.00000
; Layers: 11
G0 X137.66100 Y129.71600 Z2.40000 F2400.00000
G1 X136.76601 Y182.59599 Z2.40000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.40000 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.40000 E1.74529 F2400.00000
G1 X120.72600 Y129.42999 Z2.40000 E0.02815 F2400.00000
G1 X137.66100 Y129.71600 Z2.40000 E0.55893 F2400.00000
; Layers: 12
G0 X137.66100 Y129.71600 Z2.60000 F2400.00000
G1 X136.76601 Y182.59599 Z2.60000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.60000 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.60000 E1.74529 F2400.00000
G1 X120.81900 Y129.43100 Z2.60000 E0.03122 F2400.00000
G1 X137.66100 Y129.71600 Z2.60000 E0.55587 F2400.00000
; Layers: 13
G0 X137.66100 Y129.71600 Z2.80000 F2400.00000
G1 X136.76601 Y182.59599 Z2.80000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.80000 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.80000 E1.74529 F2400.00000
G1 X120.91100 Y129.43300 Z2.80000 E0.03426 F2400.00000
G1 X137.66100 Y129.71600 Z2.80000 E0.55283 F2400.00000
G1 X137.66000 Y129.71600 Z2.80000 E0.00003 F2400.00000
; Layers: 14
G0 X137.66000 Y129.71600 Z3.00000 F2400.00000
G1 X136.76601 Y182.59599 Z3.00000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z3.00000 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z3.00000 E1.74529 F2400.00000
G1 X121.00300 Y129.43401 Z3.00000 E0.03730 F2400.00000
G1 X137.66000 Y129.71600 Z3.00000 E0.54976 F2400.00000
; Layers: 15
G0 X137.66000 Y129.71600 Z3.20000 F2400.00000
G1 X136.76500 Y182.59599 Z3.20000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z3.20000 E0.58706 F2400.00000
G1 X119.87300 Y129.41499 Z3.20000 E1.74529 F2400.00000
G1 X121.09600 Y129.43600 Z3.20000 E0.04036 F2400.00000
G1 X137.66000 Y129.71600 Z3.20000 E0.54669 F2400.00000
; Layers: 16
G0 X137.66000 Y129.71600 Z3.40000 F2400.00000
G1 X136.76500 Y182.59599 Z3.40000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z3.40000 E0.58706 F2400.00000
G1 X119.87300 Y129.41499 Z3.40000 E1.74529 F2400.00000
G1 X121.18800 Y129.43700 Z3.40000 E0.04340 F2400.00000
G1 X137.66000 Y129.71600 Z3.40000 E0.54365 F2400.00000
; Layers: 17
G0 X137.66000 Y129.71600 Z3.60000 F2400.00000
G1 X136.76500 Y182.59599 Z3.60000 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z3.60000 E0.58706 F2400.00000
G1 X119.87200 Y129.41499 Z3.60000 E1.74529 F2400.00000
G1 X121.28000 Y129.43900 Z3.60000 E0.04647 F2400.00000
G1 X137.66000 Y129.71600 Z3.60000 E0.54062 F2400.00000
; Layers: 18
G0 X137.66000 Y129.71600 Z3.80000 F2400.00000
G1 X136.76500 Y182.59599 Z3.80000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z3.80000 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z3.80000 E1.74529 F2400.00000
G1 X121.37300 Y129.44000 Z3.80000 E0.04954 F2400.00000
G1 X137.66000 Y129.71600 Z3.80000 E0.53755 F2400.00000
; Layers: 19
G0 X137.66000 Y129.71600 Z4.00000 F2400.00000
G1 X136.76500 Y182.59599 Z4.00000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.00000 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.00000 E1.74529 F2400.00000
G1 X121.46500 Y129.44200 Z4.00000 E0.05258 F2400.00000
G1 X137.66000 Y129.71600 Z4.00000 E0.53451 F2400.00000
; Layers: 20
G0 X137.66000 Y129.71600 Z4.20000 F2400.00000
G1 X136.76500 Y182.59599 Z4.20000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.20000 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.20000 E1.74529 F2400.00000
G1 X121.55700 Y129.44400 Z4.20000 E0.05561 F2400.00000
G1 X137.66000 Y129.71600 Z4.20000 E0.53147 F2400.00000
; Layers: 21
G0 X137.66000 Y129.71600 Z4.40000 F2400.00000
G1 X136.76500 Y182.59599 Z4.40000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.40000 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.40000 E1.74529 F2400.00000
G1 X121.65000 Y129.44501 Z4.40000 E0.05868 F2400.00000
G1 X137.66000 Y129.71600 Z4.40000 E0.52841 F2400.00000
; Layers: 22
G0 X137.66000 Y129.71600 Z4.60000 F2400.00000
G1 X136.76500 Y182.59599 Z4.60000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.60000 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.60000 E1.74529 F2400.00000
G1 X121.74200 Y129.44701 Z4.60000 E0.06172 F2400.00000
G1 X137.66000 Y129.71600 Z4.60000 E0.52537 F2400.00000
; Layers: 23
G0 X137.66000 Y129.71600 Z4.80000 F2400.00000
G1 X136.76500 Y182.59599 Z4.80000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.80000 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.80000 E1.74529 F2400.00000
G1 X121.83400 Y129.44800 Z4.80000 E0.06476 F2400.00000
G1 X137.66000 Y129.71600 Z4.80000 E0.52233 F2400.00000
G1 X137.65900 Y129.71600 Z4.80000 E0.00003 F2400.00000
; Layers: 24
G0 X137.65900 Y129.71600 Z5.00000 F2400.00000
G1 X136.76500 Y182.59599 Z5.00000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z5.00000 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z5.00000 E1.74529 F2400.00000
G1 X121.92700 Y129.45000 Z5.00000 E0.06782 F2400.00000
G1 X137.65900 Y129.71600 Z5.00000 E0.51923 F2400.00000
; Layers: 25
G0 X137.65900 Y129.71600 Z5.20000 F2400.00000
G1 X136.76401 Y182.59599 Z5.20000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z5.20000 E0.58706 F2400.00000
G1 X119.87200 Y129.41499 Z5.20000 E1.74529 F2400.00000
G1 X122.01900 Y129.45100 Z5.20000 E0.07086 F2400.00000
G1 X137.65900 Y129.71600 Z5.20000 E0.51619 F2400.00000
; Layers: 26
G0 X137.65900 Y129.71600 Z5.40000 F2400.00000
G1 X136.76401 Y182.59599 Z5.40000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z5.40000 E0.58706 F2400.00000
G1 X119.87200 Y129.41499 Z5.40000 E1.74529 F2400.00000
G1 X122.11200 Y129.45300 Z5.40000 E0.07393 F2400.00000
G1 X137.65900 Y129.71600 Z5.40000 E0.51312 F2400.00000
; Layers: 27
G0 X137.65900 Y129.71600 Z5.60000 F2400.00000
G1 X136.76401 Y182.59599 Z5.60000 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z5.60000 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z5.60000 E1.74529 F2400.00000
G1 X122.20400 Y129.45500 Z5.60000 E0.07700 F2400.00000
G1 X137.65900 Y129.71600 Z5.60000 E0.51009 F2400.00000
; Layers: 28
G0 X137.65900 Y129.71600 Z5.80000 F2400.00000
G1 X136.76401 Y182.59599 Z5.80000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z5.80000 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z5.80000 E1.74529 F2400.00000
G1 X122.29600 Y129.45599 Z5.80000 E0.08004 F2400.00000
G1 X137.65900 Y129.71600 Z5.80000 E0.50705 F2400.00000
; Layers: 29
G0 X137.65900 Y129.71600 Z6.00000 F2400.00000
G1 X136.76401 Y182.59599 Z6.00000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.00000 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.00000 E1.74529 F2400.00000
G1 X122.38900 Y129.45799 Z6.00000 E0.08311 F2400.00000
G1 X137.65900 Y129.71600 Z6.00000 E0.50398 F2400.00000
; Layers: 30
G0 X137.65900 Y129.71600 Z6.20000 F2400.00000
G1 X136.76401 Y182.59599 Z6.20000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.20000 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.20000 E1.74529 F2400.00000
G1 X122.48100 Y129.45900 Z6.20000 E0.08614 F2400.00000
G1 X137.65900 Y129.71600 Z6.20000 E0.50095 F2400.00000
; Layers: 31
G0 X137.65900 Y129.71600 Z6.40000 F2400.00000
G1 X136.76401 Y182.59599 Z6.40000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.40000 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.40000 E1.74529 F2400.00000
G1 X122.57300 Y129.46100 Z6.40000 E0.08918 F2400.00000
G1 X137.65900 Y129.71600 Z6.40000 E0.49791 F2400.00000
; Layers: 32
G0 X137.65900 Y129.71600 Z6.60000 F2400.00000
G1 X136.76401 Y182.59599 Z6.60000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.60000 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.60000 E1.74529 F2400.00000
G1 X122.66600 Y129.46201 Z6.60000 E0.09225 F2400.00000
G1 X137.65900 Y129.71600 Z6.60000 E0.49484 F2400.00000
; Layers: 33
G0 X137.65900 Y129.71600 Z6.80000 F2400.00000
G1 X136.76401 Y182.59599 Z6.80000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.80000 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.80000 E1.74529 F2400.00000
G1 X122.75800 Y129.46400 Z6.80000 E0.09528 F2400.00000
G1 X137.65900 Y129.71600 Z6.80000 E0.49180 F2400.00000
G1 X137.65800 Y129.71600 Z6.80000 E0.00003 F2400.00000
; Layers: 34
G0 X137.65800 Y129.71600 Z7.00000 F2400.00000
G1 X136.76401 Y182.59599 Z7.00000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.00000 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z7.00000 E1.74529 F2400.00000
G1 X122.85000 Y129.46500 Z7.00000 E0.09832 F2400.00000
G1 X137.65800 Y129.71600 Z7.00000 E0.48873 F2400.00000
; Layers: 35
G0 X137.65800 Y129.71600 Z7.20000 F2400.00000
G1 X136.76300 Y182.59599 Z7.20000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.20000 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z7.20000 E1.74529 F2400.00000
G1 X122.94300 Y129.46700 Z7.20000 E0.10139 F2400.00000
G1 X137.65800 Y129.71600 Z7.20000 E0.48566 F2400.00000
; Layers: 36
G0 X137.65800 Y129.71600 Z7.40000 F2400.00000
G1 X136.76300 Y182.59599 Z7.40000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.40000 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z7.40000 E1.74529 F2400.00000
G1 X123.03500 Y129.46899 Z7.40000 E0.10443 F2400.00000
G1 X137.65800 Y129.71600 Z7.40000 E0.48263 F2400.00000
; Layers: 37
G0 X137.65800 Y129.71600 Z7.60000 F2400.00000
G1 X136.76300 Y182.59599 Z7.60000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.60000 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z7.60000 E1.74529 F2400.00000
G1 X123.12700 Y129.47000 Z7.60000 E0.10746 F2400.00000
G1 X137.65800 Y129.71600 Z7.60000 E0.47959 F2400.00000
; Layers: 38
G0 X137.65800 Y129.71600 Z7.80000 F2400.00000
G1 X136.76300 Y182.59599 Z7.80000 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.80000 E0.58706 F2400.00000
G1 X119.87000 Y129.41499 Z7.80000 E1.74529 F2400.00000
G1 X123.22000 Y129.47200 Z7.80000 E0.11057 F2400.00000
G1 X137.65800 Y129.71600 Z7.80000 E0.47652 F2400.00000
; Layers: 39
G0 X137.65800 Y129.71600 Z8.00000 F2400.00000
G1 X136.76300 Y182.59599 Z8.00000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.00000 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.00000 E1.74529 F2400.00000
G1 X123.31200 Y129.47301 Z8.00000 E0.11360 F2400.00000
G1 X137.65800 Y129.71600 Z8.00000 E0.47349 F2400.00000
; Layers: 40
G0 X137.65800 Y129.71600 Z8.20000 F2400.00000
G1 X136.76300 Y182.59599 Z8.20000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.20000 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.20000 E1.74529 F2400.00000
G1 X123.40500 Y129.47501 Z8.20000 E0.11667 F2400.00000
G1 X137.65800 Y129.71600 Z8.20000 E0.47042 F2400.00000
; Layers: 41
G0 X137.65800 Y129.71600 Z8.40000 F2400.00000
G1 X136.76300 Y182.59599 Z8.40000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.40000 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.40000 E1.74529 F2400.00000
G1 X123.49700 Y129.47600 Z8.40000 E0.11971 F2400.00000
G1 X137.65800 Y129.71600 Z8.40000 E0.46738 F2400.00000
; Layers: 42
G0 X137.65800 Y129.71600 Z8.60000 F2400.00000
G1 X136.76300 Y182.59599 Z8.60000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.60000 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.60000 E1.74529 F2400.00000
G1 X123.58900 Y129.47800 Z8.60000 E0.12274 F2400.00000
G1 X137.65800 Y129.71600 Z8.60000 E0.46434 F2400.00000
; Layers: 43
G0 X137.65800 Y129.71600 Z8.80000 F2400.00000
G1 X136.76300 Y182.59599 Z8.80000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.80000 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.80000 E1.74529 F2400.00000
G1 X123.68200 Y129.48000 Z8.80000 E0.12581 F2400.00000
G1 X137.65800 Y129.71600 Z8.80000 E0.46127 F2400.00000
; Layers: 44
G0 X137.65800 Y129.71600 Z9.00000 F2400.00000
G1 X136.76300 Y182.59599 Z9.00000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.00000 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z9.00000 E1.74529 F2400.00000
G1 X123.77400 Y129.48100 Z9.00000 E0.12885 F2400.00000
G1 X137.65800 Y129.71600 Z9.00000 E0.45824 F2400.00000
G1 X137.65700 Y129.71600 Z9.00000 E0.00003 F2400.00000
; Layers: 45
G0 X137.65700 Y129.71600 Z9.20000 F2400.00000
G1 X136.76300 Y182.59599 Z9.20000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.20000 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z9.20000 E1.74529 F2400.00000
G1 X123.86600 Y129.48300 Z9.20000 E0.13189 F2400.00000
G1 X137.65700 Y129.71600 Z9.20000 E0.45517 F2400.00000
; Layers: 46
G0 X137.65700 Y129.71600 Z9.40000 F2400.00000
G1 X136.76199 Y182.59599 Z9.40000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.40000 E0.58705 F2400.00000
G1 X119.87000 Y129.41499 Z9.40000 E1.74529 F2400.00000
G1 X123.95900 Y129.48399 Z9.40000 E0.13496 F2400.00000
G1 X137.65700 Y129.71600 Z9.40000 E0.45210 F2400.00000
; Layers: 47
G0 X137.65700 Y129.71600 Z9.60000 F2400.00000
G1 X136.76199 Y182.59599 Z9.60000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.60000 E0.58705 F2400.00000
G1 X119.87000 Y129.41499 Z9.60000 E1.74529 F2400.00000
G1 X124.05100 Y129.48599 Z9.60000 E0.13799 F2400.00000
G1 X137.65700 Y129.71600 Z9.60000 E0.44906 F2400.00000
; Layers: 48
G0 X137.65700 Y129.71600 Z9.80000 F2400.00000
G1 X136.76199 Y182.59599 Z9.80000 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.80000 E0.58705 F2400.00000
G1 X119.86900 Y129.41499 Z9.80000 E1.74529 F2400.00000
G1 X124.14300 Y129.48700 Z9.80000 E0.14106 F2400.00000
G1 X137.65700 Y129.71600 Z9.80000 E0.44603 F2400.00000
; Layers: 49
G0 X137.65700 Y129.71600 Z10.00000 F2400.00000
G1 X136.76199 Y182.59599 Z10.00000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.00000 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.00000 E1.74529 F2400.00000
G1 X124.23600 Y129.48900 Z10.00000 E0.14413 F2400.00000
G1 X137.65700 Y129.71600 Z10.00000 E0.44296 F2400.00000
; Layers: 50
G0 X137.65700 Y129.71600 Z10.20000 F2400.00000
G1 X136.76199 Y182.59599 Z10.20000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.20000 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.20000 E1.74529 F2400.00000
G1 X124.32800 Y129.49001 Z10.20000 E0.14717 F2400.00000
G1 X137.65700 Y129.71600 Z10.20000 E0.43992 F2400.00000
; Layers: 51
G0 X137.65700 Y129.71600 Z10.40000 F2400.00000
G1 X136.76199 Y182.59599 Z10.40000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.40000 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.40000 E1.74529 F2400.00000
G1 X124.42000 Y129.49200 Z10.40000 E0.15020 F2400.00000
G1 X137.65700 Y129.71600 Z10.40000 E0.43688 F2400.00000
; Layers: 52
G0 X137.65700 Y129.71600 Z10.60000 F2400.00000
G1 X136.76199 Y182.59599 Z10.60000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.60000 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.60000 E1.74529 F2400.00000
G1 X124.51300 Y129.49400 Z10.60000 E0.15327 F2400.00000
G1 X137.65700 Y129.71600 Z10.60000 E0.43381 F2400.00000
; Layers: 53
G0 X137.65700 Y129.71600 Z10.80000 F2400.00000
G1 X136.76199 Y182.59599 Z10.80000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.80000 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.80000 E1.74529 F2400.00000
G1 X124.60500 Y129.49500 Z10.80000 E0.15631 F2400.00000
G1 X137.65700 Y129.71600 Z10.80000 E0.43078 F2400.00000
; Layers: 54
G0 X137.65700 Y129.71600 Z11.00000 F2400.00000
G1 X136.76199 Y182.59599 Z11.00000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.00000 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z11.00000 E1.74529 F2400.00000
G1 X124.69700 Y129.49699 Z11.00000 E0.15935 F2400.00000
G1 X137.65700 Y129.71600 Z11.00000 E0.42774 F2400.00000
G1 X137.65601 Y129.71600 Z11.00000 E0.00003 F2400.00000
; Layers: 55
G0 X137.65601 Y129.71600 Z11.20000 F2400.00000
G1 X136.76199 Y182.59599 Z11.20000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.20000 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z11.20000 E1.74529 F2400.00000
G1 X124.79000 Y129.49800 Z11.20000 E0.16242 F2400.00000
G1 X137.65601 Y129.71600 Z11.20000 E0.42464 F2400.00000
; Layers: 56
G0 X137.65601 Y129.71600 Z11.40000 F2400.00000
G1 X136.76100 Y182.59599 Z11.40000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.40000 E0.58706 F2400.00000
G1 X119.86900 Y129.41499 Z11.40000 E1.74529 F2400.00000
G1 X124.88200 Y129.50000 Z11.40000 E0.16545 F2400.00000
G1 X137.65601 Y129.71600 Z11.40000 E0.42160 F2400.00000
; Layers: 57
G0 X137.65601 Y129.71600 Z11.60000 F2400.00000
G1 X136.76100 Y182.59599 Z11.60000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.60000 E0.58706 F2400.00000
G1 X119.86900 Y129.41499 Z11.60000 E1.74529 F2400.00000
G1 X124.97500 Y129.50101 Z11.60000 E0.16852 F2400.00000
G1 X137.65601 Y129.71600 Z11.60000 E0.41853 F2400.00000
; Layers: 58
G0 X137.65601 Y129.71600 Z11.80000 F2400.00000
G1 X136.76100 Y182.59599 Z11.80000 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.80000 E0.58706 F2400.00000
G1 X119.86800 Y129.41499 Z11.80000 E1.74529 F2400.00000
G1 X125.06700 Y129.50301 Z11.80000 E0.17159 F2400.00000
G1 X137.65601 Y129.71600 Z11.80000 E0.41550 F2400.00000
; Layers: 59
G0 X137.65601 Y129.71600 Z12.00000 F2400.00000
G1 X136.76100 Y182.59599 Z12.00000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.00000 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.00000 E1.74529 F2400.00000
G1 X125.15900 Y129.50500 Z12.00000 E0.17463 F2400.00000
G1 X137.65601 Y129.71600 Z12.00000 E0.41246 F2400.00000
; Layers: 60
G0 X137.65601 Y129.71600 Z12.20000 F2400.00000
G1 X136.76100 Y182.59599 Z12.20000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.20000 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.20000 E1.74529 F2400.00000
G1 X125.25200 Y129.50600 Z12.20000 E0.17770 F2400.00000
G1 X137.65601 Y129.71600 Z12.20000 E0.40939 F2400.00000
; Layers: 61
G0 X137.65601 Y129.71600 Z12.40000 F2400.00000
G1 X136.76100 Y182.59599 Z12.40000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.40000 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.40000 E1.74529 F2400.00000
G1 X125.34400 Y129.50800 Z12.40000 E0.18073 F2400.00000
G1 X137.65601 Y129.71600 Z12.40000 E0.40635 F2400.00000
; Layers: 62
G0 X137.65601 Y129.71600 Z12.60000 F2400.00000
G1 X136.76100 Y182.59599 Z12.60000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.60000 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.60000 E1.74529 F2400.00000
G1 X125.43600 Y129.50900 Z12.60000 E0.18377 F2400.00000
G1 X137.65601 Y129.71600 Z12.60000 E0.40332 F2400.00000
; Layers: 63
G0 X137.65601 Y129.71600 Z12.80000 F2400.00000
G1 X136.76100 Y182.59599 Z12.80000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.80000 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.80000 E1.74529 F2400.00000
G1 X125.52900 Y129.51100 Z12.80000 E0.18684 F2400.00000
G1 X137.65601 Y129.71600 Z12.80000 E0.40025 F2400.00000
; Layers: 64
G0 X137.65601 Y129.71600 Z13.00000 F2400.00000
G1 X136.76100 Y182.59599 Z13.00000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.00000 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z13.00000 E1.74529 F2400.00000
G1 X125.62100 Y129.51199 Z13.00000 E0.18988 F2400.00000
G1 X137.65601 Y129.71600 Z13.00000 E0.39721 F2400.00000
G1 X137.65500 Y129.71600 Z13.00000 E0.00003 F2400.00000
; Layers: 65
G0 X137.65500 Y129.71600 Z13.20000 F2400.00000
G1 X136.76100 Y182.59599 Z13.20000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.20000 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z13.20000 E1.74529 F2400.00000
G1 X125.71300 Y129.51401 Z13.20000 E0.19291 F2400.00000
G1 X137.65500 Y129.71600 Z13.20000 E0.39414 F2400.00000
; Layers: 66
G0 X137.65500 Y129.71600 Z13.40000 F2400.00000
G1 X136.75999 Y182.59599 Z13.40000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.40000 E0.58705 F2400.00000
G1 X119.86800 Y129.41499 Z13.40000 E1.74529 F2400.00000
G1 X125.80600 Y129.51601 Z13.40000 E0.19598 F2400.00000
G1 X137.65500 Y129.71600 Z13.40000 E0.39107 F2400.00000
; Layers: 67
G0 X137.65500 Y129.71600 Z13.60000 F2400.00000
G1 X136.75999 Y182.59599 Z13.60000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.60000 E0.58705 F2400.00000
G1 X119.86800 Y129.41499 Z13.60000 E1.74529 F2400.00000
G1 X125.89800 Y129.51700 Z13.60000 E0.19902 F2400.00000
G1 X137.65500 Y129.71600 Z13.60000 E0.38804 F2400.00000
; Layers: 68
G0 X137.65500 Y129.71600 Z13.80000 F2400.00000
G1 X136.75999 Y182.59599 Z13.80000 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.80000 E0.58705 F2400.00000
G1 X119.86700 Y129.41499 Z13.80000 E1.74529 F2400.00000
G1 X125.99000 Y129.51900 Z13.80000 E0.20209 F2400.00000
G1 X137.65500 Y129.71600 Z13.80000 E0.38500 F2400.00000
; Layers: 69
G0 X137.65500 Y129.71600 Z14.00000 F2400.00000
G1 X136.75999 Y182.59599 Z14.00000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.00000 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.00000 E1.74529 F2400.00000
G1 X126.08300 Y129.52000 Z14.00000 E0.20516 F2400.00000
G1 X137.65500 Y129.71600 Z14.00000 E0.38193 F2400.00000
; Layers: 70
G0 X137.65500 Y129.71600 Z14.20000 F2400.00000
G1 X136.75999 Y182.59599 Z14.20000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.20000 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.20000 E1.74529 F2400.00000
G1 X126.17500 Y129.52200 Z14.20000 E0.20819 F2400.00000
G1 X137.65500 Y129.71600 Z14.20000 E0.37889 F2400.00000
; Layers: 71
G0 X137.65500 Y129.71600 Z14.40000 F2400.00000
G1 X136.75999 Y182.59599 Z14.40000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.40000 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.40000 E1.74529 F2400.00000
G1 X126.26800 Y129.52299 Z14.40000 E0.21126 F2400.00000
G1 X137.65500 Y129.71600 Z14.40000 E0.37583 F2400.00000
; Layers: 72
G0 X137.65500 Y129.71600 Z14.60000 F2400.00000
G1 X136.75999 Y182.59599 Z14.60000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.60000 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.60000 E1.74529 F2400.00000
G1 X126.36000 Y129.52499 Z14.60000 E0.21430 F2400.00000
G1 X137.65500 Y129.71600 Z14.60000 E0.37279 F2400.00000
; Layers: 73
G0 X137.65500 Y129.71600 Z14.80000 F2400.00000
G1 X136.75999 Y182.59599 Z14.80000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.80000 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.80000 E1.74529 F2400.00000
G1 X126.45200 Y129.52600 Z14.80000 E0.21734 F2400.00000
G1 X137.65500 Y129.71600 Z14.80000 E0.36975 F2400.00000
; Layers: 74
G0 X137.65500 Y129.71600 Z15.00000 F2400.00000
G1 X136.75999 Y182.59599 Z15.00000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.00000 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z15.00000 E1.74529 F2400.00000
G1 X126.54500 Y129.52800 Z15.00000 E0.22041 F2400.00000
G1 X137.65500 Y129.71600 Z15.00000 E0.36668 F2400.00000
G1 X137.65401 Y129.71600 Z15.00000 E0.00003 F2400.00000
; Layers: 75
G0 X137.65401 Y129.71600 Z15.20000 F2400.00000
G1 X136.75999 Y182.59599 Z15.20000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.20000 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z15.20000 E1.74529 F2400.00000
G1 X126.63700 Y129.53000 Z15.20000 E0.22344 F2400.00000
G1 X137.65401 Y129.71600 Z15.20000 E0.36361 F2400.00000
; Layers: 76
G0 X137.65401 Y129.71600 Z15.40000 F2400.00000
G1 X136.75900 Y182.59599 Z15.40000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.40000 E0.58706 F2400.00000
G1 X119.86700 Y129.41499 Z15.40000 E1.74529 F2400.00000
G1 X126.72900 Y129.53101 Z15.40000 E0.22648 F2400.00000
G1 X137.65401 Y129.71600 Z15.40000 E0.36058 F2400.00000
; Layers: 77
G0 X137.65401 Y129.71600 Z15.60000 F2400.00000
G1 X136.75900 Y182.59599 Z15.60000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.60000 E0.58706 F2400.00000
G1 X119.86700 Y129.41499 Z15.60000 E1.74529 F2400.00000
G1 X126.82200 Y129.53300 Z15.60000 E0.22955 F2400.00000
G1 X137.65401 Y129.71600 Z15.60000 E0.35751 F2400.00000
; Layers: 78
G0 X137.65401 Y129.71600 Z15.80000 F2400.00000
G1 X136.75900 Y182.59599 Z15.80000 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.80000 E0.58706 F2400.00000
G1 X119.86600 Y129.41499 Z15.80000 E1.74529 F2400.00000
G1 X126.91400 Y129.53400 Z15.80000 E0.23262 F2400.00000
G1 X137.65401 Y129.71600 Z15.80000 E0.35447 F2400.00000
; Layers: 79
G0 X137.65401 Y129.71600 Z16.00000 F2400.00000
G1 X136.75900 Y182.59599 Z16.00000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.00000 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.00000 E1.74529 F2400.00000
G1 X127.00600 Y129.53600 Z16.00000 E0.23565 F2400.00000
G1 X137.65401 Y129.71600 Z16.00000 E0.35143 F2400.00000
; Layers: 80
G0 X137.65401 Y129.71600 Z16.20000 F2400.00000
G1 X136.75900 Y182.59599 Z16.20000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.20000 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.20000 E1.74529 F2400.00000
G1 X127.09900 Y129.53700 Z16.20000 E0.23872 F2400.00000
G1 X137.65401 Y129.71600 Z16.20000 E0.34837 F2400.00000
; Layers: 81
G0 X137.65401 Y129.71600 Z16.40000 F2400.00000
G1 X136.75900 Y182.59599 Z16.40000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.40000 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.40000 E1.74529 F2400.00000
G1 X127.19100 Y129.53900 Z16.40000 E0.24176 F2400.00000
G1 X137.65401 Y129.71600 Z16.40000 E0.34533 F2400.00000
; Layers: 82
G0 X137.65401 Y129.71600 Z16.60000 F2400.00000
G1 X136.75900 Y182.59599 Z16.60000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.60000 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.60000 E1.74529 F2400.00000
G1 X127.28300 Y129.54100 Z16.60000 E0.24480 F2400.00000
G1 X137.65401 Y129.71600 Z16.60000 E0.34229 F2400.00000
; Layers: 83
G0 X137.65401 Y129.71600 Z16.80000 F2400.00000
G1 X136.75900 Y182.59599 Z16.80000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.80000 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.80000 E1.74529 F2400.00000
G1 X127.37600 Y129.54201 Z16.80000 E0.24787 F2400.00000
G1 X137.65401 Y129.71600 Z16.80000 E0.33922 F2400.00000
; Layers: 84
G0 X137.65401 Y129.71600 Z17.00000 F2400.00000
G1 X136.75900 Y182.59599 Z17.00000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.00000 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z17.00000 E1.74529 F2400.00000
G1 X127.46800 Y129.54401 Z17.00000 E0.25090 F2400.00000
G1 X137.65401 Y129.71600 Z17.00000 E0.33619 F2400.00000
G1 X137.65300 Y129.71600 Z17.00000 E0.00003 F2400.00000
; Layers: 85
G0 X137.65300 Y129.71600 Z17.20000 F2400.00000
G1 X136.75900 Y182.59599 Z17.20000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.20000 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z17.20000 E1.74529 F2400.00000
G1 X127.56000 Y129.54500 Z17.20000 E0.25394 F2400.00000
G1 X137.65300 Y129.71600 Z17.20000 E0.33312 F2400.00000
; Layers: 86
G0 X137.65300 Y129.71600 Z17.40000 F2400.00000
G1 X136.75800 Y182.59599 Z17.40000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.40000 E0.58705 F2400.00000
G1 X119.86600 Y129.41499 Z17.40000 E1.74529 F2400.00000
G1 X127.65300 Y129.54700 Z17.40000 E0.25701 F2400.00000
G1 X137.65300 Y129.71600 Z17.40000 E0.33005 F2400.00000
; Layers: 87
G0 X137.65300 Y129.71600 Z17.60000 F2400.00000
G1 X136.75800 Y182.59599 Z17.60000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.60000 E0.58705 F2400.00000
G1 X119.86600 Y129.41499 Z17.60000 E1.74529 F2400.00000
G1 X127.74500 Y129.54800 Z17.60000 E0.26004 F2400.00000
G1 X137.65300 Y129.71600 Z17.60000 E0.32701 F2400.00000
; Layers: 88
G0 X137.65300 Y129.71600 Z17.80000 F2400.00000
G1 X136.75800 Y182.59599 Z17.80000 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.80000 E0.58705 F2400.00000
G1 X119.86500 Y129.41499 Z17.80000 E1.74529 F2400.00000
G1 X127.83800 Y129.55000 Z17.80000 E0.26315 F2400.00000
G1 X137.65300 Y129.71600 Z17.80000 E0.32394 F2400.00000
; Layers: 89
G0 X137.65300 Y129.71600 Z18.00000 F2400.00000
G1 X136.75800 Y182.59599 Z18.00000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.00000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.00000 E1.74529 F2400.00000
G1 X127.93000 Y129.55099 Z18.00000 E0.26618 F2400.00000
G1 X137.65300 Y129.71600 Z18.00000 E0.32091 F2400.00000
; Layers: 90
G0 X137.65300 Y129.71600 Z18.20000 F2400.00000
G1 X136.75800 Y182.59599 Z18.20000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.20000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.20000 E1.74529 F2400.00000
G1 X128.02200 Y129.55299 Z18.20000 E0.26922 F2400.00000
G1 X137.65300 Y129.71600 Z18.20000 E0.31787 F2400.00000
; Layers: 91
G0 X137.65300 Y129.71600 Z18.40000 F2400.00000
G1 X136.75800 Y182.59599 Z18.40000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.40000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.40000 E1.74529 F2400.00000
G1 X128.11501 Y129.55499 Z18.40000 E0.27229 F2400.00000
G1 X137.65300 Y129.71600 Z18.40000 E0.31480 F2400.00000
; Layers: 92
G0 X137.65300 Y129.71600 Z18.60000 F2400.00000
G1 X136.75800 Y182.59599 Z18.60000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.60000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.60000 E1.74529 F2400.00000
G1 X128.20700 Y129.55600 Z18.60000 E0.27533 F2400.00000
G1 X137.65300 Y129.71600 Z18.60000 E0.31176 F2400.00000
; Layers: 93
G0 X137.65300 Y129.71600 Z18.80000 F2400.00000
G1 X136.75800 Y182.59599 Z18.80000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.80000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.80000 E1.74529 F2400.00000
G1 X128.29900 Y129.55800 Z18.80000 E0.27836 F2400.00000
G1 X137.65300 Y129.71600 Z18.80000 E0.30873 F2400.00000
; Layers: 94
G0 X137.65300 Y129.71600 Z19.00000 F2400.00000
G1 X136.75800 Y182.59599 Z19.00000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.00000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z19.00000 E1.74529 F2400.00000
G1 X128.39200 Y129.55901 Z19.00000 E0.28143 F2400.00000
G1 X137.65300 Y129.71600 Z19.00000 E0.30566 F2400.00000
; Layers: 95
G0 X137.65300 Y129.71600 Z19.20000 F2400.00000
G1 X136.75800 Y182.59599 Z19.20000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.20000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z19.20000 E1.74529 F2400.00000
G1 X128.48399 Y129.56100 Z19.20000 E0.28447 F2400.00000
G1 X137.65300 Y129.71600 Z19.20000 E0.30262 F2400.00000
G1 X137.65199 Y129.71600 Z19.20000 E0.00003 F2400.00000
; Layers: 96
G0 X137.65199 Y129.71600 Z19.40000 F2400.00000
G1 X136.75800 Y182.59599 Z19.40000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.40000 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z19.40000 E1.74529 F2400.00000
G1 X128.57600 Y129.56200 Z19.40000 E0.28750 F2400.00000
G1 X137.65199 Y129.71600 Z19.40000 E0.29955 F2400.00000
; Layers: 97
G0 X137.65199 Y129.71600 Z19.60000 F2400.00000
G1 X136.75700 Y182.59599 Z19.60000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.60000 E0.58706 F2400.00000
G1 X119.86500 Y129.41499 Z19.60000 E1.74529 F2400.00000
G1 X128.66901 Y129.56400 Z19.60000 E0.29057 F2400.00000
G1 X137.65199 Y129.71600 Z19.60000 E0.29648 F2400.00000
; Layers: 98
G0 X137.65199 Y129.71600 Z19.80000 F2400.00000
G1 X136.75700 Y182.59599 Z19.80000 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.80000 E0.58706 F2400.00000
G1 X119.86400 Y129.41499 Z19.80000 E1.74529 F2400.00000
G1 X128.75600 Y129.56500 Z19.80000 E0.29348 F2400.00000
G1 X137.65199 Y129.71600 Z19.80000 E0.29361 F2400.00000
; Layers: 99
G0 X137.65199 Y129.71600 Z20.00000 F2400.00000
G1 X136.75700 Y182.59599 Z20.00000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.00000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.00000 E1.74529 F2400.00000
G1 X128.66299 Y129.56400 Z20.00000 E0.29041 F2400.00000
G1 X137.65199 Y129.71600 Z20.00000 E0.29668 F2400.00000
; Layers: 100
G0 X137.65199 Y129.71600 Z20.20000 F2400.00000
G1 X136.75700 Y182.59599 Z20.20000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.20000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.20000 E1.74529 F2400.00000
G1 X128.57001 Y129.56200 Z20.20000 E0.28734 F2400.00000
G1 X137.65199 Y129.71600 Z20.20000 E0.29975 F2400.00000
; Layers: 101
G0 X137.65199 Y129.71600 Z20.40000 F2400.00000
G1 X136.75700 Y182.59599 Z20.40000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.40000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.40000 E1.74529 F2400.00000
G1 X128.47800 Y129.56100 Z20.40000 E0.28430 F2400.00000
G1 X137.65199 Y129.71600 Z20.40000 E0.30279 F2400.00000
; Layers: 102
G0 X137.65199 Y129.71600 Z20.60000 F2400.00000
G1 X136.75700 Y182.59599 Z20.60000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.60000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.60000 E1.74529 F2400.00000
G1 X128.38499 Y129.55901 Z20.60000 E0.28123 F2400.00000
G1 X137.65199 Y129.71600 Z20.60000 E0.30585 F2400.00000
; Layers: 103
G0 X137.65199 Y129.71600 Z20.80000 F2400.00000
G1 X136.75700 Y182.59599 Z20.80000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.80000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.80000 E1.74529 F2400.00000
G1 X128.29300 Y129.55800 Z20.80000 E0.27820 F2400.00000
G1 X137.65199 Y129.71600 Z20.80000 E0.30889 F2400.00000
; Layers: 104
G0 X137.65199 Y129.71600 Z21.00000 F2400.00000
G1 X136.75700 Y182.59599 Z21.00000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.00000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z21.00000 E1.74529 F2400.00000
G1 X128.20000 Y129.55600 Z21.00000 E0.27513 F2400.00000
G1 X137.65199 Y129.71600 Z21.00000 E0.31196 F2400.00000
; Layers: 105
G0 X137.65199 Y129.71600 Z21.20000 F2400.00000
G1 X136.75700 Y182.59599 Z21.20000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.20000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z21.20000 E1.74529 F2400.00000
G1 X128.10699 Y129.55400 Z21.20000 E0.27206 F2400.00000
G1 X137.65199 Y129.71600 Z21.20000 E0.31503 F2400.00000
G1 X137.65100 Y129.71600 Z21.20000 E0.00003 F2400.00000
; Layers: 106
G0 X137.65100 Y129.71600 Z21.40000 F2400.00000
G1 X136.75700 Y182.59599 Z21.40000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.40000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z21.40000 E1.74529 F2400.00000
G1 X128.01500 Y129.55299 Z21.40000 E0.26902 F2400.00000
G1 X137.65100 Y129.71600 Z21.40000 E0.31803 F2400.00000
; Layers: 107
G0 X137.65100 Y129.71600 Z21.60000 F2400.00000
G1 X136.75600 Y182.59599 Z21.60000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.60000 E0.58705 F2400.00000
G1 X119.86400 Y129.41499 Z21.60000 E1.74529 F2400.00000
G1 X127.92200 Y129.55099 Z21.60000 E0.26595 F2400.00000
G1 X137.65100 Y129.71600 Z21.60000 E0.32110 F2400.00000
; Layers: 108
G0 X137.65100 Y129.71600 Z21.80000 F2400.00000
G1 X136.75600 Y182.59599 Z21.80000 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.80000 E0.58705 F2400.00000
G1 X119.86300 Y129.41499 Z21.80000 E1.74529 F2400.00000
G1 X127.82900 Y129.55000 Z21.80000 E0.26292 F2400.00000
G1 X137.65100 Y129.71600 Z21.80000 E0.32417 F2400.00000
; Layers: 109
G0 X137.65100 Y129.71600 Z22.00000 F2400.00000
G1 X136.75600 Y182.59599 Z22.00000 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.00000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.00000 E1.74529 F2400.00000
G1 X127.73700 Y129.54800 Z22.00000 E0.25988 F2400.00000
G1 X137.65100 Y129.71600 Z22.00000 E0.32721 F2400.00000
; Layers: 110
G0 X137.65100 Y129.71600 Z22.20000 F2400.00000
G1 X136.75600 Y182.59599 Z22.20000 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.20000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.20000 E1.74529 F2400.00000
G1 X127.64400 Y129.54700 Z22.20000 E0.25681 F2400.00000
G1 X137.65100 Y129.71600 Z22.20000 E0.33028 F2400.00000
; Layers: 111
G0 X137.65100 Y129.71600 Z22.40000 F2400.00000
G1 X136.75600 Y182.59599 Z22.40000 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.40000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.40000 E1.74529 F2400.00000
G1 X127.55200 Y129.54500 Z22.40000 E0.25377 F2400.00000
G1 X137.65100 Y129.71600 Z22.40000 E0.33331 F2400.00000
; Layers: 112
G0 X137.65100 Y129.71600 Z22.60000 F2400.00000
G1 X136.75600 Y182.59599 Z22.60000 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.60000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.60000 E1.74529 F2400.00000
G1 X127.45900 Y129.54300 Z22.60000 E0.25070 F2400.00000
G1 X137.65100 Y129.71600 Z22.60000 E0.33638 F2400.00000
; Layers: 113
G0 X137.65100 Y129.71600 Z22.80000 F2400.00000
G1 X136.75600 Y182.59599 Z22.80000 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.80000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.80000 E1.74529 F2400.00000
G1 X127.36600 Y129.54201 Z22.80000 E0.24763 F2400.00000
G1 X137.65100 Y129.71600 Z22.80000 E0.33945 F2400.00000
; Layers: 114
G0 X137.65100 Y129.71600 Z23.00000 F2400.00000
G1 X136.75600 Y182.59599 Z23.00000 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z23.00000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z23.00000 E1.74529 F2400.00000
G1 X127.27400 Y129.53999 Z23.00000 E0.24460 F2400.00000
G1 X137.65100 Y129.71600 Z23.00000 E0.34249 F2400.00000
; Layers: 115
G0 X137.65100 Y129.71600 Z23.20000 F2400.00000
G1 X136.75600 Y182.59599 Z23.20000 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.20000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z23.20000 E1.74526 F2400.00000
G1 X127.18100 Y129.53900 Z23.20000 E0.24153 F2400.00000
G1 X137.65100 Y129.71600 Z23.20000 E0.34556 F2400.00000
G1 X137.64999 Y129.71600 Z23.20000 E0.00003 F2400.00000
; Layers: 116
G0 X137.64999 Y129.71600 Z23.40000 F2400.00000
G1 X136.75600 Y182.59599 Z23.40000 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.40000 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z23.40000 E1.74526 F2400.00000
G1 X127.08900 Y129.53700 Z23.40000 E0.23849 F2400.00000
G1 X137.64999 Y129.71600 Z23.40000 E0.34856 F2400.00000
; Layers: 117
G0 X137.64999 Y129.71600 Z23.60000 F2400.00000
G1 X136.75500 Y182.59599 Z23.60000 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.60000 E0.58706 F2400.00000
G1 X119.86300 Y129.41499 Z23.60000 E1.74526 F2400.00000
G1 X126.99600 Y129.53600 Z23.60000 E0.23542 F2400.00000
G1 X137.64999 Y129.71600 Z23.60000 E0.35163 F2400.00000
; Layers: 118
G0 X137.64999 Y129.71600 Z23.80000 F2400.00000
G1 X136.75500 Y182.59599 Z23.80000 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.80000 E0.58706 F2400.00000
G1 X119.86200 Y129.41499 Z23.80000 E1.74526 F2400.00000
G1 X126.90300 Y129.53400 Z23.80000 E0.23239 F2400.00000
G1 X137.64999 Y129.71600 Z23.80000 E0.35470 F2400.00000
; Layers: 119
G0 X137.64999 Y129.71600 Z24.00000 F2400.00000
G1 X136.75500 Y182.59599 Z24.00000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.00000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.00000 E1.74526 F2400.00000
G1 X126.81100 Y129.53300 Z24.00000 E0.22935 F2400.00000
G1 X137.64999 Y129.71600 Z24.00000 E0.35774 F2400.00000
; Layers: 120
G0 X137.64999 Y129.71600 Z24.20000 F2400.00000
G1 X136.75500 Y182.59599 Z24.20000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.20000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.20000 E1.74526 F2400.00000
G1 X126.71800 Y129.53101 Z24.20000 E0.22628 F2400.00000
G1 X137.64999 Y129.71600 Z24.20000 E0.36081 F2400.00000
; Layers: 121
G0 X137.64999 Y129.71600 Z24.40000 F2400.00000
G1 X136.75500 Y182.59599 Z24.40000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.40000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.40000 E1.74526 F2400.00000
G1 X126.62500 Y129.52901 Z24.40000 E0.22321 F2400.00000
G1 X137.64999 Y129.71600 Z24.40000 E0.36388 F2400.00000
; Layers: 122
G0 X137.64999 Y129.71600 Z24.60000 F2400.00000
G1 X136.75500 Y182.59599 Z24.60000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.60000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.60000 E1.74526 F2400.00000
G1 X126.53300 Y129.52800 Z24.60000 E0.22017 F2400.00000
G1 X137.64999 Y129.71600 Z24.60000 E0.36691 F2400.00000
; Layers: 123
G0 X137.64999 Y129.71600 Z24.80000 F2400.00000
G1 X136.75500 Y182.59599 Z24.80000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.80000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.80000 E1.74526 F2400.00000
G1 X126.44000 Y129.52600 Z24.80000 E0.21711 F2400.00000
G1 X137.64999 Y129.71600 Z24.80000 E0.36998 F2400.00000
; Layers: 124
G0 X137.64999 Y129.71600 Z25.00000 F2400.00000
G1 X136.75500 Y182.59599 Z25.00000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.00000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z25.00000 E1.74526 F2400.00000
G1 X126.34800 Y129.52499 Z25.00000 E0.21407 F2400.00000
G1 X137.64999 Y129.71600 Z25.00000 E0.37302 F2400.00000
; Layers: 125
G0 X137.64999 Y129.71600 Z25.20000 F2400.00000
G1 X136.75500 Y182.59599 Z25.20000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.20000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z25.20000 E1.74526 F2400.00000
G1 X126.25500 Y129.52299 Z25.20000 E0.21100 F2400.00000
G1 X137.64999 Y129.71600 Z25.20000 E0.37609 F2400.00000
G1 X137.64900 Y129.71600 Z25.20000 E0.00003 F2400.00000
; Layers: 126
G0 X137.64900 Y129.71600 Z25.40000 F2400.00000
G1 X136.75500 Y182.59599 Z25.40000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.40000 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z25.40000 E1.74526 F2400.00000
G1 X126.16200 Y129.52200 Z25.40000 E0.20793 F2400.00000
G1 X137.64900 Y129.71600 Z25.40000 E0.37913 F2400.00000
; Layers: 127
G0 X137.64900 Y129.71600 Z25.60000 F2400.00000
G1 X136.75400 Y182.59599 Z25.60000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.60000 E0.58706 F2400.00000
G1 X119.86200 Y129.41499 Z25.60000 E1.74526 F2400.00000
G1 X126.07000 Y129.52000 Z25.60000 E0.20489 F2400.00000
G1 X137.64900 Y129.71600 Z25.60000 E0.38216 F2400.00000
; Layers: 128
G0 X137.64900 Y129.71600 Z25.80000 F2400.00000
G1 X136.75400 Y182.59599 Z25.80000 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.80000 E0.58706 F2400.00000
G1 X119.86100 Y129.41499 Z25.80000 E1.74526 F2400.00000
G1 X125.97700 Y129.51801 Z25.80000 E0.20186 F2400.00000
G1 X137.64900 Y129.71600 Z25.80000 E0.38523 F2400.00000
; Layers: 129
G0 X137.64900 Y129.71600 Z26.00000 F2400.00000
G1 X136.75400 Y182.59599 Z26.00000 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.00000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.00000 E1.74526 F2400.00000
G1 X125.88500 Y129.51700 Z26.00000 E0.19882 F2400.00000
G1 X137.64900 Y129.71600 Z26.00000 E0.38827 F2400.00000
; Layers: 130
G0 X137.64900 Y129.71600 Z26.20000 F2400.00000
G1 X136.75400 Y182.59599 Z26.20000 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.20000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.20000 E1.74526 F2400.00000
G1 X125.79200 Y129.51500 Z26.20000 E0.19575 F2400.00000
G1 X137.64900 Y129.71600 Z26.20000 E0.39134 F2400.00000
; Layers: 131
G0 X137.64900 Y129.71600 Z26.40000 F2400.00000
G1 X136.75400 Y182.59599 Z26.40000 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.40000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.40000 E1.74526 F2400.00000
G1 X125.69900 Y129.51401 Z26.40000 E0.19268 F2400.00000
G1 X137.64900 Y129.71600 Z26.40000 E0.39441 F2400.00000
; Layers: 132
G0 X137.64900 Y129.71600 Z26.60000 F2400.00000
G1 X136.75400 Y182.59599 Z26.60000 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.60000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.60000 E1.74526 F2400.00000
G1 X125.60700 Y129.51199 Z26.60000 E0.18965 F2400.00000
G1 X137.64900 Y129.71600 Z26.60000 E0.39744 F2400.00000
; Layers: 133
G0 X137.64900 Y129.71600 Z26.80000 F2400.00000
G1 X136.75400 Y182.59599 Z26.80000 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.80000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.80000 E1.74526 F2400.00000
G1 X125.51400 Y129.51100 Z26.80000 E0.18658 F2400.00000
G1 X137.64900 Y129.71600 Z26.80000 E0.40051 F2400.00000
; Layers: 134
G0 X137.64900 Y129.71600 Z27.00000 F2400.00000
G1 X136.75400 Y182.59599 Z27.00000 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z27.00000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z27.00000 E1.74526 F2400.00000
G1 X125.42100 Y129.50900 Z27.00000 E0.18351 F2400.00000
G1 X137.64900 Y129.71600 Z27.00000 E0.40358 F2400.00000
; Layers: 135
G0 X137.64900 Y129.71600 Z27.20000 F2400.00000
G1 X136.75400 Y182.59500 Z27.20000 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.20000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z27.20000 E1.74526 F2400.00000
G1 X125.32900 Y129.50700 Z27.20000 E0.18047 F2400.00000
G1 X137.64900 Y129.71600 Z27.20000 E0.40662 F2400.00000
G1 X137.64799 Y129.71600 Z27.20000 E0.00003 F2400.00000
; Layers: 136
G0 X137.64799 Y129.71600 Z27.40000 F2400.00000
G1 X136.75400 Y182.59500 Z27.40000 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.40000 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z27.40000 E1.74526 F2400.00000
G1 X125.23600 Y129.50600 Z27.40000 E0.17740 F2400.00000
G1 X137.64799 Y129.71600 Z27.40000 E0.40965 F2400.00000
; Layers: 137
G0 X137.64799 Y129.71600 Z27.60000 F2400.00000
G1 X136.75301 Y182.59500 Z27.60000 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.60000 E0.58706 F2400.00000
G1 X119.86100 Y129.41499 Z27.60000 E1.74526 F2400.00000
G1 X125.14400 Y129.50400 Z27.60000 E0.17436 F2400.00000
G1 X137.64799 Y129.71600 Z27.60000 E0.41269 F2400.00000
; Layers: 138
G0 X137.64799 Y129.71600 Z27.80000 F2400.00000
G1 X136.75301 Y182.59500 Z27.80000 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.80000 E0.58706 F2400.00000
G1 X119.86000 Y129.41499 Z27.80000 E1.74526 F2400.00000
G1 X125.05100 Y129.50301 Z27.80000 E0.17133 F2400.00000
G1 X137.64799 Y129.71600 Z27.80000 E0.41576 F2400.00000
; Layers: 139
G0 X137.64799 Y129.71600 Z28.00000 F2400.00000
G1 X136.75301 Y182.59500 Z28.00000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.00000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.00000 E1.74526 F2400.00000
G1 X124.95800 Y129.50101 Z28.00000 E0.16826 F2400.00000
G1 X137.64799 Y129.71600 Z28.00000 E0.41883 F2400.00000
; Layers: 140
G0 X137.64799 Y129.71600 Z28.20000 F2400.00000
G1 X136.75301 Y182.59500 Z28.20000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.20000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.20000 E1.74526 F2400.00000
G1 X124.86600 Y129.50000 Z28.20000 E0.16522 F2400.00000
G1 X137.64799 Y129.71600 Z28.20000 E0.42187 F2400.00000
; Layers: 141
G0 X137.64799 Y129.71600 Z28.40000 F2400.00000
G1 X136.75301 Y182.59500 Z28.40000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.40000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.40000 E1.74526 F2400.00000
G1 X124.77300 Y129.49800 Z28.40000 E0.16215 F2400.00000
G1 X137.64799 Y129.71600 Z28.40000 E0.42494 F2400.00000
; Layers: 142
G0 X137.64799 Y129.71600 Z28.60000 F2400.00000
G1 X136.75301 Y182.59500 Z28.60000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.60000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.60000 E1.74526 F2400.00000
G1 X124.68000 Y129.49600 Z28.60000 E0.15908 F2400.00000
G1 X137.64799 Y129.71600 Z28.60000 E0.42801 F2400.00000
; Layers: 143
G0 X137.64799 Y129.71600 Z28.80000 F2400.00000
G1 X136.75301 Y182.59500 Z28.80000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.80000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.80000 E1.74526 F2400.00000
G1 X124.58800 Y129.49500 Z28.80000 E0.15605 F2400.00000
G1 X137.64799 Y129.71600 Z28.80000 E0.43104 F2400.00000
; Layers: 144
G0 X137.64799 Y129.71600 Z29.00000 F2400.00000
G1 X136.75301 Y182.59500 Z29.00000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.00000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z29.00000 E1.74526 F2400.00000
G1 X124.49500 Y129.49300 Z29.00000 E0.15298 F2400.00000
G1 X137.64799 Y129.71600 Z29.00000 E0.43411 F2400.00000
; Layers: 145
G0 X137.64799 Y129.71600 Z29.20000 F2400.00000
G1 X136.75301 Y182.59500 Z29.20000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.20000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z29.20000 E1.74526 F2400.00000
G1 X124.40300 Y129.49200 Z29.20000 E0.14994 F2400.00000
G1 X137.64799 Y129.71600 Z29.20000 E0.43715 F2400.00000
; Layers: 146
G0 X137.64799 Y129.71600 Z29.40000 F2400.00000
G1 X136.75301 Y182.59500 Z29.40000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.40000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z29.40000 E1.74526 F2400.00000
G1 X124.31000 Y129.49001 Z29.40000 E0.14687 F2400.00000
G1 X137.64799 Y129.71600 Z29.40000 E0.44022 F2400.00000
G1 X137.64700 Y129.71600 Z29.40000 E0.00003 F2400.00000
; Layers: 147
G0 X137.64700 Y129.71600 Z29.60000 F2400.00000
G1 X136.75301 Y182.59500 Z29.60000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.60000 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z29.60000 E1.74526 F2400.00000
G1 X124.21700 Y129.48900 Z29.60000 E0.14380 F2400.00000
G1 X137.64700 Y129.71600 Z29.60000 E0.44325 F2400.00000
; Layers: 148
G0 X137.64700 Y129.71600 Z29.80000 F2400.00000
G1 X136.75200 Y182.59500 Z29.80000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.80000 E0.58706 F2400.00000
G1 X119.86000 Y129.41499 Z29.80000 E1.74526 F2400.00000
G1 X124.12500 Y129.48700 Z29.80000 E0.14077 F2400.00000
G1 X137.64700 Y129.71600 Z29.80000 E0.44629 F2400.00000
; Layers: 149
G0 X137.64700 Y129.71600 Z30.00000 F2400.00000
G1 X136.75200 Y182.59500 Z30.00000 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z30.00000 E0.58706 F2400.00000
G1 X119.85900 Y129.41499 Z30.00000 E1.74526 F2400.00000
G1 X124.03200 Y129.48500 Z30.00000 E0.13773 F2400.00000
G1 X137.64700 Y129.71600 Z30.00000 E0.44936 F2400.00000
; Layers: 150
G0 X137.64700 Y129.71600 Z30.20000 F2400.00000
G1 X136.75200 Y182.59500 Z30.20000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.20000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.20000 E1.74526 F2400.00000
G1 X123.94000 Y129.48399 Z30.20000 E0.13469 F2400.00000
G1 X137.64700 Y129.71600 Z30.20000 E0.45240 F2400.00000
; Layers: 151
G0 X137.64700 Y129.71600 Z30.40000 F2400.00000
G1 X136.75200 Y182.59500 Z30.40000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.40000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.40000 E1.74526 F2400.00000
G1 X123.84700 Y129.48199 Z30.40000 E0.13162 F2400.00000
G1 X137.64700 Y129.71600 Z30.40000 E0.45547 F2400.00000
; Layers: 152
G0 X137.64700 Y129.71600 Z30.60000 F2400.00000
G1 X136.75200 Y182.59500 Z30.60000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.60000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.60000 E1.74526 F2400.00000
G1 X123.75400 Y129.48100 Z30.60000 E0.12855 F2400.00000
G1 X137.64700 Y129.71600 Z30.60000 E0.45853 F2400.00000
; Layers: 153
G0 X137.64700 Y129.71600 Z30.80000 F2400.00000
G1 X136.75200 Y182.59500 Z30.80000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.80000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.80000 E1.74526 F2400.00000
G1 X123.66200 Y129.47900 Z30.80000 E0.12552 F2400.00000
G1 X137.64700 Y129.71600 Z30.80000 E0.46157 F2400.00000
; Layers: 154
G0 X137.64700 Y129.71600 Z31.00000 F2400.00000
G1 X136.75200 Y182.59500 Z31.00000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.00000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z31.00000 E1.74526 F2400.00000
G1 X123.56900 Y129.47800 Z31.00000 E0.12245 F2400.00000
G1 X137.64700 Y129.71600 Z31.00000 E0.46464 F2400.00000
; Layers: 155
G0 X137.64700 Y129.71600 Z31.20000 F2400.00000
G1 X136.75200 Y182.59500 Z31.20000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.20000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z31.20000 E1.74526 F2400.00000
G1 X123.47600 Y129.47600 Z31.20000 E0.11938 F2400.00000
G1 X137.64700 Y129.71600 Z31.20000 E0.46771 F2400.00000
; Layers: 156
G0 X137.64700 Y129.71600 Z31.40000 F2400.00000
G1 X136.75200 Y182.59500 Z31.40000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.40000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z31.40000 E1.74526 F2400.00000
G1 X123.38400 Y129.47501 Z31.40000 E0.11634 F2400.00000
G1 X137.64700 Y129.71600 Z31.40000 E0.47075 F2400.00000
G1 X137.64600 Y129.71600 Z31.40000 E0.00003 F2400.00000
; Layers: 157
G0 X137.64600 Y129.71600 Z31.60000 F2400.00000
G1 X136.75200 Y182.59500 Z31.60000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.60000 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z31.60000 E1.74526 F2400.00000
G1 X123.29100 Y129.47301 Z31.60000 E0.11327 F2400.00000
G1 X137.64600 Y129.71600 Z31.60000 E0.47378 F2400.00000
; Layers: 158
G0 X137.64600 Y129.71600 Z31.80000 F2400.00000
G1 X136.75101 Y182.59500 Z31.80000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.80000 E0.58706 F2400.00000
G1 X119.85900 Y129.41499 Z31.80000 E1.74526 F2400.00000
G1 X123.19900 Y129.47099 Z31.80000 E0.11024 F2400.00000
G1 X137.64600 Y129.71600 Z31.80000 E0.47682 F2400.00000
; Layers: 159
G0 X137.64600 Y129.71600 Z32.00000 F2400.00000
G1 X136.75101 Y182.59500 Z32.00000 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z32.00000 E0.58706 F2400.00000
G1 X119.85800 Y129.41499 Z32.00000 E1.74526 F2400.00000
G1 X123.10600 Y129.47000 Z32.00000 E0.10720 F2400.00000
G1 X137.64600 Y129.71600 Z32.00000 E0.47989 F2400.00000
; Layers: 160
G0 X137.64600 Y129.71600 Z32.20000 F2400.00000
G1 X136.75101 Y182.59500 Z32.20000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.20000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.20000 E1.74526 F2400.00000
G1 X123.01300 Y129.46800 Z32.20000 E0.10413 F2400.00000
G1 X137.64600 Y129.71600 Z32.20000 E0.48296 F2400.00000
; Layers: 161
G0 X137.64600 Y129.71600 Z32.40000 F2400.00000
G1 X136.75101 Y182.59500 Z32.40000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.40000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.40000 E1.74526 F2400.00000
G1 X122.92100 Y129.46700 Z32.40000 E0.10109 F2400.00000
G1 X137.64600 Y129.71600 Z32.40000 E0.48599 F2400.00000
; Layers: 162
G0 X137.64600 Y129.71600 Z32.60000 F2400.00000
G1 X136.75101 Y182.59500 Z32.60000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.60000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.60000 E1.74526 F2400.00000
G1 X122.82800 Y129.46500 Z32.60000 E0.09802 F2400.00000
G1 X137.64600 Y129.71600 Z32.60000 E0.48906 F2400.00000
; Layers: 163
G0 X137.64600 Y129.71600 Z32.80000 F2400.00000
G1 X136.75101 Y182.59500 Z32.80000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.80000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.80000 E1.74526 F2400.00000
G1 X122.73600 Y129.46400 Z32.80000 E0.09499 F2400.00000
G1 X137.64600 Y129.71600 Z32.80000 E0.49210 F2400.00000
; Layers: 164
G0 X137.64600 Y129.71600 Z33.00000 F2400.00000
G1 X136.75101 Y182.59500 Z33.00000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.00000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z33.00000 E1.74526 F2400.00000
G1 X122.64300 Y129.46201 Z33.00000 E0.09192 F2400.00000
G1 X137.64600 Y129.71600 Z33.00000 E0.49517 F2400.00000
; Layers: 165
G0 X137.64600 Y129.71600 Z33.20000 F2400.00000
G1 X136.75101 Y182.59500 Z33.20000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.20000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z33.20000 E1.74526 F2400.00000
G1 X122.55000 Y129.46001 Z33.20000 E0.08885 F2400.00000
G1 X137.64600 Y129.71600 Z33.20000 E0.49824 F2400.00000
; Layers: 166
G0 X137.64600 Y129.71600 Z33.40000 F2400.00000
G1 X136.75101 Y182.59500 Z33.40000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.40000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z33.40000 E1.74526 F2400.00000
G1 X122.45800 Y129.45900 Z33.40000 E0.08581 F2400.00000
G1 X137.64600 Y129.71600 Z33.40000 E0.50128 F2400.00000
G1 X137.64500 Y129.71600 Z33.40000 E0.00003 F2400.00000
; Layers: 167
G0 X137.64500 Y129.71600 Z33.60000 F2400.00000
G1 X136.75101 Y182.59500 Z33.60000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.60000 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z33.60000 E1.74526 F2400.00000
G1 X122.36500 Y129.45700 Z33.60000 E0.08274 F2400.00000
G1 X137.64500 Y129.71600 Z33.60000 E0.50431 F2400.00000
; Layers: 168
G0 X137.64500 Y129.71600 Z33.80000 F2400.00000
G1 X136.75000 Y182.59500 Z33.80000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.80000 E0.58706 F2400.00000
G1 X119.85800 Y129.41499 Z33.80000 E1.74526 F2400.00000
G1 X122.27200 Y129.45599 Z33.80000 E0.07967 F2400.00000
G1 X137.64500 Y129.71600 Z33.80000 E0.50738 F2400.00000
; Layers: 169
G0 X137.64500 Y129.71600 Z34.00000 F2400.00000
G1 X136.75000 Y182.59500 Z34.00000 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z34.00000 E0.58706 F2400.00000
G1 X119.85700 Y129.41499 Z34.00000 E1.74526 F2400.00000
G1 X122.18000 Y129.45399 Z34.00000 E0.07667 F2400.00000
G1 X137.64500 Y129.71600 Z34.00000 E0.51042 F2400.00000
; Layers: 170
G0 X137.64500 Y129.71600 Z34.20000 F2400.00000
G1 X136.75000 Y182.59500 Z34.20000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.20000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.20000 E1.74526 F2400.00000
G1 X122.08700 Y129.45300 Z34.20000 E0.07360 F2400.00000
G1 X137.64500 Y129.71600 Z34.20000 E0.51349 F2400.00000
; Layers: 171
G0 X137.64500 Y129.71600 Z34.40000 F2400.00000
G1 X136.75000 Y182.59500 Z34.40000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.40000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.40000 E1.74526 F2400.00000
G1 X121.99500 Y129.45100 Z34.40000 E0.07056 F2400.00000
G1 X137.64500 Y129.71600 Z34.40000 E0.51652 F2400.00000
; Layers: 172
G0 X137.64500 Y129.71600 Z34.60000 F2400.00000
G1 X136.75000 Y182.59500 Z34.60000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.60000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.60000 E1.74526 F2400.00000
G1 X121.90200 Y129.44901 Z34.60000 E0.06749 F2400.00000
G1 X137.64500 Y129.71600 Z34.60000 E0.51959 F2400.00000
; Layers: 173
G0 X137.64500 Y129.71600 Z34.80000 F2400.00000
G1 X136.75000 Y182.59500 Z34.80000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.80000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.80000 E1.74526 F2400.00000
G1 X121.80900 Y129.44800 Z34.80000 E0.06443 F2400.00000
G1 X137.64500 Y129.71600 Z34.80000 E0.52266 F2400.00000
; Layers: 174
G0 X137.64500 Y129.71600 Z35.00000 F2400.00000
G1 X136.75000 Y182.59500 Z35.00000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.00000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z35.00000 E1.74526 F2400.00000
G1 X121.71700 Y129.44600 Z35.00000 E0.06139 F2400.00000
G1 X137.64500 Y129.71600 Z35.00000 E0.52570 F2400.00000
; Layers: 175
G0 X137.64500 Y129.71600 Z35.20000 F2400.00000
G1 X136.75000 Y182.59500 Z35.20000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.20000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z35.20000 E1.74526 F2400.00000
G1 X121.62400 Y129.44501 Z35.20000 E0.05832 F2400.00000
G1 X137.64500 Y129.71600 Z35.20000 E0.52877 F2400.00000
; Layers: 176
G0 X137.64500 Y129.71600 Z35.40000 F2400.00000
G1 X136.75000 Y182.59500 Z35.40000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.40000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z35.40000 E1.74526 F2400.00000
G1 X121.53100 Y129.44299 Z35.40000 E0.05525 F2400.00000
G1 X137.64500 Y129.71600 Z35.40000 E0.53184 F2400.00000
G1 X137.64400 Y129.71600 Z35.40000 E0.00003 F2400.00000
; Layers: 177
G0 X137.64400 Y129.71600 Z35.60000 F2400.00000
G1 X136.75000 Y182.59500 Z35.60000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.60000 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z35.60000 E1.74526 F2400.00000
G1 X121.43900 Y129.44200 Z35.60000 E0.05221 F2400.00000
G1 X137.64400 Y129.71600 Z35.60000 E0.53484 F2400.00000
; Layers: 178
G0 X137.64400 Y129.71600 Z35.80000 F2400.00000
G1 X136.74899 Y182.59500 Z35.80000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.80000 E0.58705 F2400.00000
G1 X119.85700 Y129.41499 Z35.80000 E1.74526 F2400.00000
G1 X121.34600 Y129.44000 Z35.80000 E0.04914 F2400.00000
G1 X137.64400 Y129.71600 Z35.80000 E0.53791 F2400.00000
; Layers: 179
G0 X137.64400 Y129.71600 Z36.00000 F2400.00000
G1 X136.74899 Y182.59500 Z36.00000 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z36.00000 E0.58705 F2400.00000
G1 X119.85600 Y129.41499 Z36.00000 E1.74526 F2400.00000
G1 X121.25400 Y129.43800 Z36.00000 E0.04614 F2400.00000
G1 X137.64400 Y129.71600 Z36.00000 E0.54095 F2400.00000
; Layers: 180
G0 X137.64400 Y129.71600 Z36.20000 F2400.00000
G1 X136.74899 Y182.59500 Z36.20000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.20000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.20000 E1.74526 F2400.00000
G1 X121.16100 Y129.43700 Z36.20000 E0.04307 F2400.00000
G1 X137.64400 Y129.71600 Z36.20000 E0.54402 F2400.00000
; Layers: 181
G0 X137.64400 Y129.71600 Z36.40000 F2400.00000
G1 X136.74899 Y182.59500 Z36.40000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.40000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.40000 E1.74526 F2400.00000
G1 X121.06800 Y129.43500 Z36.40000 E0.04000 F2400.00000
G1 X137.64400 Y129.71600 Z36.40000 E0.54709 F2400.00000
; Layers: 182
G0 X137.64400 Y129.71600 Z36.60000 F2400.00000
G1 X136.74899 Y182.59500 Z36.60000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.60000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.60000 E1.74526 F2400.00000
G1 X120.97600 Y129.43401 Z36.60000 E0.03697 F2400.00000
G1 X137.64400 Y129.71600 Z36.60000 E0.55012 F2400.00000
; Layers: 183
G0 X137.64400 Y129.71600 Z36.80000 F2400.00000
G1 X136.74899 Y182.59500 Z36.80000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.80000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.80000 E1.74526 F2400.00000
G1 X120.88300 Y129.43201 Z36.80000 E0.03390 F2400.00000
G1 X137.64400 Y129.71600 Z36.80000 E0.55319 F2400.00000
; Layers: 184
G0 X137.64400 Y129.71600 Z37.00000 F2400.00000
G1 X136.74899 Y182.59500 Z37.00000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.00000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.00000 E1.74526 F2400.00000
G1 X120.79100 Y129.43100 Z37.00000 E0.03086 F2400.00000
G1 X137.64400 Y129.71600 Z37.00000 E0.55623 F2400.00000
; Layers: 185
G0 X137.64400 Y129.71600 Z37.20000 F2400.00000
G1 X136.74899 Y182.59500 Z37.20000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.20000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.20000 E1.74526 F2400.00000
G1 X120.69800 Y129.42900 Z37.20000 E0.02779 F2400.00000
G1 X137.64400 Y129.71600 Z37.20000 E0.55930 F2400.00000
; Layers: 186
G0 X137.64400 Y129.71600 Z37.40000 F2400.00000
G1 X136.74899 Y182.59500 Z37.40000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.40000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.40000 E1.74526 F2400.00000
G1 X120.60500 Y129.42700 Z37.40000 E0.02472 F2400.00000
G1 X137.64400 Y129.71600 Z37.40000 E0.56237 F2400.00000
; Layers: 187
G0 X137.64400 Y129.71600 Z37.60000 F2400.00000
G1 X136.74899 Y182.59500 Z37.60000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.60000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.60000 E1.74526 F2400.00000
G1 X120.51300 Y129.42599 Z37.60000 E0.02168 F2400.00000
G1 X137.64400 Y129.71600 Z37.60000 E0.56540 F2400.00000
G1 X137.64301 Y129.71600 Z37.60000 E0.00003 F2400.00000
; Layers: 188
G0 X137.64301 Y129.71600 Z37.80000 F2400.00000
G1 X136.74899 Y182.59500 Z37.80000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.80000 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.80000 E1.74526 F2400.00000
G1 X120.42000 Y129.42400 Z37.80000 E0.01861 F2400.00000
G1 X137.64301 Y129.71600 Z37.80000 E0.56844 F2400.00000
; Layers: 189
G0 X137.64301 Y129.71600 Z38.00000 F2400.00000
G1 X136.74800 Y182.59500 Z38.00000 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z38.00000 E0.58706 F2400.00000
G1 X119.85500 Y129.41499 Z38.00000 E1.74526 F2400.00000
G1 X120.32700 Y129.42300 Z38.00000 E0.01558 F2400.00000
G1 X137.64301 Y129.71600 Z38.00000 E0.57151 F2400.00000
; Layers: 190
G0 X137.64301 Y129.71600 Z38.20000 F2400.00000
G1 X136.74800 Y182.59500 Z38.20000 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.20000 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.20000 E1.74526 F2400.00000
G1 X120.23500 Y129.42101 Z38.20000 E0.01254 F2400.00000
G1 X137.64301 Y129.71600 Z38.20000 E0.57455 F2400.00000
; Layers: 191
G0 X137.64301 Y129.71600 Z38.40000 F2400.00000
G1 X136.74800 Y182.59500 Z38.40000 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.40000 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.40000 E1.74526 F2400.00000
G1 X120.14200 Y129.42000 Z38.40000 E0.00947 F2400.00000
G1 X137.64301 Y129.71600 Z38.40000 E0.57762 F2400.00000
; Layers: 192
G0 X137.64301 Y129.71600 Z38.60000 F2400.00000
G1 X136.74800 Y182.59500 Z38.60000 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.60000 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.60000 E1.74526 F2400.00000
G1 X120.05000 Y129.41800 Z38.60000 E0.00644 F2400.00000
G1 X137.64301 Y129.71600 Z38.60000 E0.58065 F2400.00000
; Layers: 193
G0 X137.64301 Y129.71600 Z38.80000 F2400.00000
G1 X136.74800 Y182.59500 Z38.80000 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.80000 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.80000 E1.74526 F2400.00000
G1 X119.95700 Y129.41701 Z38.80000 E0.00337 F2400.00000
G1 X137.64301 Y129.71600 Z38.80000 E0.58372 F2400.00000
; Layers: 194
G0 X137.64301 Y129.71600 Z39.00000 F2400.00000
G1 X136.74800 Y182.59500 Z39.00000 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z39.00000 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z39.00000 E1.74526 F2400.00000
G1 X137.64301 Y129.71600 Z39.00000 E0.58679 F2400.00000
; Layers: 195
G0 X137.64301 Y129.71600 Z39.20000 F2400.00000
G1 X136.74800 Y182.59500 Z39.20000 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z39.20000 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z39.20000 E1.74526 F2400.00000
G1 X137.64301 Y129.71600 Z39.20000 E0.58709 F2400.00000
; Layers: 196
G0 X137.64301 Y129.71600 Z39.40000 F2400.00000
G1 X136.74800 Y182.59500 Z39.40000 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z39.40000 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z39.40000 E1.74526 F2400.00000
G1 X137.64301 Y129.71600 Z39.40000 E0.58709 F2400.00000
G1 X137.70100 Y129.71700 Z39.40000 E0.00189 F2400.00000
; Layers: 197
G0 X137.70100 Y129.71700 Z39.60000 F2400.00000
G1 X136.80600 Y182.59599 Z39.60000 E1.74526 F2400.00000
G1 X118.89300 Y182.29300 Z39.60000 E0.59121 F2400.00000
G1 X119.78800 Y129.41400 Z39.60000 E1.74526 F2400.00000
G1 X137.70100 Y129.71700 Z39.60000 E0.59121 F2400.00000
G1 X137.80600 Y129.71899 Z39.60000 E0.00339 F2400.00000
; Layers: 198
G0 X137.80600 Y129.71899 Z39.80000 F2400.00000
G1 X136.91100 Y182.59801 Z39.80000 E1.74526 F2400.00000
G1 X118.78800 Y182.29100 Z39.80000 E0.59814 F2400.00000
G1 X119.68200 Y129.41200 Z39.80000 E1.74526 F2400.00000
G1 X137.80600 Y129.71899 Z39.80000 E0.59818 F2400.00000
G1 X137.91000 Y129.72000 Z39.80000 E0.00336 F2400.00000
; Layers: 199
G0 X137.91000 Y129.72000 Z40.00000 F2400.00000
G1 X137.01500 Y182.60001 Z40.00000 E1.74529 F2400.00000
G1 X118.68200 Y182.28999 Z40.00000 E0.60508 F2400.00000
G1 X119.57700 Y129.41000 Z40.00000 E1.74529 F2400.00000
G1 X137.91000 Y129.72000 Z40.00000 E0.60508 F2400.00000
G1 X138.01500 Y129.72200 Z40.00000 E0.00339 F2400.00000
; Layers: 200
G0 X138.01500 Y129.72200 Z40.20000 F2400.00000
G1 X137.12000 Y182.60201 Z40.20000 E1.74529 F2400.00000
G1 X118.57600 Y182.28799 Z40.20000 E0.61204 F2400.00000
G1 X119.47100 Y129.40800 Z40.20000 E1.74529 F2400.00000
G1 X119.48700 Y129.40900 Z40.20000 E0.00053 F2400.00000
G1 X138.01500 Y129.72200 Z40.20000 E0.61151 F2400.00000
G1 X138.12000 Y129.72400 Z40.20000 E0.00339 F2400.00000
; Layers: 201
G0 X138.12000 Y129.72400 Z40.40000 F2400.00000
G1 X137.22501 Y182.60300 Z40.40000 E1.74526 F2400.00000
G1 X118.47000 Y182.28600 Z40.40000 E0.61900 F2400.00000
G1 X119.36500 Y129.40700 Z40.40000 E1.74526 F2400.00000
G1 X119.44400 Y129.40800 Z40.40000 E0.00261 F2400.00000
G1 X138.12000 Y129.72400 Z40.40000 E0.61640 F2400.00000
G1 X138.22400 Y129.72600 Z40.40000 E0.00336 F2400.00000
; Layers: 202
G0 X138.22400 Y129.72600 Z40.60000 F2400.00000
G1 X137.32899 Y182.60500 Z40.60000 E1.74526 F2400.00000
G1 X118.36400 Y182.28400 Z40.60000 E0.62593 F2400.00000
G1 X119.25900 Y129.40500 Z40.60000 E1.74526 F2400.00000
G1 X119.40000 Y129.40700 Z40.60000 E0.00465 F2400.00000
G1 X138.22400 Y129.72600 Z40.60000 E0.62128 F2400.00000
G1 X138.32899 Y129.72701 Z40.60000 E0.00339 F2400.00000
; Layers: 203
G0 X138.32899 Y129.72701 Z40.80000 F2400.00000
G1 X137.43401 Y182.60699 Z40.80000 E1.74529 F2400.00000
G1 X118.25900 Y182.28200 Z40.80000 E0.63287 F2400.00000
G1 X119.15300 Y129.40300 Z40.80000 E1.74526 F2400.00000
G1 X119.35700 Y129.40601 Z40.80000 E0.00673 F2400.00000
G1 X138.32899 Y129.72701 Z40.80000 E0.62617 F2400.00000
G1 X138.43300 Y129.72900 Z40.80000 E0.00336 F2400.00000
; Layers: 204
G0 X138.43300 Y129.72900 Z41.00000 F2400.00000
G1 X137.53900 Y182.60899 Z41.00000 E1.74529 F2400.00000
G1 X118.15300 Y182.28101 Z41.00000 E0.63983 F2400.00000
G1 X119.04800 Y129.40100 Z41.00000 E1.74529 F2400.00000
G1 X119.31400 Y129.40601 Z41.00000 E0.00878 F2400.00000
G1 X138.43300 Y129.72900 Z41.00000 E0.63102 F2400.00000
G1 X138.53799 Y129.73100 Z41.00000 E0.00339 F2400.00000
; Layers: 205
G0 X138.53799 Y129.73100 Z41.20000 F2400.00000
G1 X137.64301 Y182.61099 Z41.20000 E1.74529 F2400.00000
G1 X118.04700 Y182.27901 Z41.20000 E0.64676 F2400.00000
G1 X118.94200 Y129.39900 Z41.20000 E1.74529 F2400.00000
G1 X119.27000 Y129.40500 Z41.20000 E0.01083 F2400.00000
G1 X138.53799 Y129.73100 Z41.20000 E0.63593 F2400.00000
G1 X138.64301 Y129.73300 Z41.20000 E0.00339 F2400.00000
; Layers: 206
G0 X138.64301 Y129.73300 Z41.40000 F2400.00000
G1 X137.74800 Y182.61200 Z41.40000 E1.74526 F2400.00000
G1 X117.94100 Y182.27699 Z41.40000 E0.65372 F2400.00000
G1 X118.83600 Y129.39799 Z41.40000 E1.74526 F2400.00000
G1 X119.22700 Y129.40401 Z41.40000 E0.01290 F2400.00000
G1 X138.64301 Y129.73300 Z41.40000 E0.64082 F2400.00000
G1 X138.74699 Y129.73500 Z41.40000 E0.00336 F2400.00000
; Layers: 207
G0 X138.74699 Y129.73500 Z41.60000 F2400.00000
G1 X137.85201 Y182.61400 Z41.60000 E1.74526 F2400.00000
G1 X117.83500 Y182.27499 Z41.60000 E0.66066 F2400.00000
G1 X118.73000 Y129.39600 Z41.60000 E1.74526 F2400.00000
G1 X119.18300 Y129.40300 Z41.60000 E0.01495 F2400.00000
G1 X138.74699 Y129.73500 Z41.60000 E0.64570 F2400.00000
G1 X138.85201 Y129.73599 Z41.60000 E0.00339 F2400.00000
; Layers: 208
G0 X138.85201 Y129.73599 Z41.80000 F2400.00000
G1 X137.95700 Y182.61600 Z41.80000 E1.74529 F2400.00000
G1 X117.73000 Y182.27400 Z41.80000 E0.66759 F2400.00000
G1 X118.62500 Y129.39400 Z41.80000 E1.74529 F2400.00000
G1 X119.14000 Y129.40300 Z41.80000 E0.01700 F2400.00000
G1 X138.85201 Y129.73599 Z41.80000 E0.65059 F2400.00000
G1 X138.95700 Y129.73801 Z41.80000 E0.00339 F2400.00000
; Layers: 209
G0 X138.95700 Y129.73801 Z42.00000 F2400.00000
G1 X138.06200 Y182.61800 Z42.00000 E1.74529 F2400.00000
G1 X117.62400 Y182.27200 Z42.00000 E0.67455 F2400.00000
G1 X118.51900 Y129.39200 Z42.00000 E1.74529 F2400.00000
G1 X119.09700 Y129.40199 Z42.00000 E0.01908 F2400.00000
G1 X138.95700 Y129.73801 Z42.00000 E0.65547 F2400.00000
G1 X139.06100 Y129.74001 Z42.00000 E0.00336 F2400.00000
; Layers: 210
G0 X139.06100 Y129.74001 Z42.20000 F2400.00000
G1 X138.16600 Y182.61900 Z42.20000 E1.74526 F2400.00000
G1 X117.51800 Y182.27000 Z42.20000 E0.68148 F2400.00000
G1 X118.41300 Y129.39000 Z42.20000 E1.74529 F2400.00000
G1 X119.05300 Y129.40100 Z42.20000 E0.02112 F2400.00000
G1 X139.06100 Y129.74001 Z42.20000 E0.66036 F2400.00000
G1 X139.16600 Y129.74200 Z42.20000 E0.00339 F2400.00000
; Layers: 211
G0 X139.16600 Y129.74200 Z42.40000 F2400.00000
G1 X138.27100 Y182.62100 Z42.40000 E1.74526 F2400.00000
G1 X117.41200 Y182.26801 Z42.40000 E0.68845 F2400.00000
G1 X118.30700 Y129.38901 Z42.40000 E1.74526 F2400.00000
G1 X119.01000 Y129.39999 Z42.40000 E0.02320 F2400.00000
G1 X139.16600 Y129.74200 Z42.40000 E0.66524 F2400.00000
G1 X139.27000 Y129.74300 Z42.40000 E0.00336 F2400.00000
; Layers: 212
G0 X139.27000 Y129.74300 Z42.60000 F2400.00000
G1 X138.37500 Y182.62300 Z42.60000 E1.74529 F2400.00000
G1 X117.30600 Y182.26601 Z42.60000 E0.69538 F2400.00000
G1 X118.20100 Y129.38699 Z42.60000 E1.74526 F2400.00000
G1 X118.96600 Y129.39999 Z42.60000 E0.02525 F2400.00000
G1 X139.27000 Y129.74300 Z42.60000 E0.67013 F2400.00000
G1 X139.37500 Y129.74500 Z42.60000 E0.00339 F2400.00000
; Layers: 213
G0 X139.37500 Y129.74500 Z42.80000 F2400.00000
G1 X138.48000 Y182.62500 Z42.80000 E1.74529 F2400.00000
G1 X117.20100 Y182.26500 Z42.80000 E0.70231 F2400.00000
G1 X118.09600 Y129.38499 Z42.80000 E1.74529 F2400.00000
G1 X118.92300 Y129.39900 Z42.80000 E0.02729 F2400.00000
G1 X139.37500 Y129.74500 Z42.80000 E0.67501 F2400.00000
G1 X139.48000 Y129.74699 Z42.80000 E0.00339 F2400.00000
; Layers: 214
G0 X139.48000 Y129.74699 Z43.00000 F2400.00000
G1 X138.58501 Y182.62601 Z43.00000 E1.74526 F2400.00000
G1 X117.09500 Y182.26300 Z43.00000 E0.70927 F2400.00000
G1 X117.99000 Y129.38300 Z43.00000 E1.74529 F2400.00000
G1 X118.87900 Y129.39799 Z43.00000 E0.02934 F2400.00000
G1 X139.48000 Y129.74699 Z43.00000 E0.67993 F2400.00000
G1 X139.58400 Y129.74899 Z43.00000 E0.00336 F2400.00000
; Layers: 215
G0 X139.58400 Y129.74899 Z43.20000 F2400.00000
G1 X138.68900 Y182.62801 Z43.20000 E1.74526 F2400.00000
G1 X116.98900 Y182.26100 Z43.20000 E0.71620 F2400.00000
G1 X117.88400 Y129.38100 Z43.20000 E1.74529 F2400.00000
G1 X118.83600 Y129.39799 Z43.20000 E0.03142 F2400.00000
G1 X139.58400 Y129.74899 Z43.20000 E0.68478 F2400.00000
G1 X139.68900 Y129.75000 Z43.20000 E0.00339 F2400.00000
; Layers: 216
G0 X139.68900 Y129.75000 Z43.40000 F2400.00000
G1 X138.79401 Y182.63000 Z43.40000 E1.74529 F2400.00000
G1 X116.88300 Y182.25900 Z43.40000 E0.72317 F2400.00000
G1 X117.77800 Y129.38000 Z43.40000 E1.74526 F2400.00000
G1 X118.79300 Y129.39700 Z43.40000 E0.03350 F2400.00000
G1 X139.68900 Y129.75000 Z43.40000 E0.68967 F2400.00000
G1 X139.79300 Y129.75200 Z43.40000 E0.00336 F2400.00000
; Layers: 217
G0 X139.79300 Y129.75200 Z43.60000 F2400.00000
G1 X138.89900 Y182.63200 Z43.60000 E1.74529 F2400.00000
G1 X116.77800 Y182.25700 Z43.60000 E0.73010 F2400.00000
G1 X117.67200 Y129.37801 Z43.60000 E1.74526 F2400.00000
G1 X118.74900 Y129.39600 Z43.60000 E0.03555 F2400.00000
G1 X139.79300 Y129.75200 Z43.60000 E0.69455 F2400.00000
G1 X139.89799 Y129.75400 Z43.60000 E0.00339 F2400.00000
; Layers: 218
G0 X139.89799 Y129.75400 Z43.80000 F2400.00000
G1 X139.00301 Y182.63400 Z43.80000 E1.74529 F2400.00000
G1 X116.67200 Y182.25600 Z43.80000 E0.73703 F2400.00000
G1 X117.56700 Y129.37601 Z43.80000 E1.74529 F2400.00000
G1 X118.70600 Y129.39500 Z43.80000 E0.03759 F2400.00000
G1 X139.89799 Y129.75400 Z43.80000 E0.69944 F2400.00000
G1 X140.00301 Y129.75600 Z43.80000 E0.00339 F2400.00000
; Layers: 219
G0 X140.00301 Y129.75600 Z44.00000 F2400.00000
G1 X139.10800 Y182.63499 Z44.00000 E1.74526 F2400.00000
G1 X116.56600 Y182.25400 Z44.00000 E0.74399 F2400.00000
G1 X117.46100 Y129.37399 Z44.00000 E1.74529 F2400.00000
G1 X118.66200 Y129.39500 Z44.00000 E0.03964 F2400.00000
G1 X140.00301 Y129.75600 Z44.00000 E0.70435 F2400.00000
G1 X140.10699 Y129.75800 Z44.00000 E0.00336 F2400.00000
; Layers: 220
G0 X140.10699 Y129.75800 Z44.20000 F2400.00000
G1 X139.21201 Y182.63699 Z44.20000 E1.74526 F2400.00000
G1 X116.46000 Y182.25200 Z44.20000 E0.75092 F2400.00000
G1 X117.35500 Y129.37199 Z44.20000 E1.74529 F2400.00000
G1 X118.61900 Y129.39400 Z44.20000 E0.04172 F2400.00000
G1 X140.10699 Y129.75800 Z44.20000 E0.70921 F2400.00000
G1 X140.21201 Y129.75900 Z44.20000 E0.00339 F2400.00000
; Layers: 221
G0 X140.21201 Y129.75900 Z44.40000 F2400.00000
G1 X139.31700 Y182.63901 Z44.40000 E1.74529 F2400.00000
G1 X116.35400 Y182.25000 Z44.40000 E0.75789 F2400.00000
G1 X117.24900 Y129.37100 Z44.40000 E1.74526 F2400.00000
G1 X118.57600 Y129.39301 Z44.40000 E0.04380 F2400.00000
G1 X140.21201 Y129.75900 Z44.40000 E0.71409 F2400.00000
G1 X140.31700 Y129.76100 Z44.40000 E0.00339 F2400.00000
; Layers: 222
G0 X140.31700 Y129.76100 Z44.60000 F2400.00000
G1 X139.42200 Y182.64101 Z44.60000 E1.74529 F2400.00000
G1 X116.24900 Y182.24800 Z44.60000 E0.76482 F2400.00000
G1 X117.14400 Y129.36900 Z44.60000 E1.74526 F2400.00000
G1 X118.53200 Y129.39200 Z44.60000 E0.04581 F2400.00000
G1 X140.31700 Y129.76100 Z44.60000 E0.71901 F2400.00000
G1 X140.42101 Y129.76300 Z44.60000 E0.00336 F2400.00000
; Layers: 223
G0 X140.42101 Y129.76300 Z44.80000 F2400.00000
G1 X139.52600 Y182.64200 Z44.80000 E1.74526 F2400.00000
G1 X116.14300 Y182.24699 Z44.80000 E0.77175 F2400.00000
G1 X117.03800 Y129.36700 Z44.80000 E1.74529 F2400.00000
G1 X118.48900 Y129.39200 Z44.80000 E0.04789 F2400.00000
G1 X140.42101 Y129.76300 Z44.80000 E0.72386 F2400.00000
G1 X140.52600 Y129.76500 Z44.80000 E0.00339 F2400.00000
; Layers: 224
G0 X140.52600 Y129.76500 Z45.00000 F2400.00000
G1 X139.63100 Y182.64400 Z45.00000 E1.74526 F2400.00000
G1 X116.03700 Y182.24500 Z45.00000 E0.77871 F2400.00000
G1 X116.93200 Y129.36501 Z45.00000 E1.74529 F2400.00000
G1 X118.44500 Y129.39101 Z45.00000 E0.04994 F2400.00000
G1 X140.52600 Y129.76500 Z45.00000 E0.72878 F2400.00000
G1 X140.63000 Y129.76601 Z45.00000 E0.00336 F2400.00000
; Layers: 225
G0 X140.63000 Y129.76601 Z45.20000 F2400.00000
G1 X139.73500 Y182.64600 Z45.20000 E1.74529 F2400.00000
G1 X115.93100 Y182.24300 Z45.20000 E0.78564 F2400.00000
G1 X116.82600 Y129.36400 Z45.20000 E1.74526 F2400.00000
G1 X118.40200 Y129.39000 Z45.20000 E0.05202 F2400.00000
G1 X140.63000 Y129.76601 Z45.20000 E0.73363 F2400.00000
G1 X140.73500 Y129.76801 Z45.20000 E0.00339 F2400.00000
; Layers: 226
G0 X140.73500 Y129.76801 Z45.40000 F2400.00000
G1 X139.84000 Y182.64799 Z45.40000 E1.74529 F2400.00000
G1 X115.82500 Y182.24100 Z45.40000 E0.79261 F2400.00000
G1 X116.72000 Y129.36200 Z45.40000 E1.74526 F2400.00000
G1 X118.35900 Y129.38901 Z45.40000 E0.05409 F2400.00000
G1 X140.73500 Y129.76801 Z45.40000 E0.73851 F2400.00000
G1 X140.84000 Y129.77000 Z45.40000 E0.00339 F2400.00000
; Layers: 227
G0 X140.84000 Y129.77000 Z45.60000 F2400.00000
G1 X139.94501 Y182.64999 Z45.60000 E1.74529 F2400.00000
G1 X115.72000 Y182.24001 Z45.60000 E0.79954 F2400.00000
G1 X116.61500 Y129.36000 Z45.60000 E1.74529 F2400.00000
G1 X118.31500 Y129.38901 Z45.60000 E0.05611 F2400.00000
G1 X140.84000 Y129.77000 Z45.60000 E0.74343 F2400.00000
G1 X140.94400 Y129.77200 Z45.60000 E0.00336 F2400.00000
; Layers: 228
G0 X140.94400 Y129.77200 Z45.80000 F2400.00000
G1 X140.04900 Y182.65100 Z45.80000 E1.74526 F2400.00000
G1 X115.61400 Y182.23801 Z45.80000 E0.80647 F2400.00000
G1 X116.50900 Y129.35800 Z45.80000 E1.74529 F2400.00000
G1 X118.27200 Y129.38800 Z45.80000 E0.05819 F2400.00000
G1 X140.94400 Y129.77200 Z45.80000 E0.74828 F2400.00000
G1 X141.04900 Y129.77299 Z45.80000 E0.00339 F2400.00000
; Layers: 229
G0 X141.04900 Y129.77299 Z46.00000 F2400.00000
G1 X140.15401 Y182.65300 Z46.00000 E1.74529 F2400.00000
G1 X115.50800 Y182.23599 Z46.00000 E0.81343 F2400.00000
G1 X116.40300 Y129.35600 Z46.00000 E1.74529 F2400.00000
G1 X118.22800 Y129.38699 Z46.00000 E0.06023 F2400.00000
G1 X141.04900 Y129.77299 Z46.00000 E0.75320 F2400.00000
G1 X141.15300 Y129.77499 Z46.00000 E0.00336 F2400.00000
; Layers: 230
G0 X141.15300 Y129.77499 Z46.20000 F2400.00000
G1 X140.25900 Y182.65500 Z46.20000 E1.74529 F2400.00000
G1 X115.40200 Y182.23399 Z46.20000 E0.82040 F2400.00000
G1 X116.29700 Y129.35500 Z46.20000 E1.74526 F2400.00000
G1 X118.18500 Y129.38699 Z46.20000 E0.06231 F2400.00000
G1 X141.15300 Y129.77499 Z46.20000 E0.75805 F2400.00000
G1 X141.25800 Y129.77699 Z46.20000 E0.00339 F2400.00000
; Layers: 231
G0 X141.25800 Y129.77699 Z46.40000 F2400.00000
G1 X140.36301 Y182.65700 Z46.40000 E1.74529 F2400.00000
G1 X115.29700 Y182.23199 Z46.40000 E0.82730 F2400.00000
G1 X116.19100 Y129.35300 Z46.40000 E1.74526 F2400.00000
G1 X118.14200 Y129.38600 Z46.40000 E0.06439 F2400.00000
G1 X141.25800 Y129.77699 Z46.40000 E0.76294 F2400.00000
G1 X141.36301 Y129.77901 Z46.40000 E0.00339 F2400.00000
; Layers: 232
G0 X141.36301 Y129.77901 Z46.60000 F2400.00000
G1 X140.46800 Y182.65800 Z46.60000 E1.74526 F2400.00000
G1 X115.19100 Y182.23100 Z46.60000 E0.83426 F2400.00000
G1 X116.08600 Y129.35100 Z46.60000 E1.74529 F2400.00000
G1 X118.09800 Y129.38499 Z46.60000 E0.06641 F2400.00000
G1 X141.36301 Y129.77901 Z46.60000 E0.76786 F2400.00000
G1 X141.46700 Y129.78101 Z46.60000 E0.00336 F2400.00000
; Layers: 233
G0 X141.46700 Y129.78101 Z46.80000 F2400.00000
G1 X140.57201 Y182.66000 Z46.80000 E1.74526 F2400.00000
G1 X115.08500 Y182.22900 Z46.80000 E0.84119 F2400.00000
G1 X115.98000 Y129.34900 Z46.80000 E1.74529 F2400.00000
G1 X118.05500 Y129.38400 Z46.80000 E0.06848 F2400.00000
G1 X141.46700 Y129.78101 Z46.80000 E0.77271 F2400.00000
G1 X141.57201 Y129.78200 Z46.80000 E0.00339 F2400.00000
; Layers: 234
G0 X141.57201 Y129.78200 Z47.00000 F2400.00000
G1 X140.67700 Y182.66200 Z47.00000 E1.74529 F2400.00000
G1 X114.97900 Y182.22701 Z47.00000 E0.84816 F2400.00000
G1 X115.87400 Y129.34700 Z47.00000 E1.74529 F2400.00000
G1 X118.01100 Y129.38400 Z47.00000 E0.07053 F2400.00000
G1 X141.57201 Y129.78200 Z47.00000 E0.77762 F2400.00000
G1 X141.67700 Y129.78400 Z47.00000 E0.00339 F2400.00000
; Layers: 235
G0 X141.67700 Y129.78400 Z47.20000 F2400.00000
G1 X140.78200 Y182.66400 Z47.20000 E1.74529 F2400.00000
G1 X114.87300 Y182.22501 Z47.20000 E0.85512 F2400.00000
G1 X115.76800 Y129.34599 Z47.20000 E1.74526 F2400.00000
G1 X117.96800 Y129.38300 Z47.20000 E0.07261 F2400.00000
G1 X141.67700 Y129.78400 Z47.20000 E0.78251 F2400.00000
G1 X141.78101 Y129.78600 Z47.20000 E0.00336 F2400.00000
; Layers: 236
G0 X141.78101 Y129.78600 Z47.40000 F2400.00000
G1 X140.88600 Y182.66499 Z47.40000 E1.74526 F2400.00000
G1 X114.76800 Y182.22301 Z47.40000 E0.86202 F2400.00000
G1 X115.66300 Y129.34399 Z47.40000 E1.74526 F2400.00000
G1 X117.92400 Y129.38200 Z47.40000 E0.07462 F2400.00000
G1 X141.78101 Y129.78600 Z47.40000 E0.78739 F2400.00000
G1 X141.88600 Y129.78799 Z47.40000 E0.00339 F2400.00000
; Layers: 237
G0 X141.88600 Y129.78799 Z47.60000 F2400.00000
G1 X140.99100 Y182.66701 Z47.60000 E1.74526 F2400.00000
G1 X114.66200 Y182.22200 Z47.60000 E0.86898 F2400.00000
G1 X115.55700 Y129.34200 Z47.60000 E1.74529 F2400.00000
G1 X117.88100 Y129.38100 Z47.60000 E0.07670 F2400.00000
G1 X141.88600 Y129.78799 Z47.60000 E0.79228 F2400.00000
G1 X141.99001 Y129.78900 Z47.60000 E0.00336 F2400.00000
; Layers: 238
G0 X141.99001 Y129.78900 Z47.80000 F2400.00000
G1 X141.09500 Y182.66901 Z47.80000 E1.74529 F2400.00000
G1 X114.55600 Y182.22000 Z47.80000 E0.87591 F2400.00000
G1 X115.45100 Y129.34000 Z47.80000 E1.74529 F2400.00000
G1 X117.83800 Y129.38100 Z47.80000 E0.07878 F2400.00000
G1 X141.99001 Y129.78900 Z47.80000 E0.79713 F2400.00000
G1 X142.09500 Y129.79100 Z47.80000 E0.00339 F2400.00000
; Layers: 239
G0 X142.09500 Y129.79100 Z48.00000 F2400.00000
G1 X141.20000 Y182.67101 Z48.00000 E1.74529 F2400.00000
G1 X114.45000 Y182.21800 Z48.00000 E0.88288 F2400.00000
G1 X115.34500 Y129.33800 Z48.00000 E1.74529 F2400.00000
G1 X117.79400 Y129.38000 Z48.00000 E0.08083 F2400.00000
G1 X142.09500 Y129.79100 Z48.00000 E0.80205 F2400.00000
G1 X142.20000 Y129.79300 Z48.00000 E0.00339 F2400.00000
; Layers: 240
G0 X142.20000 Y129.79300 Z48.20000 F2400.00000
G1 X141.30499 Y182.67300 Z48.20000 E1.74529 F2400.00000
G1 X114.34400 Y182.21600 Z48.20000 E0.88984 F2400.00000
G1 X115.23900 Y129.33701 Z48.20000 E1.74526 F2400.00000
G1 X117.75100 Y129.37900 Z48.20000 E0.08291 F2400.00000
G1 X142.20000 Y129.79300 Z48.20000 E0.80693 F2400.00000
G1 X142.30400 Y129.79500 Z48.20000 E0.00336 F2400.00000
; Layers: 241
G0 X142.30400 Y129.79500 Z48.40000 F2400.00000
G1 X141.40900 Y182.67400 Z48.40000 E1.74526 F2400.00000
G1 X114.23900 Y182.21400 Z48.40000 E0.89674 F2400.00000
G1 X115.13400 Y129.33501 Z48.40000 E1.74526 F2400.00000
G1 X117.70700 Y129.37801 Z48.40000 E0.08492 F2400.00000
G1 X142.30400 Y129.79500 Z48.40000 E0.81182 F2400.00000
G1 X142.40900 Y129.79601 Z48.40000 E0.00339 F2400.00000
; Layers: 242
G0 X142.40900 Y129.79601 Z48.60000 F2400.00000
G1 X141.51401 Y182.67599 Z48.60000 E1.74529 F2400.00000
G1 X114.13300 Y182.21300 Z48.60000 E0.90370 F2400.00000
G1 X115.02800 Y129.33299 Z48.60000 E1.74529 F2400.00000
G1 X117.66400 Y129.37801 Z48.60000 E0.08700 F2400.00000
G1 X142.40900 Y129.79601 Z48.60000 E0.81670 F2400.00000
G1 X142.51300 Y129.79800 Z48.60000 E0.00336 F2400.00000
; Layers: 243
G0 X142.51300 Y129.79800 Z48.80000 F2400.00000
G1 X141.61900 Y182.67799 Z48.80000 E1.74529 F2400.00000
G1 X114.02700 Y182.21100 Z48.80000 E0.91067 F2400.00000
G1 X114.92200 Y129.33099 Z48.80000 E1.74529 F2400.00000
G1 X117.62100 Y129.37700 Z48.80000 E0.08908 F2400.00000
G1 X142.51300 Y129.79800 Z48.80000 E0.82155 F2400.00000
G1 X142.61800 Y129.80000 Z48.80000 E0.00339 F2400.00000
; Layers: 244
G0 X142.61800 Y129.80000 Z49.00000 F2400.00000
G1 X141.72301 Y182.67999 Z49.00000 E1.74529 F2400.00000
G1 X113.92100 Y182.20900 Z49.00000 E0.91760 F2400.00000
G1 X114.81600 Y129.33000 Z49.00000 E1.74526 F2400.00000
G1 X117.57700 Y129.37601 Z49.00000 E0.09113 F2400.00000
G1 X142.61800 Y129.80000 Z49.00000 E0.82647 F2400.00000
G1 X142.72301 Y129.80200 Z49.00000 E0.00339 F2400.00000
; Layers: 245
G0 X142.72301 Y129.80200 Z49.20000 F2400.00000
G1 X141.82800 Y182.68100 Z49.20000 E1.74526 F2400.00000
G1 X113.81600 Y182.20700 Z49.20000 E0.92453 F2400.00000
G1 X114.71000 Y129.32800 Z49.20000 E1.74526 F2400.00000
G1 X117.53400 Y129.37601 Z49.20000 E0.09321 F2400.00000
G1 X142.72301 Y129.80200 Z49.20000 E0.83136 F2400.00000
G1 X142.82700 Y129.80400 Z49.20000 E0.00336 F2400.00000
; Layers: 246
G0 X142.82700 Y129.80400 Z49.40000 F2400.00000
G1 X141.93201 Y182.68300 Z49.40000 E1.74526 F2400.00000
G1 X113.71000 Y182.20599 Z49.40000 E0.93146 F2400.00000
G1 X114.60500 Y129.32600 Z49.40000 E1.74529 F2400.00000
G1 X117.49000 Y129.37500 Z49.40000 E0.09522 F2400.00000
G1 X142.82700 Y129.80400 Z49.40000 E0.83624 F2400.00000
G1 X142.93201 Y129.80499 Z49.40000 E0.00339 F2400.00000
; Layers: 247
G0 X142.93201 Y129.80499 Z49.60000 F2400.00000
G1 X142.03700 Y182.68500 Z49.60000 E1.74529 F2400.00000
G1 X113.60400 Y182.20399 Z49.60000 E0.93842 F2400.00000
G1 X114.49900 Y129.32401 Z49.60000 E1.74529 F2400.00000
G1 X117.44700 Y129.37399 Z49.60000 E0.09730 F2400.00000
G1 X142.93201 Y129.80499 Z49.60000 E0.84113 F2400.00000
G1 X143.03700 Y129.80701 Z49.60000 E0.00339 F2400.00000
; Layers: 248
G0 X143.03700 Y129.80701 Z49.80000 F2400.00000
G1 X142.14200 Y182.68700 Z49.80000 E1.74529 F2400.00000
G1 X113.49800 Y182.20200 Z49.80000 E0.94539 F2400.00000
G1 X114.39300 Y129.32201 Z49.80000 E1.74529 F2400.00000
G1 X117.40400 Y129.37300 Z49.80000 E0.09938 F2400.00000
G1 X143.03700 Y129.80701 Z49.80000 E0.84601 F2400.00000
G1 X143.14101 Y129.80901 Z49.80000 E0.00336 F2400.00000
; Layers: 249
G0 X143.14101 Y129.80901 Z50.00000 F2400.00000
G1 X142.24600 Y182.68800 Z50.00000 E1.74526 F2400.00000
G1 X113.39200 Y182.20000 Z50.00000 E0.95232 F2400.00000
G1 X114.28700 Y129.32100 Z50.00000 E1.74526 F2400.00000
G1 X117.36000 Y129.37300 Z50.00000 E0.10142 F2400.00000
G1 X143.14101 Y129.80901 Z50.00000 E0.85089 F2400.00000
G1 X143.24600 Y129.81100 Z50.00000 E0.00339 F2400.00000
; Layers: 250
G0 X143.24600 Y129.81100 Z50.20000 F2400.00000
G1 X142.35100 Y182.69000 Z50.20000 E1.74526 F2400.00000
G1 X113.28700 Y182.19800 Z50.20000 E0.95925 F2400.00000
G1 X114.18200 Y129.31900 Z50.20000 E1.74526 F2400.00000
G1 X117.31700 Y129.37199 Z50.20000 E0.10347 F2400.00000
G1 X143.24600 Y129.81100 Z50.20000 E0.85578 F2400.00000
G1 X143.35001 Y129.81200 Z50.20000 E0.00336 F2400.00000
; Layers: 251
G0 X143.35001 Y129.81200 Z50.40000 F2400.00000
G1 X142.45500 Y182.69200 Z50.40000 E1.74529 F2400.00000
G1 X113.18100 Y182.19701 Z50.40000 E0.96618 F2400.00000
G1 X114.07600 Y129.31700 Z50.40000 E1.74529 F2400.00000
G1 X117.27300 Y129.37100 Z50.40000 E0.10552 F2400.00000
G1 X143.35001 Y129.81200 Z50.40000 E0.86066 F2400.00000
G1 X143.45500 Y129.81400 Z50.40000 E0.00339 F2400.00000
; Layers: 252
G0 X143.45500 Y129.81400 Z50.60000 F2400.00000
G1 X142.56000 Y182.69400 Z50.60000 E1.74529 F2400.00000
G1 X113.07500 Y182.19501 Z50.60000 E0.97314 F2400.00000
G1 X113.97000 Y129.31500 Z50.60000 E1.74529 F2400.00000
G1 X117.23000 Y129.37000 Z50.60000 E0.10760 F2400.00000
G1 X143.45500 Y129.81400 Z50.60000 E0.86555 F2400.00000
G1 X143.56000 Y129.81599 Z50.60000 E0.00339 F2400.00000
; Layers: 253
G0 X143.56000 Y129.81599 Z50.80000 F2400.00000
G1 X142.66499 Y182.69600 Z50.80000 E1.74529 F2400.00000
G1 X112.96900 Y182.19299 Z50.80000 E0.98011 F2400.00000
G1 X113.86400 Y129.31300 Z50.80000 E1.74529 F2400.00000
G1 X117.18600 Y129.37000 Z50.80000 E0.10964 F2400.00000
G1 X143.56000 Y129.81599 Z50.80000 E0.87047 F2400.00000
G1 X143.66400 Y129.81799 Z50.80000 E0.00336 F2400.00000
; Layers: 254
G0 X143.66400 Y129.81799 Z51.00000 F2400.00000
G1 X142.76900 Y182.69701 Z51.00000 E1.74526 F2400.00000
G1 X112.86300 Y182.19099 Z51.00000 E0.98704 F2400.00000
G1 X113.75800 Y129.31200 Z51.00000 E1.74526 F2400.00000
G1 X117.14300 Y129.36900 Z51.00000 E0.11172 F2400.00000
G1 X143.66400 Y129.81799 Z51.00000 E0.87532 F2400.00000
G1 X143.76900 Y129.81900 Z51.00000 E0.00339 F2400.00000
; Layers: 255
G0 X143.76900 Y129.81900 Z51.20000 F2400.00000
G1 X142.87399 Y182.69901 Z51.20000 E1.74529 F2400.00000
G1 X112.75800 Y182.18900 Z51.20000 E0.99397 F2400.00000
G1 X113.65300 Y129.31000 Z51.20000 E1.74526 F2400.00000
G1 X117.10000 Y129.36800 Z51.20000 E0.11377 F2400.00000
G1 X143.76900 Y129.81900 Z51.20000 E0.88020 F2400.00000
G1 X143.87300 Y129.82100 Z51.20000 E0.00336 F2400.00000
; Layers: 256
G0 X143.87300 Y129.82100 Z51.40000 F2400.00000
G1 X142.97900 Y182.70100 Z51.40000 E1.74529 F2400.00000
G1 X112.65200 Y182.18800 Z51.40000 E1.00093 F2400.00000
G1 X113.54700 Y129.30800 Z51.40000 E1.74529 F2400.00000
G1 X117.05600 Y129.36700 Z51.40000 E0.11581 F2400.00000
G1 X143.87300 Y129.82100 Z51.40000 E0.88509 F2400.00000
G1 X143.97800 Y129.82300 Z51.40000 E0.00339 F2400.00000
; Layers: 257
G0 X143.97800 Y129.82300 Z51.60000 F2400.00000
G1 X143.08299 Y182.70300 Z51.60000 E1.74529 F2400.00000
G1 X112.54600 Y182.18600 Z51.60000 E1.00787 F2400.00000
G1 X113.44100 Y129.30600 Z51.60000 E1.74529 F2400.00000
G1 X117.01300 Y129.36700 Z51.60000 E0.11789 F2400.00000
G1 X143.97800 Y129.82300 Z51.60000 E0.88997 F2400.00000
G1 X144.08299 Y129.82500 Z51.60000 E0.00339 F2400.00000
; Layers: 258
G0 X144.08299 Y129.82500 Z51.80000 F2400.00000
G1 X143.18800 Y182.70399 Z51.80000 E1.74526 F2400.00000
G1 X112.44000 Y182.18401 Z51.80000 E1.01483 F2400.00000
G1 X113.33500 Y129.30400 Z51.80000 E1.74529 F2400.00000
G1 X116.96900 Y129.36600 Z51.80000 E0.11994 F2400.00000
G1 X144.08299 Y129.82500 Z51.80000 E0.89489 F2400.00000
G1 X144.18700 Y129.82700 Z51.80000 E0.00336 F2400.00000
; Layers: 259
G0 X144.18700 Y129.82700 Z52.00000 F2400.00000
G1 X143.29201 Y182.70599 Z52.00000 E1.74526 F2400.00000
G1 X112.33500 Y182.18201 Z52.00000 E1.02173 F2400.00000
G1 X113.22900 Y129.30299 Z52.00000 E1.74526 F2400.00000
G1 X116.92600 Y129.36501 Z52.00000 E0.12202 F2400.00000
G1 X144.18700 Y129.82700 Z52.00000 E0.89974 F2400.00000
G1 X144.29201 Y129.82800 Z52.00000 E0.00339 F2400.00000
; Layers: 260
G0 X144.29201 Y129.82800 Z52.20000 F2400.00000
G1 X143.39700 Y182.70799 Z52.20000 E1.74529 F2400.00000
G1 X112.22900 Y182.17999 Z52.20000 E1.02869 F2400.00000
G1 X113.12400 Y129.30099 Z52.20000 E1.74526 F2400.00000
G1 X116.88300 Y129.36400 Z52.20000 E0.12406 F2400.00000
G1 X144.29201 Y129.82800 Z52.20000 E0.90463 F2400.00000
G1 X144.39700 Y129.83000 Z52.20000 E0.00339 F2400.00000
; Layers: 261
G0 X144.39700 Y129.83000 Z52.40000 F2400.00000
G1 X143.50200 Y182.71001 Z52.40000 E1.74529 F2400.00000
G1 X112.12300 Y182.17900 Z52.40000 E1.03566 F2400.00000
G1 X113.01800 Y129.29900 Z52.40000 E1.74529 F2400.00000
G1 X116.83900 Y129.36400 Z52.40000 E0.12611 F2400.00000
G1 X144.39700 Y129.83000 Z52.40000 E0.90954 F2400.00000
G1 X144.50101 Y129.83200 Z52.40000 E0.00336 F2400.00000
; Layers: 262
G0 X144.50101 Y129.83200 Z52.60000 F2400.00000
G1 X143.60600 Y182.71100 Z52.60000 E1.74526 F2400.00000
G1 X112.01700 Y182.17700 Z52.60000 E1.04259 F2400.00000
G1 X112.91200 Y129.29700 Z52.60000 E1.74529 F2400.00000
G1 X116.79600 Y129.36301 Z52.60000 E0.12819 F2400.00000
G1 X144.50101 Y129.83200 Z52.60000 E0.91440 F2400.00000
G1 X144.60600 Y129.83400 Z52.60000 E0.00339 F2400.00000
; Layers: 263
G0 X144.60600 Y129.83400 Z52.80000 F2400.00000
G1 X143.71100 Y182.71300 Z52.80000 E1.74526 F2400.00000
G1 X111.91100 Y182.17500 Z52.80000 E1.04955 F2400.00000
G1 X112.80600 Y129.29601 Z52.80000 E1.74526 F2400.00000
G1 X116.75200 Y129.36200 Z52.80000 E0.13024 F2400.00000
G1 X144.60600 Y129.83400 Z52.80000 E0.91931 F2400.00000
G1 X144.71001 Y129.83501 Z52.80000 E0.00336 F2400.00000
; Layers: 264
G0 X144.71001 Y129.83501 Z53.00000 F2400.00000
G1 X143.81500 Y182.71500 Z53.00000 E1.74529 F2400.00000
G1 X111.80600 Y182.17300 Z53.00000 E1.05645 F2400.00000
G1 X112.70100 Y129.29401 Z53.00000 E1.74526 F2400.00000
G1 X116.70900 Y129.36200 Z53.00000 E0.13228 F2400.00000
G1 X144.71001 Y129.83501 Z53.00000 E0.92417 F2400.00000
G1 X144.81500 Y129.83701 Z53.00000 E0.00339 F2400.00000
; Layers: 265
G0 X144.81500 Y129.83701 Z53.20000 F2400.00000
G1 X143.92000 Y182.71700 Z53.20000 E1.74529 F2400.00000
G1 X111.70000 Y182.17200 Z53.20000 E1.06341 F2400.00000
G1 X112.59500 Y129.29201 Z53.20000 E1.74529 F2400.00000
G1 X116.66600 Y129.36099 Z53.20000 E0.13436 F2400.00000
G1 X144.81500 Y129.83701 Z53.20000 E0.92905 F2400.00000
G1 X144.92000 Y129.83900 Z53.20000 E0.00339 F2400.00000
; Layers: 266
G0 X144.92000 Y129.83900 Z53.40000 F2400.00000
G1 X144.02499 Y182.71899 Z53.40000 E1.74529 F2400.00000
G1 X111.59400 Y182.17000 Z53.40000 E1.07038 F2400.00000
G1 X112.48900 Y129.28999 Z53.40000 E1.74529 F2400.00000
G1 X116.62200 Y129.36000 Z53.40000 E0.13641 F2400.00000
G1 X144.92000 Y129.83900 Z53.40000 E0.93397 F2400.00000
G1 X145.02400 Y129.84100 Z53.40000 E0.00336 F2400.00000
; Layers: 267
G0 X145.02400 Y129.84100 Z53.60000 F2400.00000
G1 X144.12900 Y182.72000 Z53.60000 E1.74526 F2400.00000
G1 X111.48800 Y182.16800 Z53.60000 E1.07731 F2400.00000
G1 X112.38300 Y129.28799 Z53.60000 E1.74529 F2400.00000
G1 X116.57900 Y129.35899 Z53.60000 E0.13849 F2400.00000
G1 X145.02400 Y129.84100 Z53.60000 E0.93882 F2400.00000
G1 X145.12900 Y129.84300 Z53.60000 E0.00339 F2400.00000
; Layers: 268
G0 X145.12900 Y129.84300 Z53.80000 F2400.00000
G1 X144.23399 Y182.72200 Z53.80000 E1.74526 F2400.00000
G1 X111.38200 Y182.16600 Z53.80000 E1.08427 F2400.00000
G1 X112.27700 Y129.28700 Z53.80000 E1.74526 F2400.00000
G1 X116.53500 Y129.35899 Z53.80000 E0.14053 F2400.00000
G1 X145.12900 Y129.84300 Z53.80000 E0.94374 F2400.00000
G1 X145.23300 Y129.84399 Z53.80000 E0.00336 F2400.00000
; Layers: 269
G0 X145.23300 Y129.84399 Z54.00000 F2400.00000
G1 X144.33900 Y182.72400 Z54.00000 E1.74529 F2400.00000
G1 X111.27700 Y182.16400 Z54.00000 E1.09120 F2400.00000
G1 X112.17200 Y129.28500 Z54.00000 E1.74526 F2400.00000
G1 X116.49200 Y129.35800 Z54.00000 E0.14258 F2400.00000
G1 X145.23300 Y129.84399 Z54.00000 E0.94859 F2400.00000
G1 X145.33800 Y129.84599 Z54.00000 E0.00339 F2400.00000
; Layers: 270
G0 X145.33800 Y129.84599 Z54.20000 F2400.00000
G1 X144.44299 Y182.72600 Z54.20000 E1.74529 F2400.00000
G1 X111.17100 Y182.16299 Z54.20000 E1.09813 F2400.00000
G1 X112.06600 Y129.28300 Z54.20000 E1.74529 F2400.00000
G1 X116.44900 Y129.35699 Z54.20000 E0.14466 F2400.00000
G1 X145.33800 Y129.84599 Z54.20000 E0.95347 F2400.00000
G1 X145.44299 Y129.84801 Z54.20000 E0.00339 F2400.00000
; Layers: 271
G0 X145.44299 Y129.84801 Z54.40000 F2400.00000
G1 X144.54800 Y182.72701 Z54.40000 E1.74526 F2400.00000
G1 X111.06500 Y182.16100 Z54.40000 E1.10510 F2400.00000
G1 X111.96000 Y129.28101 Z54.40000 E1.74529 F2400.00000
G1 X116.40500 Y129.35600 Z54.40000 E0.14671 F2400.00000
G1 X145.44299 Y129.84801 Z54.40000 E0.95839 F2400.00000
G1 X145.54700 Y129.85001 Z54.40000 E0.00336 F2400.00000
; Layers: 272
G0 X145.54700 Y129.85001 Z54.60000 F2400.00000
G1 X144.65199 Y182.72900 Z54.60000 E1.74526 F2400.00000
G1 X110.95900 Y182.15900 Z54.60000 E1.11203 F2400.00000
G1 X111.85400 Y129.27901 Z54.60000 E1.74529 F2400.00000
G1 X116.36200 Y129.35600 Z54.60000 E0.14879 F2400.00000
G1 X145.54700 Y129.85001 Z54.60000 E0.96324 F2400.00000
G1 X145.65199 Y129.85100 Z54.60000 E0.00339 F2400.00000
; Layers: 273
G0 X145.65199 Y129.85100 Z54.80000 F2400.00000
G1 X144.75700 Y182.73100 Z54.80000 E1.74529 F2400.00000
G1 X110.85400 Y182.15700 Z54.80000 E1.11896 F2400.00000
G1 X111.74800 Y129.27800 Z54.80000 E1.74526 F2400.00000
G1 X116.31800 Y129.35500 Z54.80000 E0.15083 F2400.00000
G1 X145.65199 Y129.85100 Z54.80000 E0.96816 F2400.00000
G1 X145.75700 Y129.85300 Z54.80000 E0.00339 F2400.00000
; Layers: 274
G0 X145.75700 Y129.85300 Z55.00000 F2400.00000
G1 X144.86200 Y182.73300 Z55.00000 E1.74529 F2400.00000
G1 X110.74800 Y182.15500 Z55.00000 E1.12592 F2400.00000
G1 X111.64300 Y129.27600 Z55.00000 E1.74526 F2400.00000
G1 X116.27500 Y129.35400 Z55.00000 E0.15288 F2400.00000
G1 X145.75700 Y129.85300 Z55.00000 E0.97305 F2400.00000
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
G0 X145.86099 Y129.85500 Z55.20000 F2400.00000
G1 X145.96600 Y129.85699 Z55.20000 E0.00339 F2400.00000
G1 X145.51371 Y130.19071 Z55.20000 E0.01855 F1800.00000
G1 X144.63028 Y182.38672 Z55.20000 E1.72272 F1800.00000
G1 X110.98928 Y181.81828 Z55.20000 E1.11031 F1800.00000
G1 X111.87272 Y129.62125 Z55.20000 E1.72275 F1800.00000
G1 X116.22524 Y129.69450 Z55.20000 E0.14365 F1800.00000
G1 X145.51371 Y130.19071 Z55.20000 E0.96666 F1800.00000
G0 X145.51371 Y130.19071 Z55.20000 F20000.00000
G1 X145.16643 Y130.52643 Z55.20000 E0.01594 F1800.00000
G1 X144.29456 Y182.03945 Z55.20000 E1.70017 F1800.00000
G1 X111.33656 Y181.48255 Z55.20000 E1.08777 F1800.00000
G1 X112.20845 Y129.96850 Z55.20000 E1.70021 F1800.00000
G1 X116.21947 Y130.03600 Z55.20000 E0.13238 F1800.00000
G1 X145.16643 Y130.52643 Z55.20000 E0.95539 F1800.00000
G0 X145.16643 Y130.52643 Z55.20000 F20000.00000
G1 X144.81915 Y130.86214 Z55.20000 E0.01594 F1800.00000
G1 X143.95884 Y181.69218 Z55.20000 E1.67763 F1800.00000
G1 X111.68384 Y181.14682 Z55.20000 E1.06523 F1800.00000
G1 X112.54417 Y130.31575 Z55.20000 E1.67767 F1800.00000
G1 X116.21370 Y130.37750 Z55.20000 E0.12111 F1800.00000
G1 X144.81915 Y130.86214 Z55.20000 E0.94412 F1800.00000
G0 X144.81915 Y130.86214 Z55.20000 F20000.00000
G1 X144.47187 Y131.19786 Z55.20000 E0.01594 F1700.00000
G1 X143.62312 Y181.34491 Z55.20000 E1.65509 F1700.00000
G1 X112.03112 Y180.81108 Z55.20000 E1.04268 F1700.00000
G1 X112.87989 Y130.66299 Z55.20000 E1.65512 F1700.00000
G1 X116.20794 Y130.71900 Z55.20000 E0.10984 F1700.00000
G1 X144.47187 Y131.19786 Z55.20000 E0.93284 F1700.00000
G0 X144.47187 Y131.19786 Z55.20000 F20000.00000
G1 X144.12459 Y131.53357 Z55.20000 E0.01594 F1700.00000
G1 X143.28740 Y180.99764 Z55.20000 E1.63255 F1700.00000
G1 X112.37840 Y180.47535 Z55.20000 E1.02014 F1700.00000
G1 X113.21561 Y131.01024 Z55.20000 E1.63258 F1700.00000
G1 X116.20217 Y131.06050 Z55.20000 E0.09857 F1700.00000
G1 X144.12459 Y131.53357 Z55.20000 E0.92157 F1700.00000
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
G1 X142.38818 Y133.21215 Z55.20000 E0.01594 F1600.00000
G1 X141.60879 Y179.26128 Z55.20000 E1.51984 F1600.00000
G1 X114.11481 Y178.79670 Z55.20000 E0.90743 F1600.00000
G1 X114.89422 Y132.74648 Z55.20000 E1.51987 F1600.00000
G1 X116.17334 Y132.76801 Z55.20000 E0.04222 F1600.00000
G1 X142.38818 Y133.21215 Z55.20000 E0.86521 F1600.00000
G0 X142.38818 Y133.21215 Z55.20000 F20000.00000
G1 X142.04090 Y133.54786 Z55.20000 E0.01594 F1600.00000
G1 X141.27307 Y178.91401 Z55.20000 E1.49730 F1600.00000
G1 X114.46209 Y178.46097 Z55.20000 E0.88489 F1600.00000
G1 X115.22994 Y133.09373 Z55.20000 E1.49733 F1600.00000
G1 X116.16757 Y133.10951 Z55.20000 E0.03095 F1600.00000
G1 X142.04090 Y133.54786 Z55.20000 E0.85394 F1600.00000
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
G1 X140.30450 Y135.22644 Z55.20000 E0.01594 F1500.00000
G1 X139.59446 Y177.17765 Z55.20000 E1.38459 F1500.00000
G1 X116.19850 Y176.78232 Z55.20000 E0.77218 F1500.00000
G1 X116.90855 Y134.83006 Z55.20000 E1.38462 F1500.00000
G1 X140.30450 Y135.22644 Z55.20000 E0.77218 F1500.00000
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
G1 X138.56809 Y136.90502 Z55.20000 E0.01594 F1400.00000
G1 X137.91586 Y175.44129 Z55.20000 E1.27188 F1400.00000
G1 X117.93490 Y175.10366 Z55.20000 E0.65947 F1400.00000
G1 X118.58715 Y136.56649 Z55.20000 E1.27191 F1400.00000
G1 X138.56809 Y136.90502 Z55.20000 E0.65947 F1400.00000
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
G1 X136.48441 Y138.91931 Z55.20000 E0.01594 F1300.00000
G1 X135.90153 Y173.35766 Z55.20000 E1.13663 F1300.00000
G1 X120.01859 Y173.08928 Z55.20000 E0.52421 F1300.00000
G1 X120.60148 Y138.65022 Z55.20000 E1.13665 F1300.00000
G1 X136.48441 Y138.91931 Z55.20000 E0.52421 F1300.00000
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
G1 X134.74800 Y140.59789 Z55.20000 E0.01594 F1200.00000
G1 X134.22292 Y171.62130 Z55.20000 E1.02392 F1200.00000
G1 X121.75500 Y171.41063 Z55.20000 E0.41150 F1200.00000
G1 X122.28008 Y140.38665 Z55.20000 E1.02394 F1200.00000
G1 X134.74800 Y140.59789 Z55.20000 E0.41150 F1200.00000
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
G1 X146.07001 Y129.85800 Z55.40000 E0.00336 F2400.00000
G1 X145.92015 Y132.56605 Z55.40000 E-0.76000 F2400.00000
G1 X145.92015 Y132.56605 Z55.40000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z55.70000 F20000.00000
G0 X144.89328 Y130.23490 F20000.00000
G0 Z55.40000 F20000.00000
G0 X144.89328 Y130.23490 Z55.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X111.24120 Y163.88698 Z55.40000 E1.57051 F2400.00000
G1 X111.30195 Y160.29738 Z55.40000 E0.11847 F2400.00000
G1 X133.14280 Y182.13823 Z55.40000 E1.01929 F2400.00000
G1 X130.71972 Y182.09725 Z55.40000 E0.07997 F2400.00000
G1 X144.92621 Y167.89076 Z55.40000 E0.66300 F2400.00000
G1 X144.86932 Y171.25148 Z55.40000 E0.11092 F2400.00000
G1 X111.67831 Y138.06047 Z55.40000 E1.54899 F2400.00000
G1 X111.63052 Y140.88439 Z55.40000 E0.09320 F2400.00000
G1 X122.65637 Y129.85853 Z55.40000 E0.51457 F2400.00000
G1 X126.14876 Y129.91764 Z55.40000 E0.11527 F2400.00000
G1 X145.24569 Y149.01457 Z55.40000 E0.89124 F2400.00000
G1 X145.31554 Y144.88816 Z55.40000 E0.13619 F2400.00000
G1 X110.98165 Y179.22204 Z55.40000 E1.60233 F2400.00000
G1 X111.05104 Y175.12199 Z55.40000 E0.13532 F2400.00000
G1 X117.80796 Y181.87891 Z55.40000 E0.31534 F2400.00000
G1 X115.89490 Y181.84656 Z55.40000 E0.06314 F2400.00000
G1 X145.18576 Y152.55569 Z55.40000 E1.36698 F2400.00000
G1 X145.12024 Y156.42688 Z55.40000 E0.12777 F2400.00000
G1 X118.48123 Y129.78787 Z55.40000 E1.24322 F2400.00000
G1 X115.24416 Y129.73298 Z55.40000 E0.10684 F2400.00000
G1 X111.76029 Y133.21685 Z55.40000 E0.16259 F2400.00000
G1 X111.80376 Y130.64816 Z55.40000 E0.08478 F2400.00000
G1 X144.99478 Y163.83918 Z55.40000 E1.54899 F2400.00000
G1 X145.05598 Y160.22323 Z55.40000 E0.11934 F2400.00000
G1 X123.30731 Y181.97190 Z55.40000 E1.01499 F2400.00000
G1 X125.47538 Y182.00857 Z55.40000 E0.07156 F2400.00000
G1 X111.17650 Y167.70968 Z55.40000 E0.66732 F2400.00000
G1 X111.11142 Y171.55451 Z55.40000 E0.12690 F2400.00000
G1 X145.44531 Y137.22062 Z55.40000 E1.60233 F2400.00000
G1 X145.37115 Y141.60227 Z55.40000 E0.14462 F2400.00000
G1 X133.81629 Y130.04742 Z55.40000 E0.53925 F2400.00000
G1 X130.06867 Y129.98399 Z55.40000 E0.12369 F2400.00000
G1 X111.50074 Y148.55192 Z55.40000 E0.86655 F2400.00000
G1 X111.55286 Y145.47277 Z55.40000 E0.10163 F2400.00000
G1 X144.74387 Y178.66378 Z55.40000 E1.54899 F2400.00000
G1 X144.79643 Y175.55830 Z55.40000 E0.10250 F2400.00000
G1 X138.13213 Y182.22260 Z55.40000 E0.31102 F2400.00000
G1 X140.81021 Y182.26788 Z55.40000 E0.08839 F2400.00000
G1 X111.42740 Y152.88507 Z55.40000 E1.37127 F2400.00000
G1 X111.37097 Y156.21945 Z55.40000 E0.11005 F2400.00000
G1 X137.48098 Y130.10944 Z55.40000 E1.21853 F2400.00000
G1 X141.48383 Y130.17719 Z55.40000 E0.13211 F2400.00000
G1 X145.49661 Y134.18997 Z55.40000 E0.18727 F2400.00000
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
G1 X146.17500 Y129.86000 Z55.60000 E0.00339 F2400.00000
G1 X146.02416 Y132.56706 Z55.60000 E-0.76000 F2400.00000
G1 X146.02416 Y132.56706 Z55.60000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z55.90000 F20000.00000
G0 X144.89400 Y130.23417 F20000.00000
G0 Z55.60000 F20000.00000
G0 X144.89400 Y130.23417 Z55.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X111.13333 Y163.99484 Z55.60000 E1.57558 F2400.00000
G1 X111.19768 Y160.19311 Z55.60000 E0.12548 F2400.00000
G1 X133.14289 Y182.13832 Z55.60000 E1.02416 F2400.00000
G1 X130.71966 Y182.09731 Z55.60000 E0.07998 F2400.00000
G1 X145.03203 Y167.78494 Z55.60000 E0.66794 F2400.00000
G1 X144.97163 Y171.35378 Z55.60000 E0.11779 F2400.00000
G1 X111.57404 Y137.95619 Z55.60000 E1.55863 F2400.00000
G1 X111.52265 Y140.99225 Z55.60000 E0.10020 F2400.00000
G1 X122.65674 Y129.85817 Z55.60000 E0.51962 F2400.00000
G1 X126.14833 Y129.91721 Z55.60000 E0.11524 F2400.00000
G1 X145.34799 Y149.11687 Z55.60000 E0.89603 F2400.00000
G1 X145.42135 Y144.78234 Z55.60000 E0.14306 F2400.00000
G1 X110.87379 Y179.32991 Z55.60000 E1.61230 F2400.00000
G1 X110.94677 Y175.01772 Z55.60000 E0.14232 F2400.00000
G1 X117.80785 Y181.87880 Z55.60000 E0.32020 F2400.00000
G1 X115.89503 Y181.84643 Z55.60000 E0.06313 F2400.00000
G1 X145.29158 Y152.44987 Z55.60000 E1.37191 F2400.00000
G1 X145.22254 Y156.52917 Z55.60000 E0.13464 F2400.00000
G1 X118.48092 Y129.78756 Z55.60000 E1.24801 F2400.00000
G1 X115.24440 Y129.73274 Z55.60000 E0.10682 F2400.00000
G1 X111.65243 Y133.32472 Z55.60000 E0.16763 F2400.00000
G1 X111.69949 Y130.54389 Z55.60000 E0.09178 F2400.00000
G1 X145.09708 Y163.94148 Z55.60000 E1.55863 F2400.00000
G1 X145.16180 Y160.11741 Z55.60000 E0.12621 F2400.00000
G1 X123.30734 Y181.97187 Z55.60000 E1.01993 F2400.00000
G1 X125.47537 Y182.00856 Z55.60000 E0.07156 F2400.00000
G1 X111.07222 Y167.60541 Z55.60000 E0.67218 F2400.00000
G1 X111.00356 Y171.66238 Z55.60000 E0.13390 F2400.00000
G1 X145.55113 Y137.11481 Z55.60000 E1.61230 F2400.00000
G1 X145.47345 Y141.70457 Z55.60000 E0.15148 F2400.00000
G1 X133.81573 Y130.04685 Z55.60000 E0.54405 F2400.00000
G1 X130.06916 Y129.98350 Z55.60000 E0.12365 F2400.00000
G1 X111.39288 Y148.65978 Z55.60000 E0.87160 F2400.00000
G1 X111.44859 Y145.36850 Z55.60000 E0.10863 F2400.00000
G1 X144.84617 Y178.76608 Z55.60000 E1.55863 F2400.00000
G1 X144.90226 Y175.45247 Z55.60000 E0.10936 F2400.00000
G1 X138.13197 Y182.22276 Z55.60000 E0.31596 F2400.00000
G1 X140.81041 Y182.26809 Z55.60000 E0.08840 F2400.00000
G1 X111.32313 Y152.78080 Z55.60000 E1.37614 F2400.00000
G1 X111.26311 Y156.32731 Z55.60000 E0.11705 F2400.00000
G1 X137.48158 Y130.10884 Z55.60000 E1.22359 F2400.00000
G1 X141.48314 Y130.17650 Z55.60000 E0.13207 F2400.00000
G1 X145.59890 Y134.29226 Z55.60000 E0.19208 F2400.00000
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
G1 X146.28000 Y129.86200 Z55.80000 E0.00339 F2400.00000
G1 X146.12915 Y132.56906 Z55.80000 E-0.76000 F2400.00000
G1 X146.12915 Y132.56906 Z55.80000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z56.10000 F20000.00000
G0 X144.89380 Y130.23437 F20000.00000
G0 Z55.80000 F20000.00000
G0 X144.89380 Y130.23437 Z55.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X111.02650 Y164.10168 Z55.80000 E1.58055 F2400.00000
G1 X111.09440 Y160.08983 Z55.80000 E0.13241 F2400.00000
G1 X133.14296 Y182.13839 Z55.80000 E1.02899 F2400.00000
G1 X130.71962 Y182.09735 Z55.80000 E0.07998 F2400.00000
G1 X145.13887 Y167.67810 Z55.80000 E0.67293 F2400.00000
G1 X145.07491 Y171.45706 Z55.80000 E0.12472 F2400.00000
G1 X111.47077 Y137.85292 Z55.80000 E1.56827 F2400.00000
G1 X111.41583 Y141.09907 Z55.80000 E0.10714 F2400.00000
G1 X122.65689 Y129.85801 Z55.80000 E0.52461 F2400.00000
G1 X126.14822 Y129.91710 Z55.80000 E0.11523 F2400.00000
G1 X145.45127 Y149.22015 Z55.80000 E0.90085 F2400.00000
G1 X145.52819 Y144.67550 Z55.80000 E0.14999 F2400.00000
G1 X110.76694 Y179.43675 Z55.80000 E1.62227 F2400.00000
G1 X110.84349 Y174.91443 Z55.80000 E0.14926 F2400.00000
G1 X117.80772 Y181.87867 Z55.80000 E0.32501 F2400.00000
G1 X115.89518 Y181.84628 Z55.80000 E0.06312 F2400.00000
G1 X145.39842 Y152.34304 Z55.80000 E1.37689 F2400.00000
G1 X145.32582 Y156.63245 Z55.80000 E0.14157 F2400.00000
G1 X118.48069 Y129.78733 Z55.80000 E1.25284 F2400.00000
G1 X115.24448 Y129.73266 Z55.80000 E0.10681 F2400.00000
G1 X111.54560 Y133.43154 Z55.80000 E0.17262 F2400.00000
G1 X111.59623 Y130.44062 Z55.80000 E0.09871 F2400.00000
G1 X145.20036 Y164.04476 Z55.80000 E1.56827 F2400.00000
G1 X145.26864 Y160.01057 Z55.80000 E0.13315 F2400.00000
G1 X123.30740 Y181.97181 Z55.80000 E1.02491 F2400.00000
G1 X125.47534 Y182.00853 Z55.80000 E0.07155 F2400.00000
G1 X110.96894 Y167.50213 Z55.80000 E0.67700 F2400.00000
G1 X110.89672 Y171.76922 Z55.80000 E0.14083 F2400.00000
G1 X145.65797 Y137.00797 Z55.80000 E1.62227 F2400.00000
G1 X145.57673 Y141.80785 Z55.80000 E0.15842 F2400.00000
G1 X133.81576 Y130.04688 Z55.80000 E0.54887 F2400.00000
G1 X130.06919 Y129.98347 Z55.80000 E0.12365 F2400.00000
G1 X111.28605 Y148.76661 Z55.80000 E0.87659 F2400.00000
G1 X111.34531 Y145.26523 Z55.80000 E0.11556 F2400.00000
G1 X144.94945 Y178.86937 Z55.80000 E1.56827 F2400.00000
G1 X145.00909 Y175.34563 Z55.80000 E0.11630 F2400.00000
G1 X138.13184 Y182.22288 Z55.80000 E0.32095 F2400.00000
G1 X140.81058 Y182.26825 Z55.80000 E0.08841 F2400.00000
G1 X111.21986 Y152.67753 Z55.80000 E1.38097 F2400.00000
G1 X111.15627 Y156.43415 Z55.80000 E0.12399 F2400.00000
G1 X137.48150 Y130.10892 Z55.80000 E1.22857 F2400.00000
G1 X141.48329 Y130.17665 Z55.80000 E0.13208 F2400.00000
G1 X145.70218 Y134.39554 Z55.80000 E0.19689 F2400.00000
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
G1 X132.78818 Y130.08216 Z56.00000 E-0.76000 F2400.00000
G1 X132.78818 Y130.08216 Z56.00000 E-0.04000 F2400.00000
G0 X146.23415 Y132.57106 Z56.00000 F20000.00000
G0 X130.12399 Y129.58900 Z56.00000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z56.30000 F20000.00000
G0 X130.06871 Y129.98395 F20000.00000
G0 Z56.00000 F20000.00000
G0 X130.06871 Y129.98395 Z56.00000 F20000.00000
G1 E0.80000 F2400.00000
G1 X111.17819 Y148.87447 Z56.00000 E0.88160 F2400.00000
G1 X111.24104 Y145.16096 Z56.00000 E0.12256 F2400.00000
G1 X145.05273 Y178.97265 Z56.00000 E1.57796 F2400.00000
G1 X145.11593 Y175.23880 Z56.00000 E0.12323 F2400.00000
G1 X138.13171 Y182.22302 Z56.00000 E0.32595 F2400.00000
G1 X140.81075 Y182.26842 Z56.00000 E0.08842 F2400.00000
G1 X111.11559 Y152.57326 Z56.00000 E1.38584 F2400.00000
G1 X111.04842 Y156.54200 Z56.00000 E0.13099 F2400.00000
G1 X137.48114 Y130.10928 Z56.00000 E1.23359 F2400.00000
G1 X141.48359 Y130.17696 Z56.00000 E0.13210 F2400.00000
G1 X145.80546 Y134.49883 Z56.00000 E0.20170 F2400.00000
G1 X144.89356 Y130.23461 Z56.00000 E0.14390 F2400.00000
G1 X110.91864 Y164.20954 Z56.00000 E1.58558 F2400.00000
G1 X110.99013 Y159.98556 Z56.00000 E0.13941 F2400.00000
G1 X133.14304 Y182.13847 Z56.00000 E1.03385 F2400.00000
G1 X130.71958 Y182.09739 Z56.00000 E0.07999 F2400.00000
G1 X145.24571 Y167.57126 Z56.00000 E0.67792 F2400.00000
G1 X145.17819 Y171.56034 Z56.00000 E0.13166 F2400.00000
G1 X111.36650 Y137.74865 Z56.00000 E1.57796 F2400.00000
G1 X111.30797 Y141.20694 Z56.00000 E0.11414 F2400.00000
G1 X122.65628 Y129.85862 Z56.00000 E0.52962 F2400.00000
G1 X126.14879 Y129.91767 Z56.00000 E0.11527 F2400.00000
G1 X145.55455 Y149.32343 Z56.00000 E0.90565 F2400.00000
G1 X145.63503 Y144.56867 Z56.00000 E0.15693 F2400.00000
G1 X110.65909 Y179.54461 Z56.00000 E1.63229 F2400.00000
G1 X110.73922 Y174.81017 Z56.00000 E0.15626 F2400.00000
G1 X117.80761 Y181.87855 Z56.00000 E0.32987 F2400.00000
G1 X115.89531 Y181.84614 Z56.00000 E0.06311 F2400.00000
G1 X145.50525 Y152.23620 Z56.00000 E1.38187 F2400.00000
G1 X145.42910 Y156.73574 Z56.00000 E0.14851 F2400.00000
G1 X118.48139 Y129.78803 Z56.00000 E1.25762 F2400.00000
G1 X115.24392 Y129.73322 Z56.00000 E0.10685 F2400.00000
G1 X111.43774 Y133.53940 Z56.00000 E0.17763 F2400.00000
G1 X111.49196 Y130.33635 Z56.00000 E0.10572 F2400.00000
G1 X145.30364 Y164.14804 Z56.00000 E1.57796 F2400.00000
G1 X145.37548 Y159.90373 Z56.00000 E0.14008 F2400.00000
G1 X123.30744 Y181.97177 Z56.00000 E1.02989 F2400.00000
G1 X125.47532 Y182.00851 Z56.00000 E0.07155 F2400.00000
G1 X110.86468 Y167.39786 Z56.00000 E0.68186 F2400.00000
G1 X110.78886 Y171.87707 Z56.00000 E0.14784 F2400.00000
G1 X145.76480 Y136.90113 Z56.00000 E1.63229 F2400.00000
G1 X145.68001 Y141.91113 Z56.00000 E0.16535 F2400.00000
G1 X133.81619 Y130.04731 Z56.00000 E0.55367 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 280
G0 X130.12399 Y129.58900 Z56.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X146.38400 Y129.86400 Z56.20000 E0.53666 F2400.00000
G1 X145.48900 Y182.74300 Z56.20000 E1.74526 F2400.00000
G1 X129.22900 Y182.46800 Z56.20000 E0.53666 F2400.00000
G1 X130.12399 Y129.58900 Z56.20000 E1.74526 F2400.00000
G1 X132.83305 Y129.63482 Z56.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 281
G0 X130.12399 Y129.58900 Z56.60000 F20000.00000
G0 X129.12801 Y129.57201 Z56.60000 F20000.00000
G0 X129.12801 Y129.57201 Z56.40000 F20000.00000
G0 X129.12801 Y129.57201 Z56.20000 F20000.00000
; Layers: 282
G0 X129.12801 Y129.57201 Z56.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.23300 Y182.45100 Z56.20000 E1.74526 F2400.00000
G1 X110.11300 Y182.14500 Z56.20000 E0.59805 F2400.00000
G1 X111.00800 Y129.26500 Z56.20000 E1.74529 F2400.00000
G1 X116.01400 Y129.35001 Z56.20000 E0.16522 F2400.00000
G1 X129.12801 Y129.57201 Z56.20000 E0.43282 F2400.00000
G1 X129.08215 Y132.28107 Z56.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 283
G0 X129.12801 Y129.57201 Z56.60000 F20000.00000
G0 X130.22600 Y129.59000 Z56.60000 F20000.00000
G0 X130.22600 Y129.59000 Z56.40000 F20000.00000
; Layers: 284
G0 X130.22600 Y129.59000 Z56.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.48900 Y129.86600 Z56.40000 E0.53676 F2400.00000
G1 X145.59399 Y182.74500 Z56.40000 E1.74526 F2400.00000
G1 X129.33099 Y182.47000 Z56.40000 E0.53676 F2400.00000
G1 X130.22600 Y129.59000 Z56.40000 E1.74529 F2400.00000
G1 X132.93506 Y129.63597 Z56.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 285
G0 X130.22600 Y129.59000 Z56.80000 F20000.00000
G0 X129.02600 Y129.57001 Z56.80000 F20000.00000
G0 X129.02600 Y129.57001 Z56.60000 F20000.00000
G0 X129.02600 Y129.57001 Z56.40000 F20000.00000
; Layers: 286
G0 X129.02600 Y129.57001 Z56.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.13100 Y182.45000 Z56.40000 E1.74529 F2400.00000
G1 X110.00700 Y182.14301 Z56.40000 E0.59818 F2400.00000
G1 X110.90200 Y129.26300 Z56.40000 E1.74529 F2400.00000
G1 X115.97100 Y129.34900 Z56.40000 E0.16730 F2400.00000
G1 X129.02600 Y129.57001 Z56.40000 E0.43088 F2400.00000
G1 X128.98015 Y132.27907 Z56.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 287
G0 X129.02600 Y129.57001 Z56.80000 F20000.00000
G0 X130.32800 Y129.59200 Z56.80000 F20000.00000
G0 X130.32800 Y129.59200 Z56.60000 F20000.00000
; Layers: 288
G0 X130.32800 Y129.59200 Z56.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.59300 Y129.86700 Z56.60000 E0.53682 F2400.00000
G1 X145.69901 Y182.74699 Z56.60000 E1.74529 F2400.00000
G1 X129.43300 Y182.47200 Z56.60000 E0.53685 F2400.00000
G1 X130.32800 Y129.59200 Z56.60000 E1.74529 F2400.00000
G1 X133.03706 Y129.63780 Z56.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 289
G0 X130.32800 Y129.59200 Z57.00000 F20000.00000
G0 X128.92400 Y129.56799 Z57.00000 F20000.00000
G0 X128.92400 Y129.56799 Z56.80000 F20000.00000
G0 X128.92400 Y129.56799 Z56.60000 F20000.00000
; Layers: 290
G0 X128.92400 Y129.56799 Z56.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.02901 Y182.44800 Z56.60000 E1.74529 F2400.00000
G1 X109.90100 Y182.14101 Z56.60000 E0.59831 F2400.00000
G1 X110.79600 Y129.26100 Z56.60000 E1.74529 F2400.00000
G1 X115.92800 Y129.34801 Z56.60000 E0.16938 F2400.00000
G1 X128.92400 Y129.56799 Z56.60000 E0.42893 F2400.00000
G1 X128.87815 Y132.27705 Z56.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 291
G0 X128.92400 Y129.56799 Z57.00000 F20000.00000
G0 X130.49600 Y129.59500 Z57.00000 F20000.00000
G0 X130.49600 Y129.59500 Z56.80000 F20000.00000
; Layers: 292
G0 X130.49600 Y129.59500 Z56.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.69800 Y129.86900 Z56.80000 E0.53474 F2400.00000
G1 X145.80299 Y182.74899 Z56.80000 E1.74529 F2400.00000
G1 X129.53500 Y182.47301 Z56.80000 E0.53692 F2400.00000
G1 X130.49600 Y129.59500 Z56.80000 E1.74526 F2400.00000
G1 X133.20506 Y129.64082 Z56.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 293
G0 X130.49600 Y129.59500 Z57.20000 F20000.00000
G0 X128.82100 Y129.56700 Z57.20000 F20000.00000
G0 X128.82100 Y129.56700 Z57.00000 F20000.00000
G0 X128.82100 Y129.56700 Z56.80000 F20000.00000
; Layers: 294
G0 X128.82100 Y129.56700 Z56.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.92700 Y182.44600 Z56.80000 E1.74526 F2400.00000
G1 X109.79600 Y182.13901 Z56.80000 E0.59841 F2400.00000
G1 X110.69100 Y129.25999 Z56.80000 E1.74526 F2400.00000
G1 X115.88400 Y129.34801 Z56.80000 E0.17139 F2400.00000
G1 X128.82100 Y129.56700 Z56.80000 E0.42698 F2400.00000
G1 X128.77520 Y132.27606 Z56.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 295
G0 X128.82100 Y129.56700 Z57.20000 F20000.00000
G0 X130.67400 Y129.59801 Z57.20000 F20000.00000
G0 X130.67400 Y129.59801 Z57.00000 F20000.00000
; Layers: 296
G0 X130.67400 Y129.59801 Z57.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.80299 Y129.87100 Z57.00000 E0.53233 F2400.00000
G1 X145.90800 Y182.75000 Z57.00000 E1.74526 F2400.00000
G1 X129.63600 Y182.47501 Z57.00000 E0.53705 F2400.00000
G1 X130.53101 Y129.59500 Z57.00000 E1.74529 F2400.00000
G1 X130.67400 Y129.59801 Z57.00000 E0.00472 F2400.00000
G1 X133.38306 Y129.64386 Z57.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 297
G0 X130.67400 Y129.59801 Z57.40000 F20000.00000
G0 X128.71899 Y129.56500 Z57.40000 F20000.00000
G0 X128.71899 Y129.56500 Z57.20000 F20000.00000
G0 X128.71899 Y129.56500 Z57.00000 F20000.00000
; Layers: 298
G0 X128.71899 Y129.56500 Z57.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.82400 Y182.44400 Z57.00000 E1.74526 F2400.00000
G1 X109.69000 Y182.13699 Z57.00000 E0.59851 F2400.00000
G1 X110.58500 Y129.25800 Z57.00000 E1.74526 F2400.00000
G1 X115.84100 Y129.34700 Z57.00000 E0.17347 F2400.00000
G1 X128.71899 Y129.56500 Z57.00000 E0.42503 F2400.00000
G1 X128.67314 Y132.27406 Z57.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 299
G0 X128.71899 Y129.56500 Z57.40000 F20000.00000
G0 X130.63300 Y129.59700 Z57.40000 F20000.00000
G0 X130.63300 Y129.59700 Z57.20000 F20000.00000
; Layers: 300
G0 X130.63300 Y129.59700 Z57.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.85201 Y129.60100 Z57.20000 E0.00723 F2400.00000
G1 X146.90700 Y129.87300 Z57.20000 E0.52989 F2400.00000
G1 X146.01199 Y182.75200 Z57.20000 E1.74526 F2400.00000
G1 X129.73801 Y182.47701 Z57.20000 E0.53712 F2400.00000
G1 X130.63300 Y129.59700 Z57.20000 E1.74529 F2400.00000
G1 X130.85201 Y129.60100 Z57.20000 E-0.06144 F2400.00000
G1 X133.34205 Y129.64318 Z57.20000 E-0.69856 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 301
G0 X130.63300 Y129.59700 Z57.60000 F20000.00000
G0 X128.61700 Y129.56300 Z57.60000 F20000.00000
G0 X128.61700 Y129.56300 Z57.40000 F20000.00000
G0 X128.61700 Y129.56300 Z57.20000 F20000.00000
; Layers: 302
G0 X128.61700 Y129.56300 Z57.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.72200 Y182.44299 Z57.20000 E1.74529 F2400.00000
G1 X109.58400 Y182.13600 Z57.20000 E0.59864 F2400.00000
G1 X110.47900 Y129.25600 Z57.20000 E1.74529 F2400.00000
G1 X115.79700 Y129.34599 Z57.20000 E0.17552 F2400.00000
G1 X128.61700 Y129.56300 Z57.20000 E0.42312 F2400.00000
G1 X128.57115 Y132.27206 Z57.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 303
G0 X128.61700 Y129.56300 Z57.60000 F20000.00000
G0 X130.73500 Y129.59900 Z57.60000 F20000.00000
G0 X130.73500 Y129.59900 Z57.40000 F20000.00000
; Layers: 304
G0 X130.73500 Y129.59900 Z57.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.02901 Y129.60400 Z57.40000 E0.00970 F2400.00000
G1 X147.01199 Y129.87399 Z57.40000 E0.52751 F2400.00000
G1 X146.11700 Y182.75400 Z57.40000 E1.74529 F2400.00000
G1 X129.84000 Y182.47800 Z57.40000 E0.53722 F2400.00000
G1 X130.73500 Y129.59900 Z57.40000 E1.74526 F2400.00000
G1 X131.02901 Y129.60400 Z57.40000 E-0.08248 F2400.00000
G1 X133.44406 Y129.64480 Z57.40000 E-0.67752 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 305
G0 X130.73500 Y129.59900 Z57.80000 F20000.00000
G0 X128.51500 Y129.56100 Z57.80000 F20000.00000
G0 X128.51500 Y129.56100 Z57.60000 F20000.00000
G0 X128.51500 Y129.56100 Z57.40000 F20000.00000
; Layers: 306
G0 X128.51500 Y129.56100 Z57.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.62000 Y182.44099 Z57.40000 E1.74529 F2400.00000
G1 X109.47800 Y182.13400 Z57.40000 E0.59877 F2400.00000
G1 X110.37300 Y129.25400 Z57.40000 E1.74529 F2400.00000
G1 X115.75400 Y129.34500 Z57.40000 E0.17760 F2400.00000
G1 X128.51500 Y129.56100 Z57.40000 E0.42117 F2400.00000
G1 X128.46915 Y132.27006 Z57.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 307
G0 X128.51500 Y129.56100 Z57.80000 F20000.00000
G0 X130.83701 Y129.60100 Z57.80000 F20000.00000
G0 X130.83701 Y129.60100 Z57.60000 F20000.00000
; Layers: 308
G0 X130.83701 Y129.60100 Z57.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.20700 Y129.60699 Z57.60000 E0.01221 F2400.00000
G1 X147.11600 Y129.87601 Z57.60000 E0.52507 F2400.00000
G1 X146.22200 Y182.75600 Z57.60000 E1.74529 F2400.00000
G1 X129.94200 Y182.48000 Z57.60000 E0.53732 F2400.00000
G1 X130.83701 Y129.60100 Z57.60000 E1.74526 F2400.00000
G1 X131.20700 Y129.60699 Z57.60000 E-0.10380 F2400.00000
G1 X133.54607 Y129.64655 Z57.60000 E-0.65620 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 309
G0 X130.83701 Y129.60100 Z58.00000 F20000.00000
G0 X128.41299 Y129.56000 Z58.00000 F20000.00000
G0 X128.41299 Y129.56000 Z57.80000 F20000.00000
G0 X128.41299 Y129.56000 Z57.60000 F20000.00000
; Layers: 310
G0 X128.41299 Y129.56000 Z57.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.51800 Y182.43900 Z57.60000 E1.74526 F2400.00000
G1 X109.37300 Y182.13200 Z57.60000 E0.59887 F2400.00000
G1 X110.26700 Y129.25301 Z57.60000 E1.74526 F2400.00000
G1 X115.71100 Y129.34500 Z57.60000 E0.17968 F2400.00000
G1 X128.41299 Y129.56000 Z57.60000 E0.41923 F2400.00000
G1 X128.36714 Y132.26906 Z57.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 311
G0 X128.41299 Y129.56000 Z58.00000 F20000.00000
G0 X130.93800 Y129.60201 Z58.00000 F20000.00000
G0 X130.93800 Y129.60201 Z57.80000 F20000.00000
; Layers: 312
G0 X130.93800 Y129.60201 Z57.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.38499 Y129.61000 Z57.80000 E0.01475 F2400.00000
G1 X147.22099 Y129.87801 Z57.80000 E0.52266 F2400.00000
G1 X146.32600 Y182.75700 Z57.80000 E1.74526 F2400.00000
G1 X130.04300 Y182.48199 Z57.80000 E0.53742 F2400.00000
G1 X130.93800 Y129.60201 Z57.80000 E1.74529 F2400.00000
G1 X131.38499 Y129.61000 Z57.80000 E-0.12540 F2400.00000
G1 X133.64706 Y129.64828 Z57.80000 E-0.63460 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 313
G0 X130.93800 Y129.60201 Z58.20000 F20000.00000
G0 X128.31100 Y129.55800 Z58.20000 F20000.00000
G0 X128.31100 Y129.55800 Z58.00000 F20000.00000
G0 X128.31100 Y129.55800 Z57.80000 F20000.00000
; Layers: 314
G0 X128.31100 Y129.55800 Z57.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.41600 Y182.43700 Z57.80000 E1.74526 F2400.00000
G1 X109.26700 Y182.13000 Z57.80000 E0.59900 F2400.00000
G1 X110.16200 Y129.25101 Z57.80000 E1.74526 F2400.00000
G1 X115.66700 Y129.34399 Z57.80000 E0.18169 F2400.00000
G1 X128.31100 Y129.55800 Z57.80000 E0.41731 F2400.00000
G1 X128.26515 Y132.26706 Z57.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 315
G0 X128.31100 Y129.55800 Z58.20000 F20000.00000
G0 X131.03999 Y129.60400 Z58.20000 F20000.00000
G0 X131.03999 Y129.60400 Z58.00000 F20000.00000
; Layers: 316
G0 X131.03999 Y129.60400 Z58.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.56200 Y129.61301 Z58.00000 E0.01723 F2400.00000
G1 X147.32600 Y129.88000 Z58.00000 E0.52029 F2400.00000
G1 X146.43100 Y182.75900 Z58.00000 E1.74526 F2400.00000
G1 X130.14500 Y182.48399 Z58.00000 E0.53751 F2400.00000
G1 X131.03999 Y129.60400 Z58.00000 E1.74529 F2400.00000
G1 X131.56200 Y129.61301 Z58.00000 E-0.14644 F2400.00000
G1 X133.74905 Y129.65005 Z58.00000 E-0.61356 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 317
G0 X131.03999 Y129.60400 Z58.40000 F20000.00000
G0 X128.20900 Y129.55600 Z58.40000 F20000.00000
G0 X128.20900 Y129.55600 Z58.20000 F20000.00000
G0 X128.20900 Y129.55600 Z58.00000 F20000.00000
; Layers: 318
G0 X128.20900 Y129.55600 Z58.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.31400 Y182.43600 Z58.00000 E1.74529 F2400.00000
G1 X109.16100 Y182.12900 Z58.00000 E0.59913 F2400.00000
G1 X110.05600 Y129.24899 Z58.00000 E1.74529 F2400.00000
G1 X115.62400 Y129.34300 Z58.00000 E0.18377 F2400.00000
G1 X128.20900 Y129.55600 Z58.00000 E0.41536 F2400.00000
G1 X128.16315 Y132.26506 Z58.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 319
G0 X128.20900 Y129.55600 Z58.40000 F20000.00000
G0 X131.14200 Y129.60600 Z58.40000 F20000.00000
G0 X131.14200 Y129.60600 Z58.20000 F20000.00000
; Layers: 320
G0 X131.14200 Y129.60600 Z58.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.74001 Y129.61600 Z58.20000 E0.01974 F2400.00000
G1 X147.42999 Y129.88100 Z58.20000 E0.51784 F2400.00000
G1 X146.53500 Y182.76100 Z58.20000 E1.74529 F2400.00000
G1 X130.24699 Y182.48500 Z58.20000 E0.53758 F2400.00000
G1 X131.14200 Y129.60600 Z58.20000 E1.74526 F2400.00000
G1 X131.74001 Y129.61600 Z58.20000 E-0.16776 F2400.00000
G1 X133.85106 Y129.65165 Z58.20000 E-0.59224 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 321
G0 X131.14200 Y129.60600 Z58.60000 F20000.00000
G0 X128.10699 Y129.55400 Z58.60000 F20000.00000
G0 X128.10699 Y129.55400 Z58.40000 F20000.00000
G0 X128.10699 Y129.55400 Z58.20000 F20000.00000
; Layers: 322
G0 X128.10699 Y129.55400 Z58.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.21200 Y182.43401 Z58.20000 E1.74529 F2400.00000
G1 X109.05500 Y182.12700 Z58.20000 E0.59927 F2400.00000
G1 X109.95000 Y129.24699 Z58.20000 E1.74529 F2400.00000
G1 X115.58000 Y129.34200 Z58.20000 E0.18582 F2400.00000
G1 X128.10699 Y129.55400 Z58.20000 E0.41345 F2400.00000
G1 X128.06114 Y132.26306 Z58.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 323
G0 X128.10699 Y129.55400 Z58.60000 F20000.00000
G0 X131.24400 Y129.60800 Z58.60000 F20000.00000
G0 X131.24400 Y129.60800 Z58.40000 F20000.00000
; Layers: 324
G0 X131.24400 Y129.60800 Z58.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.91800 Y129.61900 Z58.40000 E0.02224 F2400.00000
G1 X147.53500 Y129.88300 Z58.40000 E0.51543 F2400.00000
G1 X146.64000 Y182.76300 Z58.40000 E1.74529 F2400.00000
G1 X130.34900 Y182.48700 Z58.40000 E0.53768 F2400.00000
G1 X131.24400 Y129.60800 Z58.40000 E1.74526 F2400.00000
G1 X131.91800 Y129.61900 Z58.40000 E-0.18908 F2400.00000
G1 X133.95307 Y129.65340 Z58.40000 E-0.57092 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 325
G0 X131.24400 Y129.60800 Z58.80000 F20000.00000
G0 X128.00500 Y129.55299 Z58.80000 F20000.00000
G0 X128.00500 Y129.55299 Z58.60000 F20000.00000
G0 X128.00500 Y129.55299 Z58.40000 F20000.00000
; Layers: 326
G0 X128.00500 Y129.55299 Z58.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.11000 Y182.43201 Z58.40000 E1.74526 F2400.00000
G1 X108.94900 Y182.12500 Z58.40000 E0.59940 F2400.00000
G1 X109.84400 Y129.24500 Z58.40000 E1.74529 F2400.00000
G1 X115.53700 Y129.34200 Z58.40000 E0.18790 F2400.00000
G1 X128.00500 Y129.55299 Z58.40000 E0.41150 F2400.00000
G1 X127.95915 Y132.26205 Z58.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 327
G0 X128.00500 Y129.55299 Z58.80000 F20000.00000
G0 X131.34500 Y129.60899 Z58.80000 F20000.00000
G0 X131.34500 Y129.60899 Z58.60000 F20000.00000
; Layers: 328
G0 X131.34500 Y129.60899 Z58.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.09500 Y129.62199 Z58.60000 E0.02475 F2400.00000
G1 X147.64000 Y129.88499 Z58.60000 E0.51306 F2400.00000
G1 X146.74500 Y182.76500 Z58.60000 E1.74529 F2400.00000
G1 X130.45100 Y182.48900 Z58.60000 E0.53778 F2400.00000
G1 X131.34500 Y129.60899 Z58.60000 E1.74529 F2400.00000
G1 X132.09500 Y129.62199 Z58.60000 E-0.21041 F2400.00000
G1 X134.05406 Y129.65514 Z58.60000 E-0.54959 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 329
G0 X131.34500 Y129.60899 Z59.00000 F20000.00000
G0 X127.90200 Y129.55099 Z59.00000 F20000.00000
G0 X127.90200 Y129.55099 Z58.80000 F20000.00000
G0 X127.90200 Y129.55099 Z58.60000 F20000.00000
; Layers: 330
G0 X127.90200 Y129.55099 Z58.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.00700 Y182.43100 Z58.60000 E1.74529 F2400.00000
G1 X108.84400 Y182.12300 Z58.60000 E0.59947 F2400.00000
G1 X109.73800 Y129.24400 Z58.60000 E1.74526 F2400.00000
G1 X115.49300 Y129.34100 Z58.60000 E0.18994 F2400.00000
G1 X127.90200 Y129.55099 Z58.60000 E0.40956 F2400.00000
G1 X127.85615 Y132.26005 Z58.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 331
G0 X127.90200 Y129.55099 Z59.00000 F20000.00000
G0 X131.44701 Y129.61099 Z59.00000 F20000.00000
G0 X131.44701 Y129.61099 Z58.80000 F20000.00000
; Layers: 332
G0 X131.44701 Y129.61099 Z58.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.27299 Y129.62500 Z58.80000 E0.02726 F2400.00000
G1 X147.74400 Y129.88699 Z58.80000 E0.51062 F2400.00000
G1 X146.84900 Y182.76601 Z58.80000 E1.74526 F2400.00000
G1 X130.55200 Y182.49100 Z58.80000 E0.53788 F2400.00000
G1 X131.44701 Y129.61099 Z58.80000 E1.74529 F2400.00000
G1 X132.27299 Y129.62500 Z58.80000 E-0.23172 F2400.00000
G1 X134.15606 Y129.65689 Z58.80000 E-0.52828 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 333
G0 X131.44701 Y129.61099 Z59.20000 F20000.00000
G0 X127.80000 Y129.54900 Z59.20000 F20000.00000
G0 X127.80000 Y129.54900 Z59.00000 F20000.00000
G0 X127.80000 Y129.54900 Z58.80000 F20000.00000
; Layers: 334
G0 X127.80000 Y129.54900 Z58.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.90500 Y182.42900 Z58.80000 E1.74529 F2400.00000
G1 X108.73800 Y182.12100 Z58.80000 E0.59960 F2400.00000
G1 X109.63300 Y129.24200 Z58.80000 E1.74526 F2400.00000
G1 X115.45000 Y129.34000 Z58.80000 E0.19199 F2400.00000
G1 X127.80000 Y129.54900 Z58.80000 E0.40761 F2400.00000
G1 X127.75415 Y132.25806 Z58.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 335
G0 X127.80000 Y129.54900 Z59.20000 F20000.00000
G0 X131.54900 Y129.61301 Z59.20000 F20000.00000
G0 X131.54900 Y129.61301 Z59.00000 F20000.00000
; Layers: 336
G0 X131.54900 Y129.61301 Z59.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.45100 Y129.62801 Z59.00000 E0.02977 F2400.00000
G1 X147.84900 Y129.88901 Z59.00000 E0.50821 F2400.00000
G1 X146.95399 Y182.76801 Z59.00000 E1.74526 F2400.00000
G1 X130.65401 Y182.49200 Z59.00000 E0.53798 F2400.00000
G1 X131.54900 Y129.61301 Z59.00000 E1.74526 F2400.00000
G1 X132.45100 Y129.62801 Z59.00000 E-0.25305 F2400.00000
G1 X134.25806 Y129.65864 Z59.00000 E-0.50695 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 337
G0 X131.54900 Y129.61301 Z59.40000 F20000.00000
G0 X127.69800 Y129.54800 Z59.40000 F20000.00000
G0 X127.69800 Y129.54800 Z59.20000 F20000.00000
G0 X127.69800 Y129.54800 Z59.00000 F20000.00000
; Layers: 338
G0 X127.69800 Y129.54800 Z59.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.80300 Y182.42700 Z59.00000 E1.74526 F2400.00000
G1 X108.63200 Y182.12000 Z59.00000 E0.59973 F2400.00000
G1 X109.52700 Y129.24001 Z59.00000 E1.74529 F2400.00000
G1 X115.40700 Y129.34000 Z59.00000 E0.19407 F2400.00000
G1 X127.69800 Y129.54800 Z59.00000 E0.40566 F2400.00000
G1 X127.65215 Y132.25706 Z59.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 339
G0 X127.69800 Y129.54800 Z59.40000 F20000.00000
G0 X131.65100 Y129.61400 Z59.40000 F20000.00000
G0 X131.65100 Y129.61400 Z59.20000 F20000.00000
; Layers: 340
G0 X131.65100 Y129.61400 Z59.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.62801 Y129.63100 Z59.20000 E0.03225 F2400.00000
G1 X147.95300 Y129.89000 Z59.20000 E0.50580 F2400.00000
G1 X147.05901 Y182.77000 Z59.20000 E1.74529 F2400.00000
G1 X130.75600 Y182.49400 Z59.20000 E0.53808 F2400.00000
G1 X131.65100 Y129.61400 Z59.20000 E1.74529 F2400.00000
G1 X132.62801 Y129.63100 Z59.20000 E-0.27409 F2400.00000
G1 X134.36005 Y129.66027 Z59.20000 E-0.48591 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 341
G0 X131.65100 Y129.61400 Z59.60000 F20000.00000
G0 X127.59600 Y129.54601 Z59.60000 F20000.00000
G0 X127.59600 Y129.54601 Z59.40000 F20000.00000
G0 X127.59600 Y129.54601 Z59.20000 F20000.00000
; Layers: 342
G0 X127.59600 Y129.54601 Z59.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.70100 Y182.42500 Z59.20000 E1.74526 F2400.00000
G1 X108.52600 Y182.11800 Z59.20000 E0.59986 F2400.00000
G1 X109.42100 Y129.23801 Z59.20000 E1.74529 F2400.00000
G1 X115.36300 Y129.33900 Z59.20000 E0.19611 F2400.00000
G1 X127.59600 Y129.54601 Z59.20000 E0.40375 F2400.00000
G1 X127.55015 Y132.25506 Z59.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 343
G0 X127.59600 Y129.54601 Z59.60000 F20000.00000
G0 X131.75301 Y129.61600 Z59.60000 F20000.00000
G0 X131.75301 Y129.61600 Z59.40000 F20000.00000
; Layers: 344
G0 X131.75301 Y129.61600 Z59.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.80600 Y129.63400 Z59.40000 E0.03475 F2400.00000
G1 X148.05800 Y129.89200 Z59.40000 E0.50339 F2400.00000
G1 X147.16299 Y182.77200 Z59.40000 E1.74529 F2400.00000
G1 X130.85800 Y182.49600 Z59.40000 E0.53814 F2400.00000
G1 X131.75301 Y129.61600 Z59.40000 E1.74529 F2400.00000
G1 X132.80600 Y129.63400 Z59.40000 E-0.29541 F2400.00000
G1 X134.46206 Y129.66202 Z59.40000 E-0.46459 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 345
G0 X131.75301 Y129.61600 Z59.80000 F20000.00000
G0 X127.49400 Y129.54401 Z59.80000 F20000.00000
G0 X127.49400 Y129.54401 Z59.60000 F20000.00000
G0 X127.49400 Y129.54401 Z59.40000 F20000.00000
; Layers: 346
G0 X127.49400 Y129.54401 Z59.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.59900 Y182.42400 Z59.40000 E1.74529 F2400.00000
G1 X108.42000 Y182.11600 Z59.40000 E0.59999 F2400.00000
G1 X109.31500 Y129.23599 Z59.40000 E1.74529 F2400.00000
G1 X115.32000 Y129.33800 Z59.40000 E0.19819 F2400.00000
G1 X127.49400 Y129.54401 Z59.40000 E0.40180 F2400.00000
G1 X127.44815 Y132.25307 Z59.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 347
G0 X127.49400 Y129.54401 Z59.80000 F20000.00000
G0 X131.85400 Y129.61800 Z59.80000 F20000.00000
G0 X131.85400 Y129.61800 Z59.60000 F20000.00000
; Layers: 348
G0 X131.85400 Y129.61800 Z59.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.98399 Y129.63699 Z59.60000 E0.03729 F2400.00000
G1 X148.16299 Y129.89400 Z59.60000 E0.50098 F2400.00000
G1 X147.26801 Y182.77299 Z59.60000 E1.74526 F2400.00000
G1 X130.95900 Y182.49699 Z59.60000 E0.53827 F2400.00000
G1 X131.85400 Y129.61800 Z59.60000 E1.74526 F2400.00000
G1 X132.98399 Y129.63699 Z59.60000 E-0.31701 F2400.00000
G1 X134.56307 Y129.66373 Z59.60000 E-0.44299 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 349
G0 X131.85400 Y129.61800 Z60.00000 F20000.00000
G0 X127.39200 Y129.54201 Z60.00000 F20000.00000
G0 X127.39200 Y129.54201 Z59.80000 F20000.00000
G0 X127.39200 Y129.54201 Z59.60000 F20000.00000
; Layers: 350
G0 X127.39200 Y129.54201 Z59.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.49700 Y182.42200 Z59.60000 E1.74529 F2400.00000
G1 X108.31500 Y182.11400 Z59.60000 E0.60009 F2400.00000
G1 X109.21000 Y129.23500 Z59.60000 E1.74526 F2400.00000
G1 X115.27600 Y129.33701 Z59.60000 E0.20021 F2400.00000
G1 X127.39200 Y129.54201 Z59.60000 E0.39989 F2400.00000
G1 X127.34615 Y132.25107 Z59.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 351
G0 X127.39200 Y129.54201 Z60.00000 F20000.00000
G0 X131.95599 Y129.62000 Z60.00000 F20000.00000
G0 X131.95599 Y129.62000 Z59.80000 F20000.00000
; Layers: 352
G0 X131.95599 Y129.62000 Z59.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.16100 Y129.64000 Z59.80000 E0.03977 F2400.00000
G1 X148.26700 Y129.89600 Z59.80000 E0.49857 F2400.00000
G1 X147.37199 Y182.77499 Z59.80000 E1.74526 F2400.00000
G1 X131.06100 Y182.49899 Z59.80000 E0.53834 F2400.00000
G1 X131.95599 Y129.62000 Z59.80000 E1.74526 F2400.00000
G1 X133.16100 Y129.64000 Z59.80000 E-0.33805 F2400.00000
G1 X134.66506 Y129.66549 Z59.80000 E-0.42195 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 353
G0 X131.95599 Y129.62000 Z60.20000 F20000.00000
G0 X127.29000 Y129.54100 Z60.20000 F20000.00000
G0 X127.29000 Y129.54100 Z60.00000 F20000.00000
G0 X127.29000 Y129.54100 Z59.80000 F20000.00000
; Layers: 354
G0 X127.29000 Y129.54100 Z59.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.39500 Y182.42000 Z59.80000 E1.74526 F2400.00000
G1 X108.20900 Y182.11200 Z59.80000 E0.60022 F2400.00000
G1 X109.10400 Y129.23300 Z59.80000 E1.74526 F2400.00000
G1 X115.23300 Y129.33701 Z59.80000 E0.20229 F2400.00000
G1 X127.29000 Y129.54100 Z59.80000 E0.39794 F2400.00000
G1 X127.24415 Y132.25006 Z59.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 355
G0 X127.29000 Y129.54100 Z60.20000 F20000.00000
G0 X132.05800 Y129.62100 Z60.20000 F20000.00000
G0 X132.05800 Y129.62100 Z60.00000 F20000.00000
; Layers: 356
G0 X132.05800 Y129.62100 Z60.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.33900 Y129.64301 Z60.00000 E0.04228 F2400.00000
G1 X148.37199 Y129.89700 Z60.00000 E0.49616 F2400.00000
G1 X147.47701 Y182.77699 Z60.00000 E1.74529 F2400.00000
G1 X131.16299 Y182.50101 Z60.00000 E0.53844 F2400.00000
G1 X132.05800 Y129.62100 Z60.00000 E1.74529 F2400.00000
G1 X133.33900 Y129.64301 Z60.00000 E-0.35938 F2400.00000
G1 X134.76705 Y129.66713 Z60.00000 E-0.40062 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 357
G0 X132.05800 Y129.62100 Z60.40000 F20000.00000
G0 X127.18800 Y129.53900 Z60.40000 F20000.00000
G0 X127.18800 Y129.53900 Z60.20000 F20000.00000
G0 X127.18800 Y129.53900 Z60.00000 F20000.00000
; Layers: 358
G0 X127.18800 Y129.53900 Z60.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.29300 Y182.41800 Z60.00000 E1.74526 F2400.00000
G1 X108.10300 Y182.11099 Z60.00000 E0.60036 F2400.00000
G1 X108.99800 Y129.23100 Z60.00000 E1.74529 F2400.00000
G1 X115.19000 Y129.33600 Z60.00000 E0.20437 F2400.00000
G1 X127.18800 Y129.53900 Z60.00000 E0.39599 F2400.00000
G1 X127.14215 Y132.24806 Z60.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 359
G0 X127.18800 Y129.53900 Z60.40000 F20000.00000
G0 X132.16000 Y129.62300 Z60.40000 F20000.00000
G0 X132.16000 Y129.62300 Z60.20000 F20000.00000
; Layers: 360
G0 X132.16000 Y129.62300 Z60.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.51700 Y129.64600 Z60.20000 E0.04479 F2400.00000
G1 X148.47600 Y129.89900 Z60.20000 E0.49372 F2400.00000
G1 X147.58200 Y182.77901 Z60.20000 E1.74529 F2400.00000
G1 X131.26500 Y182.50301 Z60.20000 E0.53854 F2400.00000
G1 X132.16000 Y129.62300 Z60.20000 E1.74529 F2400.00000
G1 X133.51700 Y129.64600 Z60.20000 E-0.38069 F2400.00000
G1 X134.86906 Y129.66886 Z60.20000 E-0.37931 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 361
G0 X132.16000 Y129.62300 Z60.60000 F20000.00000
G0 X127.08500 Y129.53700 Z60.60000 F20000.00000
G0 X127.08500 Y129.53700 Z60.40000 F20000.00000
G0 X127.08500 Y129.53700 Z60.20000 F20000.00000
; Layers: 362
G0 X127.08500 Y129.53700 Z60.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.19000 Y182.41701 Z60.20000 E1.74529 F2400.00000
G1 X107.99700 Y182.10899 Z60.20000 E0.60046 F2400.00000
G1 X108.89200 Y129.22900 Z60.20000 E1.74529 F2400.00000
G1 X115.14600 Y129.33501 Z60.20000 E0.20641 F2400.00000
G1 X127.08500 Y129.53700 Z60.20000 E0.39404 F2400.00000
G1 X127.03915 Y132.24606 Z60.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 363
G0 X127.08500 Y129.53700 Z60.60000 F20000.00000
G0 X132.26100 Y129.62500 Z60.60000 F20000.00000
G0 X132.26100 Y129.62500 Z60.40000 F20000.00000
; Layers: 364
G0 X132.26100 Y129.62500 Z60.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.69400 Y129.64900 Z60.40000 E0.04730 F2400.00000
G1 X148.58099 Y129.90100 Z60.40000 E0.49134 F2400.00000
G1 X147.68600 Y182.78101 Z60.40000 E1.74529 F2400.00000
G1 X131.36700 Y182.50400 Z60.40000 E0.53860 F2400.00000
G1 X132.26100 Y129.62500 Z60.40000 E1.74526 F2400.00000
G1 X133.69400 Y129.64900 Z60.40000 E-0.40201 F2400.00000
G1 X134.97007 Y129.67060 Z60.40000 E-0.35799 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 365
G0 X132.26100 Y129.62500 Z60.80000 F20000.00000
G0 X126.98300 Y129.53500 Z60.80000 F20000.00000
G0 X126.98300 Y129.53500 Z60.60000 F20000.00000
G0 X126.98300 Y129.53500 Z60.40000 F20000.00000
; Layers: 366
G0 X126.98300 Y129.53500 Z60.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.08800 Y182.41499 Z60.40000 E1.74529 F2400.00000
G1 X107.89200 Y182.10699 Z60.40000 E0.60055 F2400.00000
G1 X108.78600 Y129.22701 Z60.40000 E1.74529 F2400.00000
G1 X115.10300 Y129.33400 Z60.40000 E0.20849 F2400.00000
G1 X126.98300 Y129.53500 Z60.40000 E0.39210 F2400.00000
G1 X126.93715 Y132.24406 Z60.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 367
G0 X126.98300 Y129.53500 Z60.80000 F20000.00000
G0 X132.36301 Y129.62601 Z60.80000 F20000.00000
G0 X132.36301 Y129.62601 Z60.60000 F20000.00000
; Layers: 368
G0 X132.36301 Y129.62601 Z60.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.87199 Y129.65199 Z60.60000 E0.04980 F2400.00000
G1 X148.68600 Y129.90300 Z60.60000 E0.48893 F2400.00000
G1 X147.79100 Y182.78200 Z60.60000 E1.74526 F2400.00000
G1 X131.46800 Y182.50600 Z60.60000 E0.53874 F2400.00000
G1 X132.36301 Y129.62601 Z60.60000 E1.74529 F2400.00000
G1 X133.87199 Y129.65199 Z60.60000 E-0.42333 F2400.00000
G1 X135.07206 Y129.67233 Z60.60000 E-0.33667 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 369
G0 X132.36301 Y129.62601 Z61.00000 F20000.00000
G0 X126.88100 Y129.53400 Z61.00000 F20000.00000
G0 X126.88100 Y129.53400 Z60.80000 F20000.00000
G0 X126.88100 Y129.53400 Z60.60000 F20000.00000
; Layers: 370
G0 X126.88100 Y129.53400 Z60.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.98600 Y182.41299 Z60.60000 E1.74526 F2400.00000
G1 X107.78600 Y182.10500 Z60.60000 E0.60069 F2400.00000
G1 X108.68100 Y129.22600 Z60.60000 E1.74526 F2400.00000
G1 X115.05900 Y129.33400 Z60.60000 E0.21050 F2400.00000
G1 X126.88100 Y129.53400 Z60.60000 E0.39018 F2400.00000
G1 X126.83514 Y132.24306 Z60.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 371
G0 X126.88100 Y129.53400 Z61.00000 F20000.00000
G0 X132.46500 Y129.62801 Z61.00000 F20000.00000
G0 X132.46500 Y129.62801 Z60.80000 F20000.00000
; Layers: 372
G0 X132.46500 Y129.62801 Z60.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.05000 Y129.65500 Z60.80000 E0.05231 F2400.00000
G1 X148.78999 Y129.90401 Z60.80000 E0.48649 F2400.00000
G1 X147.89500 Y182.78400 Z60.80000 E1.74529 F2400.00000
G1 X131.57001 Y182.50800 Z60.80000 E0.53880 F2400.00000
G1 X132.46500 Y129.62801 Z60.80000 E1.74529 F2400.00000
G1 X134.05000 Y129.65500 Z60.80000 E-0.44466 F2400.00000
G1 X135.17405 Y129.67399 Z60.80000 E-0.31534 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 373
G0 X132.46500 Y129.62801 Z61.20000 F20000.00000
G0 X126.77900 Y129.53200 Z61.20000 F20000.00000
G0 X126.77900 Y129.53200 Z61.00000 F20000.00000
G0 X126.77900 Y129.53200 Z60.80000 F20000.00000
; Layers: 374
G0 X126.77900 Y129.53200 Z60.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.88400 Y182.41200 Z60.80000 E1.74529 F2400.00000
G1 X107.68000 Y182.10300 Z60.80000 E0.60082 F2400.00000
G1 X108.57500 Y129.22400 Z60.80000 E1.74526 F2400.00000
G1 X115.01600 Y129.33299 Z60.80000 E0.21258 F2400.00000
G1 X126.77900 Y129.53200 Z60.80000 E0.38823 F2400.00000
G1 X126.73315 Y132.24106 Z60.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 375
G0 X126.77900 Y129.53200 Z61.20000 F20000.00000
G0 X132.56700 Y129.63000 Z61.20000 F20000.00000
G0 X132.56700 Y129.63000 Z61.00000 F20000.00000
; Layers: 376
G0 X132.56700 Y129.63000 Z61.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.22701 Y129.65800 Z61.00000 E0.05479 F2400.00000
G1 X148.89500 Y129.90601 Z61.00000 E0.48411 F2400.00000
G1 X148.00000 Y182.78600 Z61.00000 E1.74529 F2400.00000
G1 X131.67200 Y182.50900 Z61.00000 E0.53890 F2400.00000
G1 X132.56700 Y129.63000 Z61.00000 E1.74526 F2400.00000
G1 X134.22701 Y129.65800 Z61.00000 E-0.46570 F2400.00000
G1 X135.27606 Y129.67574 Z61.00000 E-0.29430 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 377
G0 X132.56700 Y129.63000 Z61.40000 F20000.00000
G0 X126.67700 Y129.53000 Z61.40000 F20000.00000
G0 X126.67700 Y129.53000 Z61.20000 F20000.00000
G0 X126.67700 Y129.53000 Z61.00000 F20000.00000
; Layers: 378
G0 X126.67700 Y129.53000 Z61.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.78200 Y182.41000 Z61.00000 E1.74529 F2400.00000
G1 X107.57400 Y182.10201 Z61.00000 E0.60095 F2400.00000
G1 X108.46900 Y129.22200 Z61.00000 E1.74529 F2400.00000
G1 X114.97300 Y129.33200 Z61.00000 E0.21466 F2400.00000
G1 X126.67700 Y129.53000 Z61.00000 E0.38629 F2400.00000
G1 X126.63115 Y132.23906 Z61.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 379
G0 X126.67700 Y129.53000 Z61.40000 F20000.00000
G0 X132.66901 Y129.63200 Z61.40000 F20000.00000
G0 X132.66901 Y129.63200 Z61.20000 F20000.00000
; Layers: 380
G0 X132.66901 Y129.63200 Z61.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.40500 Y129.66100 Z61.20000 E0.05730 F2400.00000
G1 X149.00000 Y129.90800 Z61.20000 E0.48170 F2400.00000
G1 X148.10500 Y182.78799 Z61.20000 E1.74529 F2400.00000
G1 X131.77400 Y182.51100 Z61.20000 E0.53900 F2400.00000
G1 X132.66901 Y129.63200 Z61.20000 E1.74526 F2400.00000
G1 X134.40500 Y129.66100 Z61.20000 E-0.48701 F2400.00000
G1 X135.37807 Y129.67746 Z61.20000 E-0.27299 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 381
G0 X132.66901 Y129.63200 Z61.60000 F20000.00000
G0 X126.57500 Y129.52901 Z61.60000 F20000.00000
G0 X126.57500 Y129.52901 Z61.40000 F20000.00000
G0 X126.57500 Y129.52901 Z61.20000 F20000.00000
; Layers: 382
G0 X126.57500 Y129.52901 Z61.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.68000 Y182.40800 Z61.20000 E1.74526 F2400.00000
G1 X107.46800 Y182.10001 Z61.20000 E0.60108 F2400.00000
G1 X108.36300 Y129.22000 Z61.20000 E1.74529 F2400.00000
G1 X114.92900 Y129.33099 Z61.20000 E0.21671 F2400.00000
G1 X126.57500 Y129.52901 Z61.20000 E0.38437 F2400.00000
G1 X126.52915 Y132.23807 Z61.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 383
G0 X126.57500 Y129.52901 Z61.60000 F20000.00000
G0 X132.77000 Y129.63300 Z61.60000 F20000.00000
G0 X132.77000 Y129.63300 Z61.40000 F20000.00000
; Layers: 384
G0 X132.77000 Y129.63300 Z61.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.58299 Y129.66400 Z61.40000 E0.05984 F2400.00000
G1 X149.10400 Y129.91000 Z61.40000 E0.47926 F2400.00000
G1 X148.20900 Y182.78900 Z61.40000 E1.74526 F2400.00000
G1 X131.87500 Y182.51300 Z61.40000 E0.53910 F2400.00000
G1 X132.77000 Y129.63300 Z61.40000 E1.74529 F2400.00000
G1 X134.58299 Y129.66400 Z61.40000 E-0.50862 F2400.00000
G1 X135.47906 Y129.67918 Z61.40000 E-0.25138 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 385
G0 X132.77000 Y129.63300 Z61.80000 F20000.00000
G0 X126.47300 Y129.52699 Z61.80000 F20000.00000
G0 X126.47300 Y129.52699 Z61.60000 F20000.00000
G0 X126.47300 Y129.52699 Z61.40000 F20000.00000
; Layers: 386
G0 X126.47300 Y129.52699 Z61.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.57800 Y182.40601 Z61.40000 E1.74526 F2400.00000
G1 X107.36300 Y182.09801 Z61.40000 E0.60118 F2400.00000
G1 X108.25700 Y129.21899 Z61.40000 E1.74526 F2400.00000
G1 X114.88600 Y129.33099 Z61.40000 E0.21879 F2400.00000
G1 X126.47300 Y129.52699 Z61.40000 E0.38243 F2400.00000
G1 X126.42715 Y132.23605 Z61.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 387
G0 X126.47300 Y129.52699 Z61.80000 F20000.00000
G0 X132.87199 Y129.63499 Z61.80000 F20000.00000
G0 X132.87199 Y129.63499 Z61.60000 F20000.00000
; Layers: 388
G0 X132.87199 Y129.63499 Z61.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.75999 Y129.66701 Z61.60000 E0.06231 F2400.00000
G1 X149.20900 Y129.91200 Z61.60000 E0.47689 F2400.00000
G1 X148.31400 Y182.79100 Z61.60000 E1.74526 F2400.00000
G1 X131.97701 Y182.51500 Z61.60000 E0.53920 F2400.00000
G1 X132.87199 Y129.63499 Z61.60000 E1.74529 F2400.00000
G1 X134.75999 Y129.66701 Z61.60000 E-0.52966 F2400.00000
G1 X135.58105 Y129.68093 Z61.60000 E-0.23034 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 389
G0 X132.87199 Y129.63499 Z62.00000 F20000.00000
G0 X126.37100 Y129.52499 Z62.00000 F20000.00000
G0 X126.37100 Y129.52499 Z61.80000 F20000.00000
G0 X126.37100 Y129.52499 Z61.60000 F20000.00000
; Layers: 390
G0 X126.37100 Y129.52499 Z61.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.47600 Y182.40500 Z61.60000 E1.74529 F2400.00000
G1 X107.25700 Y182.09599 Z61.60000 E0.60131 F2400.00000
G1 X108.15200 Y129.21700 Z61.60000 E1.74526 F2400.00000
G1 X114.84200 Y129.33000 Z61.60000 E0.22080 F2400.00000
G1 X126.37100 Y129.52499 Z61.60000 E0.38051 F2400.00000
G1 X126.32515 Y132.23405 Z61.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 391
G0 X126.37100 Y129.52499 Z62.00000 F20000.00000
G0 X132.97400 Y129.63699 Z62.00000 F20000.00000
G0 X132.97400 Y129.63699 Z61.80000 F20000.00000
; Layers: 392
G0 X132.97400 Y129.63699 Z61.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.93800 Y129.67000 Z61.80000 E0.06482 F2400.00000
G1 X149.31300 Y129.91299 Z61.80000 E0.47444 F2400.00000
G1 X148.41901 Y182.79300 Z61.80000 E1.74529 F2400.00000
G1 X132.07899 Y182.51601 Z61.80000 E0.53930 F2400.00000
G1 X132.97400 Y129.63699 Z61.80000 E1.74526 F2400.00000
G1 X134.93800 Y129.67000 Z61.80000 E-0.55098 F2400.00000
G1 X135.68306 Y129.68259 Z61.80000 E-0.20902 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 393
G0 X132.97400 Y129.63699 Z62.20000 F20000.00000
G0 X126.26800 Y129.52299 Z62.20000 F20000.00000
G0 X126.26800 Y129.52299 Z62.00000 F20000.00000
G0 X126.26800 Y129.52299 Z61.80000 F20000.00000
; Layers: 394
G0 X126.26800 Y129.52299 Z61.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.37300 Y182.40300 Z61.80000 E1.74529 F2400.00000
G1 X107.15100 Y182.09500 Z61.80000 E0.60141 F2400.00000
G1 X108.04600 Y129.21500 Z61.80000 E1.74529 F2400.00000
G1 X114.79900 Y129.32899 Z61.80000 E0.22288 F2400.00000
G1 X126.26800 Y129.52299 Z61.80000 E0.37853 F2400.00000
G1 X126.22215 Y132.23205 Z61.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 395
G0 X126.26800 Y129.52299 Z62.20000 F20000.00000
G0 X133.07600 Y129.63901 Z62.20000 F20000.00000
G0 X133.07600 Y129.63901 Z62.00000 F20000.00000
; Layers: 396
G0 X133.07600 Y129.63901 Z62.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.11600 Y129.67300 Z62.00000 E0.06733 F2400.00000
G1 X149.41800 Y129.91499 Z62.00000 E0.47203 F2400.00000
G1 X148.52299 Y182.79500 Z62.00000 E1.74529 F2400.00000
G1 X132.18100 Y182.51801 Z62.00000 E0.53936 F2400.00000
G1 X133.07600 Y129.63901 Z62.00000 E1.74526 F2400.00000
G1 X135.11600 Y129.67300 Z62.00000 E-0.57230 F2400.00000
G1 X135.78507 Y129.68432 Z62.00000 E-0.18770 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 397
G0 X133.07600 Y129.63901 Z62.40000 F20000.00000
G0 X126.16600 Y129.52200 Z62.40000 F20000.00000
G0 X126.16600 Y129.52200 Z62.20000 F20000.00000
G0 X126.16600 Y129.52200 Z62.00000 F20000.00000
; Layers: 398
G0 X126.16600 Y129.52200 Z62.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.27100 Y182.40100 Z62.00000 E1.74526 F2400.00000
G1 X107.04500 Y182.09300 Z62.00000 E0.60154 F2400.00000
G1 X107.94000 Y129.21300 Z62.00000 E1.74529 F2400.00000
G1 X114.75500 Y129.32800 Z62.00000 E0.22493 F2400.00000
G1 X126.16600 Y129.52200 Z62.00000 E0.37662 F2400.00000
G1 X126.12015 Y132.23106 Z62.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 399
G0 X126.16600 Y129.52200 Z62.40000 F20000.00000
G0 X133.17700 Y129.64000 Z62.40000 F20000.00000
G0 X133.17700 Y129.64000 Z62.20000 F20000.00000
; Layers: 400
G0 X133.17700 Y129.64000 Z62.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.29300 Y129.67599 Z62.20000 E0.06984 F2400.00000
G1 X149.52299 Y129.91701 Z62.20000 E0.46966 F2400.00000
G1 X148.62801 Y182.79601 Z62.20000 E1.74526 F2400.00000
G1 X132.28300 Y182.52000 Z62.20000 E0.53946 F2400.00000
G1 X133.17700 Y129.64000 Z62.20000 E1.74529 F2400.00000
G1 X135.29300 Y129.67599 Z62.20000 E-0.59362 F2400.00000
G1 X135.88606 Y129.68604 Z62.20000 E-0.16638 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 401
G0 X133.17700 Y129.64000 Z62.60000 F20000.00000
G0 X126.06400 Y129.52000 Z62.60000 F20000.00000
G0 X126.06400 Y129.52000 Z62.40000 F20000.00000
G0 X126.06400 Y129.52000 Z62.20000 F20000.00000
; Layers: 402
G0 X126.06400 Y129.52000 Z62.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.16900 Y182.39900 Z62.20000 E1.74526 F2400.00000
G1 X106.93900 Y182.09100 Z62.20000 E0.60168 F2400.00000
G1 X107.83400 Y129.21100 Z62.20000 E1.74529 F2400.00000
G1 X114.71200 Y129.32800 Z62.20000 E0.22701 F2400.00000
G1 X126.06400 Y129.52000 Z62.20000 E0.37467 F2400.00000
G1 X126.01815 Y132.22906 Z62.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 403
G0 X126.06400 Y129.52000 Z62.60000 F20000.00000
G0 X133.27901 Y129.64200 Z62.60000 F20000.00000
G0 X133.27901 Y129.64200 Z62.40000 F20000.00000
; Layers: 404
G0 X133.27901 Y129.64200 Z62.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.47099 Y129.67900 Z62.40000 E0.07235 F2400.00000
G1 X149.62700 Y129.91901 Z62.40000 E0.46722 F2400.00000
G1 X148.73199 Y182.79800 Z62.40000 E1.74526 F2400.00000
G1 X132.38400 Y182.52200 Z62.40000 E0.53956 F2400.00000
G1 X133.27901 Y129.64200 Z62.40000 E1.74529 F2400.00000
G1 X135.47099 Y129.67900 Z62.40000 E-0.61494 F2400.00000
G1 X135.98807 Y129.68777 Z62.40000 E-0.14506 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 405
G0 X133.27901 Y129.64200 Z62.80000 F20000.00000
G0 X125.96200 Y129.51801 Z62.80000 F20000.00000
G0 X125.96200 Y129.51801 Z62.60000 F20000.00000
G0 X125.96200 Y129.51801 Z62.40000 F20000.00000
; Layers: 406
G0 X125.96200 Y129.51801 Z62.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.06700 Y182.39799 Z62.40000 E1.74529 F2400.00000
G1 X106.83400 Y182.08900 Z62.40000 E0.60178 F2400.00000
G1 X107.72900 Y129.21001 Z62.40000 E1.74526 F2400.00000
G1 X114.66900 Y129.32700 Z62.40000 E0.22905 F2400.00000
G1 X125.96200 Y129.51801 Z62.40000 E0.37272 F2400.00000
G1 X125.91615 Y132.22706 Z62.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 407
G0 X125.96200 Y129.51801 Z62.80000 F20000.00000
G0 X133.38100 Y129.64400 Z62.80000 F20000.00000
G0 X133.38100 Y129.64400 Z62.60000 F20000.00000
; Layers: 408
G0 X133.38100 Y129.64400 Z62.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.64900 Y129.68201 Z62.60000 E0.07485 F2400.00000
G1 X149.73199 Y129.92000 Z62.60000 E0.46481 F2400.00000
G1 X148.83701 Y182.80000 Z62.60000 E1.74529 F2400.00000
G1 X132.48599 Y182.52299 Z62.60000 E0.53966 F2400.00000
G1 X133.38100 Y129.64400 Z62.60000 E1.74526 F2400.00000
G1 X135.64900 Y129.68201 Z62.60000 E-0.63626 F2400.00000
G1 X136.09006 Y129.68946 Z62.60000 E-0.12374 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 409
G0 X133.38100 Y129.64400 Z63.00000 F20000.00000
G0 X125.86000 Y129.51601 Z63.00000 F20000.00000
G0 X125.86000 Y129.51601 Z62.80000 F20000.00000
G0 X125.86000 Y129.51601 Z62.60000 F20000.00000
; Layers: 410
G0 X125.86000 Y129.51601 Z62.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.96500 Y182.39600 Z62.60000 E1.74529 F2400.00000
G1 X106.72800 Y182.08701 Z62.60000 E0.60191 F2400.00000
G1 X107.62300 Y129.20799 Z62.60000 E1.74526 F2400.00000
G1 X114.62500 Y129.32600 Z62.60000 E0.23110 F2400.00000
G1 X125.86000 Y129.51601 Z62.60000 E0.37081 F2400.00000
G1 X125.81415 Y132.22507 Z62.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 411
G0 X125.86000 Y129.51601 Z63.00000 F20000.00000
G0 X133.48300 Y129.64500 Z63.00000 F20000.00000
G0 X133.48300 Y129.64500 Z62.80000 F20000.00000
; Layers: 412
G0 X133.48300 Y129.64500 Z62.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.82600 Y129.68500 Z62.80000 E0.07733 F2400.00000
G1 X149.83600 Y129.92200 Z62.80000 E0.46240 F2400.00000
G1 X148.94200 Y182.80200 Z62.80000 E1.74529 F2400.00000
G1 X132.58800 Y182.52499 Z62.80000 E0.53976 F2400.00000
G1 X133.48300 Y129.64500 Z62.80000 E1.74529 F2400.00000
G1 X135.82600 Y129.68500 Z62.80000 E-0.65731 F2400.00000
G1 X136.19206 Y129.69119 Z62.80000 E-0.10269 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 413
G0 X133.48300 Y129.64500 Z63.20000 F20000.00000
G0 X125.75800 Y129.51500 Z63.20000 F20000.00000
G0 X125.75800 Y129.51500 Z63.00000 F20000.00000
G0 X125.75800 Y129.51500 Z62.80000 F20000.00000
; Layers: 414
G0 X125.75800 Y129.51500 Z62.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.86300 Y182.39400 Z62.80000 E1.74526 F2400.00000
G1 X106.62200 Y182.08600 Z62.80000 E0.60204 F2400.00000
G1 X107.51700 Y129.20599 Z62.80000 E1.74529 F2400.00000
G1 X114.58200 Y129.32600 Z62.80000 E0.23318 F2400.00000
G1 X125.75800 Y129.51500 Z62.80000 E0.36886 F2400.00000
G1 X125.71215 Y132.22406 Z62.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 415
G0 X125.75800 Y129.51500 Z63.20000 F20000.00000
G0 X133.58501 Y129.64700 Z63.20000 F20000.00000
G0 X133.58501 Y129.64700 Z63.00000 F20000.00000
; Layers: 416
G0 X133.58501 Y129.64700 Z63.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.00400 Y129.68800 Z63.00000 E0.07984 F2400.00000
G1 X149.94099 Y129.92400 Z63.00000 E0.45999 F2400.00000
G1 X149.04601 Y182.80400 Z63.00000 E1.74529 F2400.00000
G1 X132.69000 Y182.52699 Z63.00000 E0.53983 F2400.00000
G1 X133.58501 Y129.64700 Z63.00000 E1.74529 F2400.00000
G1 X136.00400 Y129.68800 Z63.00000 E-0.67862 F2400.00000
G1 X136.29407 Y129.69292 Z63.00000 E-0.08138 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 417
G0 X133.58501 Y129.64700 Z63.40000 F20000.00000
G0 X125.65600 Y129.51300 Z63.40000 F20000.00000
G0 X125.65600 Y129.51300 Z63.20000 F20000.00000
G0 X125.65600 Y129.51300 Z63.00000 F20000.00000
; Layers: 418
G0 X125.65600 Y129.51300 Z63.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.76100 Y182.39301 Z63.00000 E1.74529 F2400.00000
G1 X106.51600 Y182.08400 Z63.00000 E0.60217 F2400.00000
G1 X107.41100 Y129.20399 Z63.00000 E1.74529 F2400.00000
G1 X114.53800 Y129.32500 Z63.00000 E0.23522 F2400.00000
G1 X125.65600 Y129.51300 Z63.00000 E0.36695 F2400.00000
G1 X125.61015 Y132.22206 Z63.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 419
G0 X125.65600 Y129.51300 Z63.40000 F20000.00000
G0 X133.68600 Y129.64900 Z63.40000 F20000.00000
G0 X133.68600 Y129.64900 Z63.20000 F20000.00000
; Layers: 420
G0 X133.68600 Y129.64900 Z63.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.18201 Y129.69099 Z63.20000 E0.08238 F2400.00000
G1 X150.04601 Y129.92599 Z63.20000 E0.45758 F2400.00000
G1 X149.15100 Y182.80499 Z63.20000 E1.74526 F2400.00000
G1 X132.79100 Y182.52800 Z63.20000 E0.53996 F2400.00000
G1 X133.68600 Y129.64900 Z63.20000 E1.74526 F2400.00000
G1 X136.18201 Y129.69099 Z63.20000 E-0.70023 F2400.00000
G1 X136.39507 Y129.69461 Z63.20000 E-0.05977 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 421
G0 X133.68600 Y129.64900 Z63.60000 F20000.00000
G0 X125.55400 Y129.51100 Z63.60000 F20000.00000
G0 X125.55400 Y129.51100 Z63.40000 F20000.00000
G0 X125.55400 Y129.51100 Z63.20000 F20000.00000
; Layers: 422
G0 X125.55400 Y129.51100 Z63.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.65900 Y182.39101 Z63.20000 E1.74529 F2400.00000
G1 X106.41000 Y182.08200 Z63.20000 E0.60230 F2400.00000
G1 X107.30500 Y129.20200 Z63.20000 E1.74529 F2400.00000
G1 X114.49500 Y129.32401 Z63.20000 E0.23730 F2400.00000
G1 X125.55400 Y129.51100 Z63.20000 E0.36500 F2400.00000
G1 X125.50815 Y132.22006 Z63.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 423
G0 X125.55400 Y129.51100 Z63.60000 F20000.00000
G0 X133.78799 Y129.65100 Z63.60000 F20000.00000
G0 X133.78799 Y129.65100 Z63.40000 F20000.00000
; Layers: 424
G0 X133.78799 Y129.65100 Z63.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.35899 Y129.69400 Z63.40000 E0.08485 F2400.00000
G1 X150.14999 Y129.92700 Z63.40000 E0.45517 F2400.00000
G1 X149.25500 Y182.80701 Z63.40000 E1.74529 F2400.00000
G1 X132.89301 Y182.53000 Z63.40000 E0.54002 F2400.00000
G1 X133.78799 Y129.65100 Z63.40000 E1.74526 F2400.00000
G1 X136.35899 Y129.69400 Z63.40000 E-0.72127 F2400.00000
G1 X136.49706 Y129.69633 Z63.40000 E-0.03873 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 425
G0 X133.78799 Y129.65100 Z63.80000 F20000.00000
G0 X125.45100 Y129.50999 Z63.80000 F20000.00000
G0 X125.45100 Y129.50999 Z63.60000 F20000.00000
G0 X125.45100 Y129.50999 Z63.40000 F20000.00000
; Layers: 426
G0 X125.45100 Y129.50999 Z63.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.55600 Y182.38901 Z63.40000 E1.74526 F2400.00000
G1 X106.30500 Y182.08000 Z63.40000 E0.60237 F2400.00000
G1 X107.20000 Y129.20100 Z63.40000 E1.74526 F2400.00000
G1 X114.45200 Y129.32300 Z63.40000 E0.23935 F2400.00000
G1 X125.45100 Y129.50999 Z63.40000 E0.36302 F2400.00000
G1 X125.40514 Y132.21905 Z63.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 427
G0 X125.45100 Y129.50999 Z63.80000 F20000.00000
G0 X133.89000 Y129.65199 Z63.80000 F20000.00000
G0 X133.89000 Y129.65199 Z63.60000 F20000.00000
; Layers: 428
G0 X133.89000 Y129.65199 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.53700 Y129.69701 Z63.60000 E0.08736 F2400.00000
G1 X150.25500 Y129.92900 Z63.60000 E0.45276 F2400.00000
G1 X149.36000 Y182.80901 Z63.60000 E1.74529 F2400.00000
G1 X132.99500 Y182.53200 Z63.60000 E0.54012 F2400.00000
G1 X133.89000 Y129.65199 Z63.60000 E1.74529 F2400.00000
G1 X136.53700 Y129.69701 Z63.60000 E-0.74259 F2400.00000
G1 X136.59906 Y129.69806 Z63.60000 E-0.01741 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 429
G0 X133.89000 Y129.65199 Z64.00000 F20000.00000
G0 X125.34900 Y129.50800 Z64.00000 F20000.00000
G0 X125.34900 Y129.50800 Z63.80000 F20000.00000
G0 X125.34900 Y129.50800 Z63.60000 F20000.00000
; Layers: 430
G0 X125.34900 Y129.50800 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.45400 Y182.38699 Z63.60000 E1.74526 F2400.00000
G1 X106.19900 Y182.07800 Z63.60000 E0.60250 F2400.00000
G1 X107.09400 Y129.19901 Z63.60000 E1.74526 F2400.00000
G1 X114.40800 Y129.32300 Z63.60000 E0.24140 F2400.00000
G1 X125.34900 Y129.50800 Z63.60000 E0.36110 F2400.00000
G1 X125.30315 Y132.21706 Z63.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 431
G0 X125.34900 Y129.50800 Z64.00000 F20000.00000
G0 X133.99200 Y129.65401 Z64.00000 F20000.00000
G0 X133.99200 Y129.65401 Z63.80000 F20000.00000
; Layers: 432
G0 X133.99200 Y129.65401 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.71500 Y129.70000 Z63.80000 E0.08987 F2400.00000
G1 X150.36000 Y129.93100 Z63.80000 E0.45035 F2400.00000
G1 X149.46500 Y182.81100 Z63.80000 E1.74529 F2400.00000
G1 X133.09700 Y182.53400 Z63.80000 E0.54022 F2400.00000
G1 X133.99200 Y129.65401 Z63.80000 E1.74529 F2400.00000
G1 X136.70107 Y129.69976 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 433
G0 X133.99200 Y129.65401 Z64.20000 F20000.00000
G0 X125.24700 Y129.50600 Z64.20000 F20000.00000
G0 X125.24700 Y129.50600 Z64.00000 F20000.00000
G0 X125.24700 Y129.50600 Z63.80000 F20000.00000
; Layers: 434
G0 X125.24700 Y129.50600 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.35200 Y182.38600 Z63.80000 E1.74529 F2400.00000
G1 X106.09300 Y182.07700 Z63.80000 E0.60263 F2400.00000
G1 X106.98800 Y129.19701 Z63.80000 E1.74529 F2400.00000
G1 X114.36500 Y129.32201 Z63.80000 E0.24348 F2400.00000
G1 X125.24700 Y129.50600 Z63.80000 E0.35916 F2400.00000
G1 X125.20115 Y132.21506 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 435
G0 X125.24700 Y129.50600 Z64.20000 F20000.00000
G0 X134.09300 Y129.65601 Z64.20000 F20000.00000
G0 X134.09300 Y129.65601 Z64.00000 F20000.00000
; Layers: 436
G0 X134.09300 Y129.65601 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.89200 Y129.70300 Z64.00000 E0.09238 F2400.00000
G1 X150.46400 Y129.93300 Z64.00000 E0.44794 F2400.00000
G1 X149.56900 Y182.81200 Z64.00000 E1.74526 F2400.00000
G1 X133.19901 Y182.53500 Z64.00000 E0.54029 F2400.00000
G1 X134.09300 Y129.65601 Z64.00000 E1.74526 F2400.00000
G1 X136.80207 Y129.70149 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 437
G0 X134.09300 Y129.65601 Z64.40000 F20000.00000
G0 X125.14500 Y129.50400 Z64.40000 F20000.00000
G0 X125.14500 Y129.50400 Z64.20000 F20000.00000
G0 X125.14500 Y129.50400 Z64.00000 F20000.00000
; Layers: 438
G0 X125.14500 Y129.50400 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.25000 Y182.38400 Z64.00000 E1.74529 F2400.00000
G1 X105.98700 Y182.07500 Z64.00000 E0.60277 F2400.00000
G1 X106.88200 Y129.19501 Z64.00000 E1.74529 F2400.00000
G1 X114.32100 Y129.32100 Z64.00000 E0.24552 F2400.00000
G1 X125.14500 Y129.50400 Z64.00000 E0.35724 F2400.00000
G1 X125.09915 Y132.21306 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 439
G0 X125.14500 Y129.50400 Z64.40000 F20000.00000
G0 X134.19501 Y129.65700 Z64.40000 F20000.00000
G0 X134.19501 Y129.65700 Z64.20000 F20000.00000
; Layers: 440
G0 X134.19501 Y129.65700 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.07001 Y129.70599 Z64.20000 E0.09489 F2400.00000
G1 X150.56900 Y129.93500 Z64.20000 E0.44553 F2400.00000
G1 X149.67400 Y182.81400 Z64.20000 E1.74526 F2400.00000
G1 X133.30000 Y182.53700 Z64.20000 E0.54042 F2400.00000
G1 X134.19501 Y129.65700 Z64.20000 E1.74529 F2400.00000
G1 X136.90406 Y129.70317 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 441
G0 X134.19501 Y129.65700 Z64.60000 F20000.00000
G0 X125.04300 Y129.50301 Z64.60000 F20000.00000
G0 X125.04300 Y129.50301 Z64.40000 F20000.00000
G0 X125.04300 Y129.50301 Z64.20000 F20000.00000
; Layers: 442
G0 X125.04300 Y129.50301 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.14800 Y182.38200 Z64.20000 E1.74526 F2400.00000
G1 X105.88200 Y182.07300 Z64.20000 E0.60286 F2400.00000
G1 X106.77600 Y129.19299 Z64.20000 E1.74529 F2400.00000
G1 X114.27800 Y129.32001 Z64.20000 E0.24760 F2400.00000
G1 X125.04300 Y129.50301 Z64.20000 E0.35530 F2400.00000
G1 X124.99715 Y132.21207 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 443
G0 X125.04300 Y129.50301 Z64.60000 F20000.00000
G0 X134.29700 Y129.65900 Z64.60000 F20000.00000
G0 X134.29700 Y129.65900 Z64.40000 F20000.00000
; Layers: 444
G0 X134.29700 Y129.65900 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.24800 Y129.70900 Z64.40000 E0.09740 F2400.00000
G1 X150.67300 Y129.93600 Z64.40000 E0.44309 F2400.00000
G1 X149.77901 Y182.81599 Z64.40000 E1.74529 F2400.00000
G1 X133.40199 Y182.53900 Z64.40000 E0.54052 F2400.00000
G1 X134.29700 Y129.65900 Z64.40000 E1.74529 F2400.00000
G1 X137.00606 Y129.70490 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 445
G0 X134.29700 Y129.65900 Z64.80000 F20000.00000
G0 X124.94100 Y129.50101 Z64.80000 F20000.00000
G0 X124.94100 Y129.50101 Z64.60000 F20000.00000
G0 X124.94100 Y129.50101 Z64.40000 F20000.00000
; Layers: 446
G0 X124.94100 Y129.50101 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.04600 Y182.38000 Z64.40000 E1.74526 F2400.00000
G1 X105.77600 Y182.07100 Z64.40000 E0.60300 F2400.00000
G1 X106.67100 Y129.19200 Z64.40000 E1.74526 F2400.00000
G1 X114.23500 Y129.32001 Z64.40000 E0.24965 F2400.00000
G1 X124.94100 Y129.50101 Z64.40000 E0.35335 F2400.00000
G1 X124.89515 Y132.21007 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 447
G0 X124.94100 Y129.50101 Z64.80000 F20000.00000
G0 X134.39900 Y129.66100 Z64.80000 F20000.00000
G0 X134.39900 Y129.66100 Z64.60000 F20000.00000
; Layers: 448
G0 X134.39900 Y129.66100 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.42500 Y129.71201 Z64.60000 E0.09987 F2400.00000
G1 X150.77800 Y129.93800 Z64.60000 E0.44071 F2400.00000
G1 X149.88300 Y182.81799 Z64.60000 E1.74529 F2400.00000
G1 X133.50400 Y182.53999 Z64.60000 E0.54058 F2400.00000
G1 X134.39900 Y129.66100 Z64.60000 E1.74526 F2400.00000
G1 X137.10806 Y129.70666 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 449
G0 X134.39900 Y129.66100 Z65.00000 F20000.00000
G0 X124.83900 Y129.49899 Z65.00000 F20000.00000
G0 X124.83900 Y129.49899 Z64.80000 F20000.00000
G0 X124.83900 Y129.49899 Z64.60000 F20000.00000
; Layers: 450
G0 X124.83900 Y129.49899 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.94400 Y182.37900 Z64.60000 E1.74529 F2400.00000
G1 X105.67000 Y182.06900 Z64.60000 E0.60313 F2400.00000
G1 X106.56500 Y129.19000 Z64.60000 E1.74526 F2400.00000
G1 X114.19100 Y129.31900 Z64.60000 E0.25169 F2400.00000
G1 X124.83900 Y129.49899 Z64.60000 E0.35143 F2400.00000
G1 X124.79315 Y132.20805 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 451
G0 X124.83900 Y129.49899 Z65.00000 F20000.00000
G0 X134.50101 Y129.66299 Z65.00000 F20000.00000
G0 X134.50101 Y129.66299 Z64.80000 F20000.00000
; Layers: 452
G0 X134.50101 Y129.66299 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.60300 Y129.71500 Z64.80000 E0.10238 F2400.00000
G1 X150.88300 Y129.94000 Z64.80000 E0.43830 F2400.00000
G1 X149.98801 Y182.81900 Z64.80000 E1.74526 F2400.00000
G1 X133.60600 Y182.54201 Z64.80000 E0.54068 F2400.00000
G1 X134.50101 Y129.66299 Z64.80000 E1.74526 F2400.00000
G1 X137.21007 Y129.70841 Z64.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 453
G0 X134.50101 Y129.66299 Z65.20000 F20000.00000
G0 X124.73700 Y129.49699 Z65.20000 F20000.00000
G0 X124.73700 Y129.49699 Z65.00000 F20000.00000
G0 X124.73700 Y129.49699 Z64.80000 F20000.00000
; Layers: 454
G0 X124.73700 Y129.49699 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.84200 Y182.37700 Z64.80000 E1.74529 F2400.00000
G1 X105.56400 Y182.06799 Z64.80000 E0.60326 F2400.00000
G1 X106.45900 Y129.18800 Z64.80000 E1.74529 F2400.00000
G1 X114.14800 Y129.31799 Z64.80000 E0.25377 F2400.00000
G1 X124.73700 Y129.49699 Z64.80000 E0.34949 F2400.00000
G1 X124.69115 Y132.20605 Z64.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 455
G0 X124.73700 Y129.49699 Z65.20000 F20000.00000
G0 X134.60201 Y129.66400 Z65.20000 F20000.00000
G0 X134.60201 Y129.66400 Z65.00000 F20000.00000
; Layers: 456
G0 X134.60201 Y129.66400 Z65.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.78101 Y129.71800 Z65.00000 E0.10492 F2400.00000
G1 X150.98700 Y129.94200 Z65.00000 E0.43586 F2400.00000
G1 X150.09200 Y182.82100 Z65.00000 E1.74526 F2400.00000
G1 X133.70700 Y182.54401 Z65.00000 E0.54078 F2400.00000
G1 X134.60201 Y129.66400 Z65.00000 E1.74529 F2400.00000
G1 X137.31106 Y129.71002 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 457
G0 X134.60201 Y129.66400 Z65.40000 F20000.00000
G0 X124.63400 Y129.49600 Z65.40000 F20000.00000
G0 X124.63400 Y129.49600 Z65.20000 F20000.00000
G0 X124.63400 Y129.49600 Z65.00000 F20000.00000
; Layers: 458
G0 X124.63400 Y129.49600 Z65.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.74000 Y182.37500 Z65.00000 E1.74526 F2400.00000
G1 X105.45800 Y182.06599 Z65.00000 E0.60339 F2400.00000
G1 X106.35300 Y129.18600 Z65.00000 E1.74529 F2400.00000
G1 X114.10400 Y129.31700 Z65.00000 E0.25582 F2400.00000
G1 X124.63400 Y129.49600 Z65.00000 E0.34754 F2400.00000
G1 X124.58820 Y132.20506 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 459
G0 X124.63400 Y129.49600 Z65.40000 F20000.00000
G0 X134.70399 Y129.66600 Z65.40000 F20000.00000
G0 X134.70399 Y129.66600 Z65.20000 F20000.00000
; Layers: 460
G0 X134.70399 Y129.66600 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.95799 Y129.72099 Z65.20000 E0.10740 F2400.00000
G1 X151.09200 Y129.94299 Z65.20000 E0.43348 F2400.00000
G1 X150.19701 Y182.82300 Z65.20000 E1.74529 F2400.00000
G1 X133.80901 Y182.54601 Z65.20000 E0.54088 F2400.00000
G1 X134.70399 Y129.66600 Z65.20000 E1.74529 F2400.00000
G1 X137.41306 Y129.71178 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 461
G0 X134.70399 Y129.66600 Z65.60000 F20000.00000
G0 X124.53200 Y129.49400 Z65.60000 F20000.00000
G0 X124.53200 Y129.49400 Z65.40000 F20000.00000
G0 X124.53200 Y129.49400 Z65.20000 F20000.00000
; Layers: 462
G0 X124.53200 Y129.49400 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.63700 Y182.37399 Z65.20000 E1.74529 F2400.00000
G1 X105.35300 Y182.06400 Z65.20000 E0.60346 F2400.00000
G1 X106.24800 Y129.18500 Z65.20000 E1.74526 F2400.00000
G1 X114.06100 Y129.31700 Z65.20000 E0.25787 F2400.00000
G1 X124.53200 Y129.49400 Z65.20000 E0.34559 F2400.00000
G1 X124.48615 Y132.20306 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 463
G0 X124.53200 Y129.49400 Z65.60000 F20000.00000
G0 X134.80600 Y129.66800 Z65.60000 F20000.00000
G0 X134.80600 Y129.66800 Z65.40000 F20000.00000
; Layers: 464
G0 X134.80600 Y129.66800 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.13600 Y129.72400 Z65.40000 E0.10991 F2400.00000
G1 X151.19600 Y129.94501 Z65.40000 E0.43104 F2400.00000
G1 X150.30200 Y182.82500 Z65.40000 E1.74529 F2400.00000
G1 X133.91100 Y182.54700 Z65.40000 E0.54098 F2400.00000
G1 X134.80600 Y129.66800 Z65.40000 E1.74526 F2400.00000
G1 X137.51506 Y129.71356 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 465
G0 X134.80600 Y129.66800 Z65.80000 F20000.00000
G0 X124.43000 Y129.49200 Z65.80000 F20000.00000
G0 X124.43000 Y129.49200 Z65.60000 F20000.00000
G0 X124.43000 Y129.49200 Z65.40000 F20000.00000
; Layers: 466
G0 X124.43000 Y129.49200 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.53500 Y182.37199 Z65.40000 E1.74529 F2400.00000
G1 X105.24700 Y182.06200 Z65.40000 E0.60359 F2400.00000
G1 X106.14200 Y129.18300 Z65.40000 E1.74526 F2400.00000
G1 X114.01800 Y129.31599 Z65.40000 E0.25995 F2400.00000
G1 X124.43000 Y129.49200 Z65.40000 E0.34365 F2400.00000
G1 X124.38415 Y132.20106 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 467
G0 X124.43000 Y129.49200 Z65.80000 F20000.00000
G0 X134.90800 Y129.67000 Z65.80000 F20000.00000
G0 X134.90800 Y129.67000 Z65.60000 F20000.00000
; Layers: 468
G0 X134.90800 Y129.67000 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.31400 Y129.72701 Z65.60000 E0.11241 F2400.00000
G1 X151.30099 Y129.94701 Z65.60000 E0.42863 F2400.00000
G1 X150.40601 Y182.82700 Z65.60000 E1.74529 F2400.00000
G1 X134.01300 Y182.54900 Z65.60000 E0.54105 F2400.00000
G1 X134.90800 Y129.67000 Z65.60000 E1.74526 F2400.00000
G1 X137.61707 Y129.71534 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 469
G0 X134.90800 Y129.67000 Z66.00000 F20000.00000
G0 X124.32800 Y129.49001 Z66.00000 F20000.00000
G0 X124.32800 Y129.49001 Z65.80000 F20000.00000
G0 X124.32800 Y129.49001 Z65.60000 F20000.00000
; Layers: 470
G0 X124.32800 Y129.49001 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.43300 Y182.37000 Z65.60000 E1.74529 F2400.00000
G1 X105.14100 Y182.06100 Z65.60000 E0.60372 F2400.00000
G1 X106.03600 Y129.18100 Z65.60000 E1.74529 F2400.00000
G1 X113.97400 Y129.31500 Z65.60000 E0.26199 F2400.00000
G1 X124.32800 Y129.49001 Z65.60000 E0.34173 F2400.00000
G1 X124.28215 Y132.19906 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 471
G0 X124.32800 Y129.49001 Z66.00000 F20000.00000
G0 X135.00900 Y129.67101 Z66.00000 F20000.00000
G0 X135.00900 Y129.67101 Z65.80000 F20000.00000
; Layers: 472
G0 X135.00900 Y129.67101 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.49100 Y129.73000 Z65.80000 E0.11492 F2400.00000
G1 X151.40601 Y129.94901 Z65.80000 E0.42626 F2400.00000
G1 X150.51100 Y182.82800 Z65.80000 E1.74526 F2400.00000
G1 X134.11501 Y182.55099 Z65.80000 E0.54115 F2400.00000
G1 X135.00900 Y129.67101 Z65.80000 E1.74529 F2400.00000
G1 X137.71806 Y129.71690 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 473
G0 X135.00900 Y129.67101 Z66.20000 F20000.00000
G0 X124.22600 Y129.48900 Z66.20000 F20000.00000
G0 X124.22600 Y129.48900 Z66.00000 F20000.00000
G0 X124.22600 Y129.48900 Z65.80000 F20000.00000
; Layers: 474
G0 X124.22600 Y129.48900 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.33100 Y182.36800 Z65.80000 E1.74526 F2400.00000
G1 X105.03500 Y182.05901 Z65.80000 E0.60385 F2400.00000
G1 X105.93000 Y129.17900 Z65.80000 E1.74529 F2400.00000
G1 X113.93100 Y129.31500 Z65.80000 E0.26407 F2400.00000
G1 X124.22600 Y129.48900 Z65.80000 E0.33978 F2400.00000
G1 X124.18015 Y132.19806 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 475
G0 X124.22600 Y129.48900 Z66.20000 F20000.00000
G0 X135.11099 Y129.67300 Z66.20000 F20000.00000
G0 X135.11099 Y129.67300 Z66.00000 F20000.00000
; Layers: 476
G0 X135.11099 Y129.67300 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.66901 Y129.73300 Z66.00000 E0.11743 F2400.00000
G1 X151.50999 Y129.95100 Z66.00000 E0.42381 F2400.00000
G1 X150.61501 Y182.83000 Z66.00000 E1.74526 F2400.00000
G1 X134.21600 Y182.55299 Z66.00000 E0.54124 F2400.00000
G1 X135.11099 Y129.67300 Z66.00000 E1.74529 F2400.00000
G1 X137.82005 Y129.71869 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 477
G0 X135.11099 Y129.67300 Z66.40000 F20000.00000
G0 X124.12400 Y129.48700 Z66.40000 F20000.00000
G0 X124.12400 Y129.48700 Z66.20000 F20000.00000
G0 X124.12400 Y129.48700 Z66.00000 F20000.00000
; Layers: 478
G0 X124.12400 Y129.48700 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.22900 Y182.36700 Z66.00000 E1.74529 F2400.00000
G1 X104.92900 Y182.05701 Z66.00000 E0.60399 F2400.00000
G1 X105.82400 Y129.17700 Z66.00000 E1.74529 F2400.00000
G1 X113.88700 Y129.31400 Z66.00000 E0.26612 F2400.00000
G1 X124.12400 Y129.48700 Z66.00000 E0.33787 F2400.00000
G1 X124.07815 Y132.19606 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 479
G0 X124.12400 Y129.48700 Z66.40000 F20000.00000
G0 X135.21300 Y129.67500 Z66.40000 F20000.00000
G0 X135.21300 Y129.67500 Z66.20000 F20000.00000
; Layers: 480
G0 X135.21300 Y129.67500 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.84700 Y129.73599 Z66.20000 E0.11994 F2400.00000
G1 X151.61501 Y129.95200 Z66.20000 E0.42140 F2400.00000
G1 X150.72000 Y182.83200 Z66.20000 E1.74529 F2400.00000
G1 X134.31799 Y182.55400 Z66.20000 E0.54134 F2400.00000
G1 X135.21300 Y129.67500 Z66.20000 E1.74526 F2400.00000
G1 X137.92206 Y129.72047 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 481
G0 X135.21300 Y129.67500 Z66.60000 F20000.00000
G0 X124.02200 Y129.48500 Z66.60000 F20000.00000
G0 X124.02200 Y129.48500 Z66.40000 F20000.00000
G0 X124.02200 Y129.48500 Z66.20000 F20000.00000
; Layers: 482
G0 X124.02200 Y129.48500 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.12700 Y182.36501 Z66.20000 E1.74529 F2400.00000
G1 X104.82400 Y182.05499 Z66.20000 E0.60409 F2400.00000
G1 X105.71900 Y129.17599 Z66.20000 E1.74526 F2400.00000
G1 X113.84400 Y129.31300 Z66.20000 E0.26816 F2400.00000
G1 X124.02200 Y129.48500 Z66.20000 E0.33592 F2400.00000
G1 X123.97615 Y132.19406 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 483
G0 X124.02200 Y129.48500 Z66.60000 F20000.00000
G0 X135.31500 Y129.67599 Z66.60000 F20000.00000
G0 X135.31500 Y129.67599 Z66.40000 F20000.00000
; Layers: 484
G0 X135.31500 Y129.67599 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.02400 Y129.73900 Z66.40000 E0.12241 F2400.00000
G1 X151.72000 Y129.95399 Z66.40000 E0.41903 F2400.00000
G1 X150.82500 Y182.83400 Z66.40000 E1.74529 F2400.00000
G1 X134.42000 Y182.55600 Z66.40000 E0.54144 F2400.00000
G1 X135.31500 Y129.67599 Z66.40000 E1.74529 F2400.00000
G1 X138.02406 Y129.72201 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 485
G0 X135.31500 Y129.67599 Z66.80000 F20000.00000
G0 X123.92000 Y129.48399 Z66.80000 F20000.00000
G0 X123.92000 Y129.48399 Z66.60000 F20000.00000
G0 X123.92000 Y129.48399 Z66.40000 F20000.00000
; Layers: 486
G0 X123.92000 Y129.48399 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.02500 Y182.36301 Z66.40000 E1.74526 F2400.00000
G1 X104.71800 Y182.05299 Z66.40000 E0.60422 F2400.00000
G1 X105.61300 Y129.17400 Z66.40000 E1.74526 F2400.00000
G1 X113.80000 Y129.31200 Z66.40000 E0.27021 F2400.00000
G1 X123.92000 Y129.48399 Z66.40000 E0.33401 F2400.00000
G1 X123.87415 Y132.19305 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 487
G0 X123.92000 Y129.48399 Z66.80000 F20000.00000
G0 X135.41701 Y129.67799 Z66.80000 F20000.00000
G0 X135.41701 Y129.67799 Z66.60000 F20000.00000
; Layers: 488
G0 X135.41701 Y129.67799 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.20200 Y129.74200 Z66.60000 E0.12492 F2400.00000
G1 X151.82401 Y129.95599 Z66.60000 E0.41659 F2400.00000
G1 X150.92900 Y182.83501 Z66.60000 E1.74526 F2400.00000
G1 X134.52200 Y182.55800 Z66.60000 E0.54151 F2400.00000
G1 X135.41701 Y129.67799 Z66.60000 E1.74529 F2400.00000
G1 X138.12607 Y129.72381 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 489
G0 X135.41701 Y129.67799 Z67.00000 F20000.00000
G0 X123.81700 Y129.48199 Z67.00000 F20000.00000
G0 X123.81700 Y129.48199 Z66.80000 F20000.00000
G0 X123.81700 Y129.48199 Z66.60000 F20000.00000
; Layers: 490
G0 X123.81700 Y129.48199 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.92300 Y182.36099 Z66.60000 E1.74526 F2400.00000
G1 X104.61200 Y182.05200 Z66.60000 E0.60435 F2400.00000
G1 X105.50700 Y129.17200 Z66.60000 E1.74529 F2400.00000
G1 X113.75700 Y129.31200 Z66.60000 E0.27229 F2400.00000
G1 X123.81700 Y129.48199 Z66.60000 E0.33203 F2400.00000
G1 X123.77120 Y132.19105 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 491
G0 X123.81700 Y129.48199 Z67.00000 F20000.00000
G0 X135.51801 Y129.67999 Z67.00000 F20000.00000
G0 X135.51801 Y129.67999 Z66.80000 F20000.00000
; Layers: 492
G0 X135.51801 Y129.67999 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.38000 Y129.74500 Z66.80000 E0.12746 F2400.00000
G1 X151.92900 Y129.95799 Z66.80000 E0.41418 F2400.00000
G1 X151.03400 Y182.83701 Z66.80000 E1.74526 F2400.00000
G1 X134.62300 Y182.55901 Z66.80000 E0.54164 F2400.00000
G1 X135.51801 Y129.67999 Z66.80000 E1.74526 F2400.00000
G1 X138.22707 Y129.72559 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 493
G0 X135.51801 Y129.67999 Z67.20000 F20000.00000
G0 X123.71500 Y129.48000 Z67.20000 F20000.00000
G0 X123.71500 Y129.48000 Z67.00000 F20000.00000
G0 X123.71500 Y129.48000 Z66.80000 F20000.00000
; Layers: 494
G0 X123.71500 Y129.48000 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.82000 Y182.36000 Z66.80000 E1.74529 F2400.00000
G1 X104.50600 Y182.05000 Z66.80000 E0.60445 F2400.00000
G1 X105.40100 Y129.17000 Z66.80000 E1.74529 F2400.00000
G1 X113.71400 Y129.31100 Z66.80000 E0.27437 F2400.00000
G1 X123.71500 Y129.48000 Z66.80000 E0.33008 F2400.00000
G1 X123.66915 Y132.18906 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 495
G0 X123.71500 Y129.48000 Z67.20000 F20000.00000
G0 X135.62000 Y129.68201 Z67.20000 F20000.00000
G0 X135.62000 Y129.68201 Z67.00000 F20000.00000
; Layers: 496
G0 X135.62000 Y129.68201 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.55701 Y129.74800 Z67.00000 E0.12994 F2400.00000
G1 X152.03300 Y129.95900 Z67.00000 E0.41177 F2400.00000
G1 X151.13901 Y182.83900 Z67.00000 E1.74529 F2400.00000
G1 X134.72501 Y182.56100 Z67.00000 E0.54174 F2400.00000
G1 X135.62000 Y129.68201 Z67.00000 E1.74526 F2400.00000
G1 X138.32906 Y129.72742 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 497
G0 X135.62000 Y129.68201 Z67.40000 F20000.00000
G0 X123.61300 Y129.47800 Z67.40000 F20000.00000
G0 X123.61300 Y129.47800 Z67.20000 F20000.00000
G0 X123.61300 Y129.47800 Z67.00000 F20000.00000
; Layers: 498
G0 X123.61300 Y129.47800 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.71800 Y182.35800 Z67.00000 E1.74529 F2400.00000
G1 X104.40100 Y182.04800 Z67.00000 E0.60455 F2400.00000
G1 X105.29500 Y129.16800 Z67.00000 E1.74529 F2400.00000
G1 X113.67000 Y129.31000 Z67.00000 E0.27641 F2400.00000
G1 X123.61300 Y129.47800 Z67.00000 E0.32817 F2400.00000
G1 X123.56715 Y132.18706 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 499
G0 X123.61300 Y129.47800 Z67.40000 F20000.00000
G0 X135.72200 Y129.68300 Z67.40000 F20000.00000
G0 X135.72200 Y129.68300 Z67.20000 F20000.00000
; Layers: 500
G0 X135.72200 Y129.68300 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.73500 Y129.75101 Z67.20000 E0.13245 F2400.00000
G1 X152.13800 Y129.96100 Z67.20000 E0.40936 F2400.00000
G1 X151.24300 Y182.84100 Z67.20000 E1.74529 F2400.00000
G1 X134.82700 Y182.56300 Z67.20000 E0.54181 F2400.00000
G1 X135.72200 Y129.68300 Z67.20000 E1.74529 F2400.00000
G1 X138.43106 Y129.72891 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 501
G0 X135.72200 Y129.68300 Z67.60000 F20000.00000
G0 X123.51100 Y129.47701 Z67.60000 F20000.00000
G0 X123.51100 Y129.47701 Z67.40000 F20000.00000
G0 X123.51100 Y129.47701 Z67.20000 F20000.00000
; Layers: 502
G0 X123.51100 Y129.47701 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.61600 Y182.35600 Z67.20000 E1.74526 F2400.00000
G1 X104.29500 Y182.04601 Z67.20000 E0.60468 F2400.00000
G1 X105.19000 Y129.16701 Z67.20000 E1.74526 F2400.00000
G1 X113.62700 Y129.30901 Z67.20000 E0.27846 F2400.00000
G1 X123.51100 Y129.47701 Z67.20000 E0.32622 F2400.00000
G1 X123.46515 Y132.18606 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 503
G0 X123.51100 Y129.47701 Z67.60000 F20000.00000
G0 X135.82401 Y129.68500 Z67.60000 F20000.00000
G0 X135.82401 Y129.68500 Z67.40000 F20000.00000
; Layers: 504
G0 X135.82401 Y129.68500 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.91299 Y129.75400 Z67.40000 E0.13496 F2400.00000
G1 X152.24300 Y129.96300 Z67.40000 E0.40695 F2400.00000
G1 X151.34801 Y182.84200 Z67.40000 E1.74526 F2400.00000
G1 X134.92900 Y182.56500 Z67.40000 E0.54190 F2400.00000
G1 X135.82401 Y129.68500 Z67.40000 E1.74529 F2400.00000
G1 X138.53307 Y129.73071 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 505
G0 X135.82401 Y129.68500 Z67.80000 F20000.00000
G0 X123.40900 Y129.47501 Z67.80000 F20000.00000
G0 X123.40900 Y129.47501 Z67.60000 F20000.00000
G0 X123.40900 Y129.47501 Z67.40000 F20000.00000
; Layers: 506
G0 X123.40900 Y129.47501 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.51400 Y182.35500 Z67.40000 E1.74529 F2400.00000
G1 X104.18900 Y182.04401 Z67.40000 E0.60481 F2400.00000
G1 X105.08400 Y129.16499 Z67.40000 E1.74526 F2400.00000
G1 X113.58300 Y129.30901 Z67.40000 E0.28051 F2400.00000
G1 X123.40900 Y129.47501 Z67.40000 E0.32430 F2400.00000
G1 X123.36315 Y132.18407 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 507
G0 X123.40900 Y129.47501 Z67.80000 F20000.00000
G0 X135.92500 Y129.68700 Z67.80000 F20000.00000
G0 X135.92500 Y129.68700 Z67.60000 F20000.00000
; Layers: 508
G0 X135.92500 Y129.68700 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.09000 Y129.75700 Z67.60000 E0.13746 F2400.00000
G1 X152.34700 Y129.96500 Z67.60000 E0.40454 F2400.00000
G1 X151.45200 Y182.84399 Z67.60000 E1.74526 F2400.00000
G1 X135.03101 Y182.56599 Z67.60000 E0.54197 F2400.00000
G1 X135.92500 Y129.68700 Z67.60000 E1.74526 F2400.00000
G1 X138.63407 Y129.73253 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 509
G0 X135.92500 Y129.68700 Z68.00000 F20000.00000
G0 X123.30700 Y129.47301 Z68.00000 F20000.00000
G0 X123.30700 Y129.47301 Z67.80000 F20000.00000
G0 X123.30700 Y129.47301 Z67.60000 F20000.00000
; Layers: 510
G0 X123.30700 Y129.47301 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.41200 Y182.35300 Z67.60000 E1.74529 F2400.00000
G1 X104.08300 Y182.04300 Z67.60000 E0.60494 F2400.00000
G1 X104.97800 Y129.16299 Z67.60000 E1.74529 F2400.00000
G1 X113.54000 Y129.30800 Z67.60000 E0.28259 F2400.00000
G1 X123.30700 Y129.47301 Z67.60000 E0.32236 F2400.00000
G1 X123.26115 Y132.18207 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 511
G0 X123.30700 Y129.47301 Z68.00000 F20000.00000
G0 X136.02699 Y129.68800 Z68.00000 F20000.00000
G0 X136.02699 Y129.68800 Z67.80000 F20000.00000
; Layers: 512
G0 X136.02699 Y129.68800 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.26801 Y129.75999 Z67.80000 E0.13997 F2400.00000
G1 X152.45200 Y129.96600 Z67.80000 E0.40213 F2400.00000
G1 X151.55701 Y182.84599 Z67.80000 E1.74529 F2400.00000
G1 X135.13200 Y182.56799 Z67.80000 E0.54210 F2400.00000
G1 X136.02699 Y129.68800 Z67.80000 E1.74529 F2400.00000
G1 X138.73605 Y129.73399 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 513
G0 X136.02699 Y129.68800 Z68.20000 F20000.00000
G0 X123.20500 Y129.47099 Z68.20000 F20000.00000
G0 X123.20500 Y129.47099 Z68.00000 F20000.00000
G0 X123.20500 Y129.47099 Z67.80000 F20000.00000
; Layers: 514
G0 X123.20500 Y129.47099 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.31000 Y182.35100 Z67.80000 E1.74529 F2400.00000
G1 X103.97700 Y182.04100 Z67.80000 E0.60508 F2400.00000
G1 X104.87200 Y129.16100 Z67.80000 E1.74529 F2400.00000
G1 X113.49700 Y129.30701 Z67.80000 E0.28467 F2400.00000
G1 X123.20500 Y129.47099 Z67.80000 E0.32041 F2400.00000
G1 X123.15915 Y132.18005 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 515
G0 X123.20500 Y129.47099 Z68.20000 F20000.00000
G0 X136.12900 Y129.69000 Z68.20000 F20000.00000
G0 X136.12900 Y129.69000 Z68.00000 F20000.00000
; Layers: 516
G0 X136.12900 Y129.69000 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.44600 Y129.76300 Z68.00000 E0.14248 F2400.00000
G1 X152.55600 Y129.96800 Z68.00000 E0.39969 F2400.00000
G1 X151.66200 Y182.84801 Z68.00000 E1.74529 F2400.00000
G1 X135.23399 Y182.57001 Z68.00000 E0.54220 F2400.00000
G1 X136.12900 Y129.69000 Z68.00000 E1.74529 F2400.00000
G1 X138.83806 Y129.73581 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 517
G0 X136.12900 Y129.69000 Z68.40000 F20000.00000
G0 X123.10300 Y129.47000 Z68.40000 F20000.00000
G0 X123.10300 Y129.47000 Z68.20000 F20000.00000
G0 X123.10300 Y129.47000 Z68.00000 F20000.00000
; Layers: 518
G0 X123.10300 Y129.47000 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.20800 Y182.34900 Z68.00000 E1.74526 F2400.00000
G1 X103.87200 Y182.03900 Z68.00000 E0.60517 F2400.00000
G1 X104.76700 Y129.15900 Z68.00000 E1.74529 F2400.00000
G1 X113.45300 Y129.30600 Z68.00000 E0.28668 F2400.00000
G1 X123.10300 Y129.47000 Z68.00000 E0.31850 F2400.00000
G1 X123.05714 Y132.17906 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 519
G0 X123.10300 Y129.47000 Z68.40000 F20000.00000
G0 X136.23100 Y129.69200 Z68.40000 F20000.00000
G0 X136.23100 Y129.69200 Z68.20000 F20000.00000
; Layers: 520
G0 X136.23100 Y129.69200 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.62300 Y129.76601 Z68.20000 E0.14496 F2400.00000
G1 X152.66100 Y129.97000 Z68.20000 E0.39731 F2400.00000
G1 X151.76601 Y182.85001 Z68.20000 E1.74529 F2400.00000
G1 X135.33600 Y182.57100 Z68.20000 E0.54227 F2400.00000
G1 X136.23100 Y129.69200 Z68.20000 E1.74526 F2400.00000
G1 X138.94007 Y129.73765 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 521
G0 X136.23100 Y129.69200 Z68.60000 F20000.00000
G0 X123.00000 Y129.46800 Z68.60000 F20000.00000
G0 X123.00000 Y129.46800 Z68.40000 F20000.00000
G0 X123.00000 Y129.46800 Z68.20000 F20000.00000
; Layers: 522
G0 X123.00000 Y129.46800 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.10600 Y182.34801 Z68.20000 E1.74529 F2400.00000
G1 X103.76600 Y182.03700 Z68.20000 E0.60531 F2400.00000
G1 X104.66100 Y129.15800 Z68.20000 E1.74526 F2400.00000
G1 X113.41000 Y129.30600 Z68.20000 E0.28876 F2400.00000
G1 X123.00000 Y129.46800 Z68.20000 E0.31652 F2400.00000
G1 X122.95420 Y132.17706 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 523
G0 X123.00000 Y129.46800 Z68.60000 F20000.00000
G0 X136.33299 Y129.69400 Z68.60000 F20000.00000
G0 X136.33299 Y129.69400 Z68.40000 F20000.00000
; Layers: 524
G0 X136.33299 Y129.69400 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.80099 Y129.76900 Z68.40000 E0.14746 F2400.00000
G1 X152.76601 Y129.97200 Z68.40000 E0.39490 F2400.00000
G1 X151.87100 Y182.85100 Z68.40000 E1.74526 F2400.00000
G1 X135.43800 Y182.57300 Z68.40000 E0.54237 F2400.00000
G1 X136.33299 Y129.69400 Z68.40000 E1.74526 F2400.00000
G1 X139.04206 Y129.73947 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 525
G0 X136.33299 Y129.69400 Z68.80000 F20000.00000
G0 X122.89800 Y129.46600 Z68.80000 F20000.00000
G0 X122.89800 Y129.46600 Z68.60000 F20000.00000
G0 X122.89800 Y129.46600 Z68.40000 F20000.00000
; Layers: 526
G0 X122.89800 Y129.46600 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.00300 Y182.34599 Z68.40000 E1.74529 F2400.00000
G1 X103.66000 Y182.03500 Z68.40000 E0.60541 F2400.00000
G1 X104.55500 Y129.15601 Z68.40000 E1.74526 F2400.00000
G1 X113.36600 Y129.30499 Z68.40000 E0.29080 F2400.00000
G1 X122.89800 Y129.46600 Z68.40000 E0.31460 F2400.00000
G1 X122.85215 Y132.17506 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 527
G0 X122.89800 Y129.46600 Z68.80000 F20000.00000
G0 X136.43401 Y129.69501 Z68.80000 F20000.00000
G0 X136.43401 Y129.69501 Z68.60000 F20000.00000
; Layers: 528
G0 X136.43401 Y129.69501 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.97900 Y129.77200 Z68.60000 E0.15001 F2400.00000
G1 X152.87000 Y129.97400 Z68.60000 E0.39246 F2400.00000
G1 X151.97501 Y182.85300 Z68.60000 E1.74526 F2400.00000
G1 X135.53900 Y182.57500 Z68.60000 E0.54247 F2400.00000
G1 X136.43401 Y129.69501 Z68.60000 E1.74529 F2400.00000
G1 X139.14306 Y129.74090 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 529
G0 X136.43401 Y129.69501 Z69.00000 F20000.00000
G0 X122.79600 Y129.46500 Z69.00000 F20000.00000
G0 X122.79600 Y129.46500 Z68.80000 F20000.00000
G0 X122.79600 Y129.46500 Z68.60000 F20000.00000
; Layers: 530
G0 X122.79600 Y129.46500 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.90100 Y182.34399 Z68.60000 E1.74526 F2400.00000
G1 X103.55400 Y182.03400 Z68.60000 E0.60554 F2400.00000
G1 X104.44900 Y129.15401 Z68.60000 E1.74529 F2400.00000
G1 X113.32300 Y129.30400 Z68.60000 E0.29288 F2400.00000
G1 X122.79600 Y129.46500 Z68.60000 E0.31265 F2400.00000
G1 X122.75015 Y132.17406 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 531
G0 X122.79600 Y129.46500 Z69.00000 F20000.00000
G0 X136.53600 Y129.69701 Z69.00000 F20000.00000
G0 X136.53600 Y129.69701 Z68.80000 F20000.00000
; Layers: 532
G0 X136.53600 Y129.69701 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.15601 Y129.77499 Z68.80000 E0.15248 F2400.00000
G1 X152.97501 Y129.97501 Z68.80000 E0.39008 F2400.00000
G1 X152.08000 Y182.85500 Z68.80000 E1.74529 F2400.00000
G1 X135.64101 Y182.57700 Z68.80000 E0.54256 F2400.00000
G1 X136.53600 Y129.69701 Z68.80000 E1.74529 F2400.00000
G1 X139.24506 Y129.74274 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 533
G0 X136.53600 Y129.69701 Z69.20000 F20000.00000
G0 X122.69400 Y129.46300 Z69.20000 F20000.00000
G0 X122.69400 Y129.46300 Z69.00000 F20000.00000
G0 X122.69400 Y129.46300 Z68.80000 F20000.00000
; Layers: 534
G0 X122.69400 Y129.46300 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.79900 Y182.34200 Z68.80000 E1.74526 F2400.00000
G1 X103.44800 Y182.03200 Z68.80000 E0.60567 F2400.00000
G1 X104.34300 Y129.15199 Z68.80000 E1.74529 F2400.00000
G1 X113.28000 Y129.30400 Z68.80000 E0.29496 F2400.00000
G1 X122.69400 Y129.46300 Z68.80000 E0.31071 F2400.00000
G1 X122.64815 Y132.17206 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 535
G0 X122.69400 Y129.46300 Z69.20000 F20000.00000
G0 X136.63800 Y129.69901 Z69.20000 F20000.00000
G0 X136.63800 Y129.69901 Z69.00000 F20000.00000
; Layers: 536
G0 X136.63800 Y129.69901 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.33400 Y129.77800 Z69.00000 E0.15499 F2400.00000
G1 X153.08000 Y129.97701 Z69.00000 E0.38767 F2400.00000
G1 X152.18500 Y182.85699 Z69.00000 E1.74529 F2400.00000
G1 X135.74300 Y182.57800 Z69.00000 E0.54266 F2400.00000
G1 X136.63800 Y129.69901 Z69.00000 E1.74526 F2400.00000
G1 X139.34706 Y129.74458 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 537
G0 X136.63800 Y129.69901 Z69.40000 F20000.00000
G0 X122.59200 Y129.46100 Z69.40000 F20000.00000
G0 X122.59200 Y129.46100 Z69.20000 F20000.00000
G0 X122.59200 Y129.46100 Z69.00000 F20000.00000
; Layers: 538
G0 X122.59200 Y129.46100 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.69700 Y182.34100 Z69.00000 E1.74529 F2400.00000
G1 X103.34300 Y182.03000 Z69.00000 E0.60577 F2400.00000
G1 X104.23800 Y129.14999 Z69.00000 E1.74529 F2400.00000
G1 X113.23600 Y129.30299 Z69.00000 E0.29698 F2400.00000
G1 X122.59200 Y129.46100 Z69.00000 E0.30879 F2400.00000
G1 X122.54615 Y132.17006 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 539
G0 X122.59200 Y129.46100 Z69.40000 F20000.00000
G0 X136.74001 Y129.70100 Z69.40000 F20000.00000
G0 X136.74001 Y129.70100 Z69.20000 F20000.00000
; Layers: 540
G0 X136.74001 Y129.70100 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.51199 Y129.78101 Z69.20000 E0.15750 F2400.00000
G1 X153.18401 Y129.97900 Z69.20000 E0.38523 F2400.00000
G1 X152.28900 Y182.85800 Z69.20000 E1.74526 F2400.00000
G1 X135.84500 Y182.58000 Z69.20000 E0.54273 F2400.00000
G1 X136.74001 Y129.70100 Z69.20000 E1.74526 F2400.00000
G1 X139.44907 Y129.74642 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 541
G0 X136.74001 Y129.70100 Z69.60000 F20000.00000
G0 X122.49000 Y129.45900 Z69.60000 F20000.00000
G0 X122.49000 Y129.45900 Z69.40000 F20000.00000
G0 X122.49000 Y129.45900 Z69.20000 F20000.00000
; Layers: 542
G0 X122.49000 Y129.45900 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.59500 Y182.33900 Z69.20000 E1.74529 F2400.00000
G1 X103.23700 Y182.02800 Z69.20000 E0.60590 F2400.00000
G1 X104.13200 Y129.14900 Z69.20000 E1.74526 F2400.00000
G1 X113.19300 Y129.30200 Z69.20000 E0.29906 F2400.00000
G1 X122.49000 Y129.45900 Z69.20000 E0.30684 F2400.00000
G1 X122.44415 Y132.16806 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 543
G0 X122.49000 Y129.45900 Z69.60000 F20000.00000
G0 X136.84100 Y129.70200 Z69.60000 F20000.00000
G0 X136.84100 Y129.70200 Z69.40000 F20000.00000
; Layers: 544
G0 X136.84100 Y129.70200 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.68900 Y129.78400 Z69.40000 E0.16001 F2400.00000
G1 X153.28900 Y129.98100 Z69.40000 E0.38286 F2400.00000
G1 X152.39400 Y182.86000 Z69.40000 E1.74526 F2400.00000
G1 X135.94701 Y182.58200 Z69.40000 E0.54283 F2400.00000
G1 X136.84100 Y129.70200 Z69.40000 E1.74529 F2400.00000
G1 X139.55006 Y129.74782 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 545
G0 X136.84100 Y129.70200 Z69.80000 F20000.00000
G0 X122.38800 Y129.45799 Z69.80000 F20000.00000
G0 X122.38800 Y129.45799 Z69.60000 F20000.00000
G0 X122.38800 Y129.45799 Z69.40000 F20000.00000
; Layers: 546
G0 X122.38800 Y129.45799 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.49300 Y182.33701 Z69.40000 E1.74526 F2400.00000
G1 X103.13100 Y182.02600 Z69.40000 E0.60603 F2400.00000
G1 X104.02600 Y129.14700 Z69.40000 E1.74526 F2400.00000
G1 X113.14900 Y129.30099 Z69.40000 E0.30110 F2400.00000
G1 X122.38800 Y129.45799 Z69.40000 E0.30493 F2400.00000
G1 X122.34215 Y132.16705 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 547
G0 X122.38800 Y129.45799 Z69.80000 F20000.00000
G0 X136.94299 Y129.70399 Z69.80000 F20000.00000
G0 X136.94299 Y129.70399 Z69.60000 F20000.00000
; Layers: 548
G0 X136.94299 Y129.70399 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.86700 Y129.78700 Z69.60000 E0.16252 F2400.00000
G1 X153.39301 Y129.98199 Z69.60000 E0.38041 F2400.00000
G1 X152.49800 Y182.86200 Z69.60000 E1.74529 F2400.00000
G1 X136.04800 Y182.58400 Z69.60000 E0.54293 F2400.00000
G1 X136.94299 Y129.70399 Z69.60000 E1.74529 F2400.00000
G1 X139.65206 Y129.74966 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 549
G0 X136.94299 Y129.70399 Z70.00000 F20000.00000
G0 X122.28600 Y129.45599 Z70.00000 F20000.00000
G0 X122.28600 Y129.45599 Z69.80000 F20000.00000
G0 X122.28600 Y129.45599 Z69.60000 F20000.00000
; Layers: 550
G0 X122.28600 Y129.45599 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.39100 Y182.33600 Z69.60000 E1.74529 F2400.00000
G1 X103.02500 Y182.02499 Z69.60000 E0.60616 F2400.00000
G1 X103.92000 Y129.14500 Z69.60000 E1.74529 F2400.00000
G1 X113.10600 Y129.30099 Z69.60000 E0.30318 F2400.00000
G1 X122.28600 Y129.45599 Z69.60000 E0.30298 F2400.00000
G1 X122.24015 Y132.16505 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 551
G0 X122.28600 Y129.45599 Z70.00000 F20000.00000
G0 X137.04500 Y129.70599 Z70.00000 F20000.00000
G0 X137.04500 Y129.70599 Z69.80000 F20000.00000
; Layers: 552
G0 X137.04500 Y129.70599 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.04500 Y129.78999 Z69.80000 E0.16502 F2400.00000
G1 X153.49800 Y129.98399 Z69.80000 E0.37800 F2400.00000
G1 X152.60300 Y182.86400 Z69.80000 E1.74529 F2400.00000
G1 X136.14999 Y182.58501 Z69.80000 E0.54303 F2400.00000
G1 X137.04500 Y129.70599 Z69.80000 E1.74526 F2400.00000
G1 X139.75406 Y129.75151 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 553
G0 X137.04500 Y129.70599 Z70.20000 F20000.00000
G0 X122.18300 Y129.45399 Z70.20000 F20000.00000
G0 X122.18300 Y129.45399 Z70.00000 F20000.00000
G0 X122.18300 Y129.45399 Z69.80000 F20000.00000
; Layers: 554
G0 X122.18300 Y129.45399 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.28900 Y182.33400 Z69.80000 E1.74529 F2400.00000
G1 X102.92000 Y182.02299 Z69.80000 E0.60626 F2400.00000
G1 X103.81400 Y129.14301 Z69.80000 E1.74529 F2400.00000
G1 X113.06200 Y129.30000 Z69.80000 E0.30523 F2400.00000
G1 X122.18300 Y129.45399 Z69.80000 E0.30104 F2400.00000
G1 X122.13720 Y132.16306 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 555
G0 X122.18300 Y129.45399 Z70.20000 F20000.00000
G0 X137.14700 Y129.70700 Z70.20000 F20000.00000
G0 X137.14700 Y129.70700 Z70.00000 F20000.00000
; Layers: 556
G0 X137.14700 Y129.70700 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.22200 Y129.79300 Z70.00000 E0.16750 F2400.00000
G1 X153.60300 Y129.98599 Z70.00000 E0.37563 F2400.00000
G1 X152.70799 Y182.86501 Z70.00000 E1.74526 F2400.00000
G1 X136.25200 Y182.58701 Z70.00000 E0.54313 F2400.00000
G1 X137.14700 Y129.70700 Z70.00000 E1.74529 F2400.00000
G1 X139.85606 Y129.75291 Z70.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 557
G0 X137.14700 Y129.70700 Z70.40000 F20000.00000
G0 X122.08100 Y129.45200 Z70.40000 F20000.00000
G0 X122.08100 Y129.45200 Z70.20000 F20000.00000
G0 X122.08100 Y129.45200 Z70.00000 F20000.00000
; Layers: 558
G0 X122.08100 Y129.45200 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.18600 Y182.33200 Z70.00000 E1.74529 F2400.00000
G1 X102.81400 Y182.02100 Z70.00000 E0.60636 F2400.00000
G1 X103.70900 Y129.14200 Z70.00000 E1.74526 F2400.00000
G1 X113.01900 Y129.29900 Z70.00000 E0.30727 F2400.00000
G1 X122.08100 Y129.45200 Z70.00000 E0.29909 F2400.00000
G1 X122.03515 Y132.16106 Z70.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 559
G0 X122.08100 Y129.45200 Z70.40000 F20000.00000
G0 X137.24899 Y129.70900 Z70.40000 F20000.00000
G0 X137.24899 Y129.70900 Z70.20000 F20000.00000
; Layers: 560
G0 X137.24899 Y129.70900 Z70.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.39999 Y129.79601 Z70.20000 E0.17001 F2400.00000
G1 X153.70700 Y129.98801 Z70.20000 E0.37319 F2400.00000
G1 X152.81200 Y182.86700 Z70.20000 E1.74526 F2400.00000
G1 X136.35400 Y182.58900 Z70.20000 E0.54319 F2400.00000
G1 X137.24899 Y129.70900 Z70.20000 E1.74529 F2400.00000
G1 X139.95805 Y129.75476 Z70.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 561
G0 X137.24899 Y129.70900 Z70.60000 F20000.00000
G0 X121.97900 Y129.45100 Z70.60000 F20000.00000
G0 X121.97900 Y129.45100 Z70.40000 F20000.00000
G0 X121.97900 Y129.45100 Z70.20000 F20000.00000
; Layers: 562
G0 X121.97900 Y129.45100 Z70.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.08400 Y182.33000 Z70.20000 E1.74526 F2400.00000
G1 X102.70800 Y182.01900 Z70.20000 E0.60649 F2400.00000
G1 X103.60300 Y129.14000 Z70.20000 E1.74526 F2400.00000
G1 X112.97600 Y129.29800 Z70.20000 E0.30935 F2400.00000
G1 X121.97900 Y129.45100 Z70.20000 E0.29714 F2400.00000
G1 X121.93314 Y132.16006 Z70.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 563
G0 X121.97900 Y129.45100 Z70.60000 F20000.00000
G0 X137.35001 Y129.71100 Z70.60000 F20000.00000
G0 X137.35001 Y129.71100 Z70.40000 F20000.00000
; Layers: 564
G0 X137.35001 Y129.71100 Z70.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.57800 Y129.79900 Z70.40000 E0.17255 F2400.00000
G1 X153.81200 Y129.98900 Z70.40000 E0.37077 F2400.00000
G1 X152.91701 Y182.86900 Z70.40000 E1.74529 F2400.00000
G1 X136.45500 Y182.59000 Z70.40000 E0.54332 F2400.00000
G1 X137.35001 Y129.71100 Z70.40000 E1.74526 F2400.00000
G1 X140.05907 Y129.75660 Z70.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 565
G0 X137.35001 Y129.71100 Z70.80000 F20000.00000
G0 X121.87700 Y129.44901 Z70.80000 F20000.00000
G0 X121.87700 Y129.44901 Z70.60000 F20000.00000
G0 X121.87700 Y129.44901 Z70.40000 F20000.00000
; Layers: 566
G0 X121.87700 Y129.44901 Z70.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.98200 Y182.32899 Z70.40000 E1.74529 F2400.00000
G1 X102.60200 Y182.01801 Z70.40000 E0.60663 F2400.00000
G1 X103.49700 Y129.13800 Z70.40000 E1.74529 F2400.00000
G1 X112.93200 Y129.29800 Z70.40000 E0.31140 F2400.00000
G1 X121.87700 Y129.44901 Z70.40000 E0.29523 F2400.00000
G1 X121.83115 Y132.15806 Z70.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 567
G0 X121.87700 Y129.44901 Z70.80000 F20000.00000
G0 X137.45200 Y129.71300 Z70.80000 F20000.00000
G0 X137.45200 Y129.71300 Z70.60000 F20000.00000
; Layers: 568
G0 X137.45200 Y129.71300 Z70.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.75500 Y129.80200 Z70.60000 E0.17502 F2400.00000
G1 X153.91600 Y129.99100 Z70.60000 E0.36837 F2400.00000
G1 X153.02200 Y182.87100 Z70.60000 E1.74529 F2400.00000
G1 X136.55701 Y182.59200 Z70.60000 E0.54342 F2400.00000
G1 X137.45200 Y129.71300 Z70.60000 E1.74526 F2400.00000
G1 X140.16106 Y129.75847 Z70.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 569
G0 X137.45200 Y129.71300 Z71.00000 F20000.00000
G0 X121.77500 Y129.44701 Z71.00000 F20000.00000
G0 X121.77500 Y129.44701 Z70.80000 F20000.00000
G0 X121.77500 Y129.44701 Z70.60000 F20000.00000
; Layers: 570
G0 X121.77500 Y129.44701 Z70.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.88000 Y182.32700 Z70.60000 E1.74529 F2400.00000
G1 X102.49600 Y182.01601 Z70.60000 E0.60676 F2400.00000
G1 X103.39100 Y129.13600 Z70.60000 E1.74529 F2400.00000
G1 X121.77500 Y129.44701 Z70.60000 E0.60676 F2400.00000
G1 X121.72915 Y132.15607 Z70.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 571
G0 X121.77500 Y129.44701 Z71.00000 F20000.00000
G0 X137.55400 Y129.71400 Z71.00000 F20000.00000
G0 X137.55400 Y129.71400 Z70.80000 F20000.00000
; Layers: 572
G0 X137.55400 Y129.71400 Z70.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.93300 Y129.80499 Z70.80000 E0.17753 F2400.00000
G1 X154.02100 Y129.99300 Z70.80000 E0.36596 F2400.00000
G1 X153.12601 Y182.87300 Z70.80000 E1.74529 F2400.00000
G1 X136.65900 Y182.59399 Z70.80000 E0.54349 F2400.00000
G1 X137.55400 Y129.71400 Z70.80000 E1.74529 F2400.00000
G1 X140.26306 Y129.75983 Z70.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 573
G0 X137.55400 Y129.71400 Z71.20000 F20000.00000
G0 X121.67300 Y129.44600 Z71.20000 F20000.00000
G0 X121.67300 Y129.44600 Z71.00000 F20000.00000
G0 X121.67300 Y129.44600 Z70.80000 F20000.00000
; Layers: 574
G0 X121.67300 Y129.44600 Z70.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.77800 Y182.32500 Z70.80000 E1.74526 F2400.00000
G1 X102.39100 Y182.01401 Z70.80000 E0.60686 F2400.00000
G1 X103.28500 Y129.13400 Z70.80000 E1.74529 F2400.00000
G1 X121.67300 Y129.44600 Z70.80000 E0.60689 F2400.00000
G1 X121.62714 Y132.15506 Z70.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 575
G0 X121.67300 Y129.44600 Z71.20000 F20000.00000
G0 X137.65601 Y129.71600 Z71.20000 F20000.00000
G0 X137.65601 Y129.71600 Z71.00000 F20000.00000
; Layers: 576
G0 X137.65601 Y129.71600 Z71.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.11099 Y129.80800 Z71.00000 E0.18004 F2400.00000
G1 X154.12601 Y129.99500 Z71.00000 E0.36355 F2400.00000
G1 X153.23100 Y182.87399 Z71.00000 E1.74526 F2400.00000
G1 X136.76100 Y182.59599 Z71.00000 E0.54359 F2400.00000
G1 X137.65601 Y129.71600 Z71.00000 E1.74529 F2400.00000
G1 X140.36507 Y129.76169 Z71.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 577
G0 X137.65601 Y129.71600 Z71.40000 F20000.00000
G0 X121.57100 Y129.44400 Z71.40000 F20000.00000
G0 X121.57100 Y129.44400 Z71.20000 F20000.00000
G0 X121.57100 Y129.44400 Z71.00000 F20000.00000
; Layers: 578
G0 X121.57100 Y129.44400 Z71.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.67600 Y182.32300 Z71.00000 E1.74526 F2400.00000
G1 X102.28500 Y182.01199 Z71.00000 E0.60699 F2400.00000
G1 X103.18000 Y129.13300 Z71.00000 E1.74526 F2400.00000
G1 X103.23500 Y129.13400 Z71.00000 E0.00182 F2400.00000
G1 X121.57100 Y129.44400 Z71.00000 E0.60517 F2400.00000
G1 X121.52515 Y132.15306 Z71.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 579
G0 X121.57100 Y129.44400 Z71.40000 F20000.00000
G0 X137.75700 Y129.71800 Z71.40000 F20000.00000
G0 X137.75700 Y129.71800 Z71.20000 F20000.00000
; Layers: 580
G0 X137.75700 Y129.71800 Z71.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.28799 Y129.81100 Z71.20000 E0.18255 F2400.00000
G1 X154.23000 Y129.99699 Z71.20000 E0.36114 F2400.00000
G1 X153.33501 Y182.87601 Z71.20000 E1.74526 F2400.00000
G1 X136.86301 Y182.59700 Z71.20000 E0.54365 F2400.00000
G1 X137.75700 Y129.71800 Z71.20000 E1.74526 F2400.00000
G1 X140.46607 Y129.76355 Z71.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 581
G0 X137.75700 Y129.71800 Z71.60000 F20000.00000
G0 X121.46900 Y129.44200 Z71.60000 F20000.00000
G0 X121.46900 Y129.44200 Z71.40000 F20000.00000
G0 X121.46900 Y129.44200 Z71.20000 F20000.00000
; Layers: 582
G0 X121.46900 Y129.44200 Z71.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.57400 Y182.32201 Z71.20000 E1.74529 F2400.00000
G1 X102.17900 Y182.00999 Z71.20000 E0.60712 F2400.00000
G1 X103.07400 Y129.13100 Z71.20000 E1.74526 F2400.00000
G1 X103.25400 Y129.13400 Z71.20000 E0.00594 F2400.00000
G1 X121.46900 Y129.44200 Z71.20000 E0.60118 F2400.00000
G1 X121.42315 Y132.15106 Z71.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 583
G0 X121.46900 Y129.44200 Z71.60000 F20000.00000
G0 X137.85899 Y129.71899 Z71.60000 F20000.00000
G0 X137.85899 Y129.71899 Z71.40000 F20000.00000
; Layers: 584
G0 X137.85899 Y129.71899 Z71.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.46600 Y129.81400 Z71.40000 E0.18506 F2400.00000
G1 X154.33501 Y129.99800 Z71.40000 E0.35873 F2400.00000
G1 X153.44000 Y182.87801 Z71.40000 E1.74529 F2400.00000
G1 X136.96400 Y182.59900 Z71.40000 E0.54379 F2400.00000
G1 X137.85899 Y129.71899 Z71.40000 E1.74529 F2400.00000
G1 X140.56805 Y129.76489 Z71.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 585
G0 X137.85899 Y129.71899 Z71.80000 F20000.00000
G0 X121.36600 Y129.44000 Z71.80000 F20000.00000
G0 X121.36600 Y129.44000 Z71.60000 F20000.00000
G0 X121.36600 Y129.44000 Z71.40000 F20000.00000
; Layers: 586
G0 X121.36600 Y129.44000 Z71.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.47200 Y182.32001 Z71.40000 E1.74529 F2400.00000
G1 X102.07300 Y182.00900 Z71.40000 E0.60725 F2400.00000
G1 X102.96800 Y129.12900 Z71.40000 E1.74529 F2400.00000
G1 X103.27300 Y129.13400 Z71.40000 E0.01007 F2400.00000
G1 X121.36600 Y129.44000 Z71.40000 E0.59715 F2400.00000
G1 X121.32020 Y132.14906 Z71.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 587
G0 X121.36600 Y129.44000 Z71.80000 F20000.00000
G0 X137.96100 Y129.72099 Z71.80000 F20000.00000
G0 X137.96100 Y129.72099 Z71.60000 F20000.00000
; Layers: 588
G0 X137.96100 Y129.72099 Z71.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.64400 Y129.81700 Z71.60000 E0.18757 F2400.00000
G1 X154.44000 Y130.00000 Z71.60000 E0.35632 F2400.00000
G1 X153.54500 Y182.88000 Z71.60000 E1.74529 F2400.00000
G1 X137.06599 Y182.60100 Z71.60000 E0.54389 F2400.00000
G1 X137.96100 Y129.72099 Z71.60000 E1.74529 F2400.00000
G1 X140.67006 Y129.76676 Z71.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 589
G0 X137.96100 Y129.72099 Z72.00000 F20000.00000
G0 X121.26400 Y129.43900 Z72.00000 F20000.00000
G0 X121.26400 Y129.43900 Z71.80000 F20000.00000
G0 X121.26400 Y129.43900 Z71.60000 F20000.00000
; Layers: 590
G0 X121.26400 Y129.43900 Z71.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.36900 Y182.31799 Z71.60000 E1.74526 F2400.00000
G1 X101.96700 Y182.00700 Z71.60000 E0.60735 F2400.00000
G1 X102.86200 Y129.12700 Z71.60000 E1.74529 F2400.00000
G1 X103.29200 Y129.13400 Z71.60000 E0.01419 F2400.00000
G1 X121.26400 Y129.43900 Z71.60000 E0.59316 F2400.00000
G1 X121.21815 Y132.14805 Z71.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 591
G0 X121.26400 Y129.43900 Z72.00000 F20000.00000
G0 X138.06300 Y129.72301 Z72.00000 F20000.00000
G0 X138.06300 Y129.72301 Z71.80000 F20000.00000
; Layers: 592
G0 X138.06300 Y129.72301 Z71.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.82100 Y129.82001 Z71.80000 E0.19004 F2400.00000
G1 X154.54401 Y130.00200 Z71.80000 E0.35391 F2400.00000
G1 X153.64900 Y182.88100 Z71.80000 E1.74526 F2400.00000
G1 X137.16800 Y182.60300 Z71.80000 E0.54395 F2400.00000
G1 X138.06300 Y129.72301 Z71.80000 E1.74529 F2400.00000
G1 X140.77207 Y129.76864 Z71.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 593
G0 X138.06300 Y129.72301 Z72.20000 F20000.00000
G0 X121.16200 Y129.43700 Z72.20000 F20000.00000
G0 X121.16200 Y129.43700 Z72.00000 F20000.00000
G0 X121.16200 Y129.43700 Z71.80000 F20000.00000
; Layers: 594
G0 X121.16200 Y129.43700 Z71.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.26700 Y182.31599 Z71.80000 E1.74526 F2400.00000
G1 X101.86100 Y182.00500 Z71.80000 E0.60748 F2400.00000
G1 X102.75600 Y129.12500 Z71.80000 E1.74529 F2400.00000
G1 X103.31100 Y129.13499 Z71.80000 E0.01832 F2400.00000
G1 X121.16200 Y129.43700 Z71.80000 E0.58917 F2400.00000
G1 X121.11615 Y132.14606 Z71.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 595
G0 X121.16200 Y129.43700 Z72.20000 F20000.00000
G0 X138.16499 Y129.72501 Z72.20000 F20000.00000
G0 X138.16499 Y129.72501 Z72.00000 F20000.00000
; Layers: 596
G0 X138.16499 Y129.72501 Z72.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.99899 Y129.82300 Z72.00000 E0.19255 F2400.00000
G1 X154.64900 Y130.00400 Z72.00000 E0.35150 F2400.00000
G1 X153.75400 Y182.88300 Z72.00000 E1.74526 F2400.00000
G1 X137.27000 Y182.60400 Z72.00000 E0.54405 F2400.00000
G1 X138.16499 Y129.72501 Z72.00000 E1.74526 F2400.00000
G1 X140.87406 Y129.77051 Z72.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 597
G0 X138.16499 Y129.72501 Z72.40000 F20000.00000
G0 X121.06000 Y129.43500 Z72.40000 F20000.00000
G0 X121.06000 Y129.43500 Z72.20000 F20000.00000
G0 X121.06000 Y129.43500 Z72.00000 F20000.00000
; Layers: 598
G0 X121.06000 Y129.43500 Z72.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.16500 Y182.31500 Z72.00000 E1.74529 F2400.00000
G1 X101.75600 Y182.00301 Z72.00000 E0.60758 F2400.00000
G1 X102.65000 Y129.12399 Z72.00000 E1.74526 F2400.00000
G1 X103.33000 Y129.13499 Z72.00000 E0.02244 F2400.00000
G1 X121.06000 Y129.43500 Z72.00000 E0.58517 F2400.00000
G1 X121.01415 Y132.14406 Z72.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 599
G0 X121.06000 Y129.43500 Z72.40000 F20000.00000
G0 X138.26601 Y129.72600 Z72.40000 F20000.00000
G0 X138.26601 Y129.72600 Z72.20000 F20000.00000
; Layers: 600
G0 X138.26601 Y129.72600 Z72.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.17700 Y129.82600 Z72.20000 E0.19509 F2400.00000
G1 X154.75301 Y130.00500 Z72.20000 E0.34906 F2400.00000
G1 X153.85800 Y182.88499 Z72.20000 E1.74529 F2400.00000
G1 X137.37100 Y182.60600 Z72.20000 E0.54415 F2400.00000
G1 X138.26601 Y129.72600 Z72.20000 E1.74529 F2400.00000
G1 X140.97507 Y129.77183 Z72.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 601
G0 X138.26601 Y129.72600 Z72.60000 F20000.00000
G0 X120.95800 Y129.43300 Z72.60000 F20000.00000
G0 X120.95800 Y129.43300 Z72.40000 F20000.00000
G0 X120.95800 Y129.43300 Z72.20000 F20000.00000
; Layers: 602
G0 X120.95800 Y129.43300 Z72.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.06300 Y182.31300 Z72.20000 E1.74529 F2400.00000
G1 X101.65000 Y182.00101 Z72.20000 E0.60772 F2400.00000
G1 X102.54500 Y129.12199 Z72.20000 E1.74526 F2400.00000
G1 X103.34800 Y129.13499 Z72.20000 E0.02650 F2400.00000
G1 X120.95800 Y129.43300 Z72.20000 E0.58121 F2400.00000
G1 X120.91215 Y132.14206 Z72.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 603
G0 X120.95800 Y129.43300 Z72.60000 F20000.00000
G0 X138.36800 Y129.72800 Z72.60000 F20000.00000
G0 X138.36800 Y129.72800 Z72.40000 F20000.00000
; Layers: 604
G0 X138.36800 Y129.72800 Z72.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.35400 Y129.82899 Z72.40000 E0.19757 F2400.00000
G1 X154.85800 Y130.00700 Z72.40000 E0.34668 F2400.00000
G1 X153.96300 Y182.88699 Z72.40000 E1.74529 F2400.00000
G1 X137.47301 Y182.60800 Z72.40000 E0.54425 F2400.00000
G1 X138.36800 Y129.72800 Z72.40000 E1.74529 F2400.00000
G1 X141.07706 Y129.77371 Z72.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 605
G0 X138.36800 Y129.72800 Z72.80000 F20000.00000
G0 X120.85600 Y129.43201 Z72.80000 F20000.00000
G0 X120.85600 Y129.43201 Z72.60000 F20000.00000
G0 X120.85600 Y129.43201 Z72.40000 F20000.00000
; Layers: 606
G0 X120.85600 Y129.43201 Z72.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.96100 Y182.31100 Z72.40000 E1.74526 F2400.00000
G1 X101.54400 Y182.00000 Z72.40000 E0.60785 F2400.00000
G1 X102.43900 Y129.12000 Z72.40000 E1.74529 F2400.00000
G1 X103.36700 Y129.13600 Z72.40000 E0.03063 F2400.00000
G1 X120.85600 Y129.43201 Z72.40000 E0.57722 F2400.00000
G1 X120.81015 Y132.14107 Z72.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 607
G0 X120.85600 Y129.43201 Z72.80000 F20000.00000
G0 X138.47000 Y129.73000 Z72.80000 F20000.00000
G0 X138.47000 Y129.73000 Z72.60000 F20000.00000
; Layers: 608
G0 X138.47000 Y129.73000 Z72.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.53200 Y129.83200 Z72.60000 E0.20007 F2400.00000
G1 X154.96300 Y130.00900 Z72.60000 E0.34427 F2400.00000
G1 X154.06799 Y182.88901 Z72.60000 E1.74529 F2400.00000
G1 X137.57500 Y182.60899 Z72.60000 E0.54435 F2400.00000
G1 X138.47000 Y129.73000 Z72.60000 E1.74526 F2400.00000
G1 X141.17907 Y129.77558 Z72.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 609
G0 X138.47000 Y129.73000 Z73.00000 F20000.00000
G0 X120.75400 Y129.42999 Z73.00000 F20000.00000
G0 X120.75400 Y129.42999 Z72.80000 F20000.00000
G0 X120.75400 Y129.42999 Z72.60000 F20000.00000
; Layers: 610
G0 X120.75400 Y129.42999 Z72.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.85900 Y182.31000 Z72.60000 E1.74529 F2400.00000
G1 X101.43800 Y181.99800 Z72.60000 E0.60798 F2400.00000
G1 X102.33300 Y129.11800 Z72.60000 E1.74529 F2400.00000
G1 X103.38600 Y129.13600 Z72.60000 E0.03475 F2400.00000
G1 X120.75400 Y129.42999 Z72.60000 E0.57323 F2400.00000
G1 X120.70815 Y132.13905 Z72.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 611
G0 X120.75400 Y129.42999 Z73.00000 F20000.00000
G0 X138.57201 Y129.73199 Z73.00000 F20000.00000
G0 X138.57201 Y129.73199 Z72.80000 F20000.00000
; Layers: 612
G0 X138.57201 Y129.73199 Z72.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.71001 Y129.83501 Z72.80000 E0.20258 F2400.00000
G1 X155.06700 Y130.01100 Z72.80000 E0.34183 F2400.00000
G1 X154.17200 Y182.89000 Z72.80000 E1.74526 F2400.00000
G1 X137.67700 Y182.61099 Z72.80000 E0.54441 F2400.00000
G1 X138.57201 Y129.73199 Z72.80000 E1.74526 F2400.00000
G1 X141.28107 Y129.77746 Z72.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 613
G0 X138.57201 Y129.73199 Z73.20000 F20000.00000
G0 X120.65200 Y129.42799 Z73.20000 F20000.00000
G0 X120.65200 Y129.42799 Z73.00000 F20000.00000
G0 X120.65200 Y129.42799 Z72.80000 F20000.00000
; Layers: 614
G0 X120.65200 Y129.42799 Z72.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.75700 Y182.30800 Z72.80000 E1.74529 F2400.00000
G1 X101.33200 Y181.99600 Z72.80000 E0.60811 F2400.00000
G1 X102.22700 Y129.11600 Z72.80000 E1.74529 F2400.00000
G1 X103.40500 Y129.13600 Z72.80000 E0.03888 F2400.00000
G1 X120.65200 Y129.42799 Z72.80000 E0.56923 F2400.00000
G1 X120.60615 Y132.13705 Z72.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 615
G0 X120.65200 Y129.42799 Z73.20000 F20000.00000
G0 X138.67300 Y129.73300 Z73.20000 F20000.00000
G0 X138.67300 Y129.73300 Z73.00000 F20000.00000
; Layers: 616
G0 X138.67300 Y129.73300 Z73.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.88699 Y129.83800 Z73.00000 E0.20509 F2400.00000
G1 X155.17200 Y130.01199 Z73.00000 E0.33945 F2400.00000
G1 X154.27699 Y182.89200 Z73.00000 E1.74529 F2400.00000
G1 X137.77901 Y182.61301 Z73.00000 E0.54451 F2400.00000
G1 X138.67300 Y129.73300 Z73.00000 E1.74529 F2400.00000
G1 X141.38206 Y129.77878 Z73.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 617
G0 X138.67300 Y129.73300 Z73.40000 F20000.00000
G0 X120.54900 Y129.42700 Z73.40000 F20000.00000
G0 X120.54900 Y129.42700 Z73.20000 F20000.00000
G0 X120.54900 Y129.42700 Z73.00000 F20000.00000
; Layers: 618
G0 X120.54900 Y129.42700 Z73.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.65500 Y182.30600 Z73.00000 E1.74526 F2400.00000
G1 X101.22600 Y181.99400 Z73.00000 E0.60824 F2400.00000
G1 X102.12100 Y129.11501 Z73.00000 E1.74526 F2400.00000
G1 X103.42400 Y129.13699 Z73.00000 E0.04301 F2400.00000
G1 X120.54900 Y129.42700 Z73.00000 E0.56521 F2400.00000
G1 X120.50320 Y132.13606 Z73.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 619
G0 X120.54900 Y129.42700 Z73.40000 F20000.00000
G0 X138.77499 Y129.73500 Z73.40000 F20000.00000
G0 X138.77499 Y129.73500 Z73.20000 F20000.00000
; Layers: 620
G0 X138.77499 Y129.73500 Z73.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.06500 Y129.84100 Z73.20000 E0.20760 F2400.00000
G1 X155.27600 Y130.01401 Z73.20000 E0.33701 F2400.00000
G1 X154.38200 Y182.89400 Z73.20000 E1.74529 F2400.00000
G1 X137.88000 Y182.61501 Z73.20000 E0.54464 F2400.00000
G1 X138.77499 Y129.73500 Z73.20000 E1.74529 F2400.00000
G1 X141.48406 Y129.78066 Z73.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 621
G0 X138.77499 Y129.73500 Z73.60000 F20000.00000
G0 X120.44700 Y129.42500 Z73.60000 F20000.00000
G0 X120.44700 Y129.42500 Z73.40000 F20000.00000
G0 X120.44700 Y129.42500 Z73.20000 F20000.00000
; Layers: 622
G0 X120.44700 Y129.42500 Z73.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.55200 Y182.30400 Z73.20000 E1.74526 F2400.00000
G1 X101.12100 Y181.99200 Z73.20000 E0.60831 F2400.00000
G1 X102.01500 Y129.11301 Z73.20000 E1.74526 F2400.00000
G1 X103.44300 Y129.13699 Z73.20000 E0.04713 F2400.00000
G1 X120.44700 Y129.42500 Z73.20000 E0.56121 F2400.00000
G1 X120.40115 Y132.13406 Z73.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 623
G0 X120.44700 Y129.42500 Z73.60000 F20000.00000
G0 X138.87700 Y129.73700 Z73.60000 F20000.00000
G0 X138.87700 Y129.73700 Z73.40000 F20000.00000
; Layers: 624
G0 X138.87700 Y129.73700 Z73.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.24300 Y129.84399 Z73.40000 E0.21011 F2400.00000
G1 X155.38100 Y130.01601 Z73.40000 E0.33460 F2400.00000
G1 X154.48599 Y182.89600 Z73.40000 E1.74529 F2400.00000
G1 X137.98199 Y182.61600 Z73.40000 E0.54471 F2400.00000
G1 X138.87700 Y129.73700 Z73.40000 E1.74526 F2400.00000
G1 X141.58606 Y129.78253 Z73.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 625
G0 X138.87700 Y129.73700 Z73.80000 F20000.00000
G0 X120.34500 Y129.42300 Z73.80000 F20000.00000
G0 X120.34500 Y129.42300 Z73.60000 F20000.00000
G0 X120.34500 Y129.42300 Z73.40000 F20000.00000
; Layers: 626
G0 X120.34500 Y129.42300 Z73.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.45000 Y182.30299 Z73.40000 E1.74529 F2400.00000
G1 X101.01500 Y181.99100 Z73.40000 E0.60844 F2400.00000
G1 X101.91000 Y129.11099 Z73.40000 E1.74529 F2400.00000
G1 X103.46200 Y129.13699 Z73.40000 E0.05122 F2400.00000
G1 X120.34500 Y129.42300 Z73.40000 E0.55722 F2400.00000
G1 X120.29915 Y132.13206 Z73.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 627
G0 X120.34500 Y129.42300 Z73.80000 F20000.00000
G0 X138.97900 Y129.73801 Z73.80000 F20000.00000
G0 X138.97900 Y129.73801 Z73.60000 F20000.00000
; Layers: 628
G0 X138.97900 Y129.73801 Z73.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.42000 Y129.84700 Z73.60000 E0.21258 F2400.00000
G1 X155.48599 Y130.01801 Z73.60000 E0.33223 F2400.00000
G1 X154.59100 Y182.89700 Z73.60000 E1.74526 F2400.00000
G1 X138.08400 Y182.61800 Z73.60000 E0.54481 F2400.00000
G1 X138.97900 Y129.73801 Z73.60000 E1.74529 F2400.00000
G1 X141.68806 Y129.78385 Z73.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 629
G0 X138.97900 Y129.73801 Z74.00000 F20000.00000
G0 X120.24300 Y129.42101 Z74.00000 F20000.00000
G0 X120.24300 Y129.42101 Z73.80000 F20000.00000
G0 X120.24300 Y129.42101 Z73.60000 F20000.00000
; Layers: 630
G0 X120.24300 Y129.42101 Z73.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.34800 Y182.30099 Z73.60000 E1.74529 F2400.00000
G1 X100.90900 Y181.98900 Z73.60000 E0.60857 F2400.00000
G1 X101.80400 Y129.10899 Z73.60000 E1.74529 F2400.00000
G1 X103.48000 Y129.13800 Z73.60000 E0.05532 F2400.00000
G1 X120.24300 Y129.42101 Z73.60000 E0.55326 F2400.00000
G1 X120.19715 Y132.13006 Z73.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 631
G0 X120.24300 Y129.42101 Z74.00000 F20000.00000
G0 X139.08099 Y129.74001 Z74.00000 F20000.00000
G0 X139.08099 Y129.74001 Z73.80000 F20000.00000
; Layers: 632
G0 X139.08099 Y129.74001 Z73.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.59801 Y129.85001 Z73.80000 E0.21509 F2400.00000
G1 X155.59000 Y130.02000 Z73.80000 E0.32978 F2400.00000
G1 X154.69501 Y182.89900 Z73.80000 E1.74526 F2400.00000
G1 X138.18600 Y182.62000 Z73.80000 E0.54487 F2400.00000
G1 X139.08099 Y129.74001 Z73.80000 E1.74529 F2400.00000
G1 X141.79006 Y129.78573 Z73.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 633
G0 X139.08099 Y129.74001 Z74.20000 F20000.00000
G0 X120.14100 Y129.42000 Z74.20000 F20000.00000
G0 X120.14100 Y129.42000 Z74.00000 F20000.00000
G0 X120.14100 Y129.42000 Z73.80000 F20000.00000
; Layers: 634
G0 X120.14100 Y129.42000 Z73.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.24600 Y182.29900 Z73.80000 E1.74526 F2400.00000
G1 X100.80300 Y181.98700 Z73.80000 E0.60871 F2400.00000
G1 X101.69800 Y129.10800 Z73.80000 E1.74526 F2400.00000
G1 X103.49900 Y129.13800 Z73.80000 E0.05944 F2400.00000
G1 X120.14100 Y129.42000 Z73.80000 E0.54926 F2400.00000
G1 X120.09515 Y132.12906 Z73.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 635
G0 X120.14100 Y129.42000 Z74.20000 F20000.00000
G0 X139.18201 Y129.74200 Z74.20000 F20000.00000
G0 X139.18201 Y129.74200 Z74.00000 F20000.00000
; Layers: 636
G0 X139.18201 Y129.74200 Z74.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.77600 Y129.85300 Z74.00000 E0.21763 F2400.00000
G1 X155.69501 Y130.02100 Z74.00000 E0.32737 F2400.00000
G1 X154.80000 Y182.90100 Z74.00000 E1.74529 F2400.00000
G1 X138.28700 Y182.62100 Z74.00000 E0.54501 F2400.00000
G1 X139.18201 Y129.74200 Z74.00000 E1.74526 F2400.00000
G1 X141.89107 Y129.78760 Z74.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 637
G0 X139.18201 Y129.74200 Z74.40000 F20000.00000
G0 X120.03900 Y129.41800 Z74.40000 F20000.00000
G0 X120.03900 Y129.41800 Z74.20000 F20000.00000
G0 X120.03900 Y129.41800 Z74.00000 F20000.00000
; Layers: 638
G0 X120.03900 Y129.41800 Z74.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.14400 Y182.29700 Z74.00000 E1.74526 F2400.00000
G1 X100.69700 Y181.98500 Z74.00000 E0.60884 F2400.00000
G1 X101.59200 Y129.10600 Z74.00000 E1.74526 F2400.00000
G1 X103.51800 Y129.13800 Z74.00000 E0.06357 F2400.00000
G1 X120.03900 Y129.41800 Z74.00000 E0.54527 F2400.00000
G1 X119.99315 Y132.12706 Z74.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 639
G0 X120.03900 Y129.41800 Z74.40000 F20000.00000
G0 X139.28400 Y129.74400 Z74.40000 F20000.00000
G0 X139.28400 Y129.74400 Z74.20000 F20000.00000
; Layers: 640
G0 X139.28400 Y129.74400 Z74.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.95300 Y129.85600 Z74.20000 E0.22011 F2400.00000
G1 X155.80000 Y130.02299 Z74.20000 E0.32500 F2400.00000
G1 X154.90500 Y182.90300 Z74.20000 E1.74529 F2400.00000
G1 X138.38901 Y182.62300 Z74.20000 E0.54511 F2400.00000
G1 X139.28400 Y129.74400 Z74.20000 E1.74526 F2400.00000
G1 X141.99306 Y129.78950 Z74.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 641
G0 X139.28400 Y129.74400 Z74.60000 F20000.00000
G0 X119.93700 Y129.41600 Z74.60000 F20000.00000
G0 X119.93700 Y129.41600 Z74.40000 F20000.00000
G0 X119.93700 Y129.41600 Z74.20000 F20000.00000
; Layers: 642
G0 X119.93700 Y129.41600 Z74.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.04200 Y182.29601 Z74.20000 E1.74529 F2400.00000
G1 X100.59100 Y181.98399 Z74.20000 E0.60897 F2400.00000
G1 X101.48600 Y129.10400 Z74.20000 E1.74529 F2400.00000
G1 X103.53700 Y129.13901 Z74.20000 E0.06769 F2400.00000
G1 X119.93700 Y129.41600 Z74.20000 E0.54128 F2400.00000
G1 X119.89115 Y132.12506 Z74.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 643
G0 X119.93700 Y129.41600 Z74.60000 F20000.00000
G0 X139.38600 Y129.74500 Z74.60000 F20000.00000
G0 X139.38600 Y129.74500 Z74.40000 F20000.00000
; Layers: 644
G0 X139.38600 Y129.74500 Z74.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.13100 Y129.85899 Z74.40000 E0.22262 F2400.00000
G1 X155.90401 Y130.02499 Z74.40000 E0.32256 F2400.00000
G1 X155.00900 Y182.90401 Z74.40000 E1.74526 F2400.00000
G1 X138.49100 Y182.62500 Z74.40000 E0.54517 F2400.00000
G1 X139.38600 Y129.74500 Z74.40000 E1.74529 F2400.00000
G1 X142.09506 Y129.79078 Z74.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 645
G0 X139.38600 Y129.74500 Z74.80000 F20000.00000
G0 X119.83500 Y129.41400 Z74.80000 F20000.00000
G0 X119.83500 Y129.41400 Z74.60000 F20000.00000
G0 X119.83500 Y129.41400 Z74.40000 F20000.00000
; Layers: 646
G0 X119.83500 Y129.41400 Z74.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.94000 Y182.29401 Z74.40000 E1.74529 F2400.00000
G1 X100.48600 Y181.98199 Z74.40000 E0.60907 F2400.00000
G1 X101.38000 Y129.10201 Z74.40000 E1.74529 F2400.00000
G1 X103.55600 Y129.13901 Z74.40000 E0.07182 F2400.00000
G1 X119.83500 Y129.41400 Z74.40000 E0.53728 F2400.00000
G1 X119.78915 Y132.12306 Z74.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 647
G0 X119.83500 Y129.41400 Z74.80000 F20000.00000
G0 X139.48801 Y129.74699 Z74.80000 F20000.00000
G0 X139.48801 Y129.74699 Z74.60000 F20000.00000
; Layers: 648
G0 X139.48801 Y129.74699 Z74.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.30901 Y129.86200 Z74.60000 E0.22512 F2400.00000
G1 X156.00900 Y130.02699 Z74.60000 E0.32015 F2400.00000
G1 X155.11400 Y182.90601 Z74.60000 E1.74526 F2400.00000
G1 X138.59300 Y182.62700 Z74.60000 E0.54527 F2400.00000
G1 X139.48801 Y129.74699 Z74.60000 E1.74529 F2400.00000
G1 X142.19707 Y129.79267 Z74.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 649
G0 X139.48801 Y129.74699 Z75.00000 F20000.00000
G0 X119.73200 Y129.41299 Z75.00000 F20000.00000
G0 X119.73200 Y129.41299 Z74.80000 F20000.00000
G0 X119.73200 Y129.41299 Z74.60000 F20000.00000
; Layers: 650
G0 X119.73200 Y129.41299 Z74.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.83800 Y182.29201 Z74.60000 E1.74526 F2400.00000
G1 X100.38000 Y181.98000 Z74.60000 E0.60920 F2400.00000
G1 X101.27500 Y129.10001 Z74.60000 E1.74529 F2400.00000
G1 X103.57500 Y129.13901 Z74.60000 E0.07591 F2400.00000
G1 X119.73200 Y129.41299 Z74.60000 E0.53326 F2400.00000
G1 X119.68620 Y132.12205 Z74.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 651
G0 X119.73200 Y129.41299 Z75.00000 F20000.00000
G0 X139.58900 Y129.74899 Z75.00000 F20000.00000
G0 X139.58900 Y129.74899 Z74.80000 F20000.00000
; Layers: 652
G0 X139.58900 Y129.74899 Z74.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.48599 Y129.86501 Z74.80000 E0.22763 F2400.00000
G1 X156.11301 Y130.02800 Z74.80000 E0.31774 F2400.00000
G1 X155.21800 Y182.90800 Z74.80000 E1.74529 F2400.00000
G1 X138.69501 Y182.62801 Z74.80000 E0.54534 F2400.00000
G1 X139.58900 Y129.74899 Z74.80000 E1.74526 F2400.00000
G1 X142.29807 Y129.79456 Z74.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 653
G0 X139.58900 Y129.74899 Z75.20000 F20000.00000
G0 X119.63000 Y129.41100 Z75.20000 F20000.00000
G0 X119.63000 Y129.41100 Z75.00000 F20000.00000
G0 X119.63000 Y129.41100 Z74.80000 F20000.00000
; Layers: 654
G0 X119.63000 Y129.41100 Z74.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.73500 Y182.29100 Z74.80000 E1.74529 F2400.00000
G1 X100.27400 Y181.97800 Z74.80000 E0.60930 F2400.00000
G1 X101.16900 Y129.09900 Z74.80000 E1.74526 F2400.00000
G1 X103.59400 Y129.14000 Z74.80000 E0.08004 F2400.00000
G1 X119.63000 Y129.41100 Z74.80000 E0.52926 F2400.00000
G1 X119.58415 Y132.12005 Z74.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 655
G0 X119.63000 Y129.41100 Z75.20000 F20000.00000
G0 X139.69099 Y129.75000 Z75.20000 F20000.00000
G0 X139.69099 Y129.75000 Z75.00000 F20000.00000
; Layers: 656
G0 X139.69099 Y129.75000 Z75.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.66400 Y129.86800 Z75.00000 E0.23014 F2400.00000
G1 X156.21800 Y130.03000 Z75.00000 E0.31533 F2400.00000
G1 X155.32300 Y182.91000 Z75.00000 E1.74529 F2400.00000
G1 X138.79601 Y182.63000 Z75.00000 E0.54547 F2400.00000
G1 X139.69099 Y129.75000 Z75.00000 E1.74529 F2400.00000
G1 X142.40005 Y129.79584 Z75.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 657
G0 X139.69099 Y129.75000 Z75.40000 F20000.00000
G0 X119.52800 Y129.40900 Z75.40000 F20000.00000
G0 X119.52800 Y129.40900 Z75.20000 F20000.00000
G0 X119.52800 Y129.40900 Z75.00000 F20000.00000
; Layers: 658
G0 X119.52800 Y129.40900 Z75.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.63300 Y182.28900 Z75.00000 E1.74529 F2400.00000
G1 X100.16800 Y181.97600 Z75.00000 E0.60943 F2400.00000
G1 X101.06300 Y129.09700 Z75.00000 E1.74526 F2400.00000
G1 X103.61300 Y129.14000 Z75.00000 E0.08416 F2400.00000
G1 X119.52800 Y129.40900 Z75.00000 E0.52527 F2400.00000
G1 X119.48215 Y132.11806 Z75.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 659
G0 X119.52800 Y129.40900 Z75.40000 F20000.00000
G0 X139.79300 Y129.75200 Z75.40000 F20000.00000
G0 X139.79300 Y129.75200 Z75.20000 F20000.00000
; Layers: 660
G0 X139.79300 Y129.75200 Z75.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.84100 Y129.87100 Z75.20000 E0.23262 F2400.00000
G1 X156.32300 Y130.03200 Z75.20000 E0.31295 F2400.00000
G1 X155.42799 Y182.91200 Z75.20000 E1.74529 F2400.00000
G1 X138.89799 Y182.63200 Z75.20000 E0.54557 F2400.00000
G1 X139.79300 Y129.75200 Z75.20000 E1.74529 F2400.00000
G1 X142.50206 Y129.79774 Z75.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 661
G0 X139.79300 Y129.75200 Z75.60000 F20000.00000
G0 X119.42600 Y129.40800 Z75.60000 F20000.00000
G0 X119.42600 Y129.40800 Z75.40000 F20000.00000
G0 X119.42600 Y129.40800 Z75.20000 F20000.00000
; Layers: 662
G0 X119.42600 Y129.40800 Z75.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.53100 Y182.28700 Z75.20000 E1.74526 F2400.00000
G1 X100.06200 Y181.97501 Z75.20000 E0.60956 F2400.00000
G1 X100.95700 Y129.09500 Z75.20000 E1.74529 F2400.00000
G1 X103.63100 Y129.14000 Z75.20000 E0.08825 F2400.00000
G1 X119.42600 Y129.40800 Z75.20000 E0.52131 F2400.00000
G1 X119.38015 Y132.11706 Z75.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 663
G0 X119.42600 Y129.40800 Z75.60000 F20000.00000
G0 X139.89500 Y129.75400 Z75.60000 F20000.00000
G0 X139.89500 Y129.75400 Z75.40000 F20000.00000
; Layers: 664
G0 X139.89500 Y129.75400 Z75.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.01900 Y129.87500 Z75.40000 E0.23513 F2400.00000
G1 X156.42700 Y130.03400 Z75.40000 E0.31051 F2400.00000
G1 X155.53200 Y182.91299 Z75.40000 E1.74526 F2400.00000
G1 X139.00000 Y182.63400 Z75.40000 E0.54563 F2400.00000
G1 X139.89500 Y129.75400 Z75.40000 E1.74529 F2400.00000
G1 X142.60406 Y129.80001 Z75.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 665
G0 X139.89500 Y129.75400 Z75.80000 F20000.00000
G0 X119.32400 Y129.40601 Z75.80000 F20000.00000
G0 X119.32400 Y129.40601 Z75.60000 F20000.00000
G0 X119.32400 Y129.40601 Z75.40000 F20000.00000
; Layers: 666
G0 X119.32400 Y129.40601 Z75.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.42900 Y182.28500 Z75.40000 E1.74526 F2400.00000
G1 X99.95600 Y181.97301 Z75.40000 E0.60970 F2400.00000
G1 X100.85100 Y129.09300 Z75.40000 E1.74529 F2400.00000
G1 X103.65000 Y129.14101 Z75.40000 E0.09238 F2400.00000
G1 X119.32400 Y129.40601 Z75.40000 E0.51732 F2400.00000
G1 X119.27815 Y132.11507 Z75.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 667
G0 X119.32400 Y129.40601 Z75.80000 F20000.00000
G0 X139.99699 Y129.75600 Z75.80000 F20000.00000
G0 X139.99699 Y129.75600 Z75.60000 F20000.00000
; Layers: 668
G0 X139.99699 Y129.75600 Z75.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.19701 Y129.87801 Z75.60000 E0.23763 F2400.00000
G1 X156.53200 Y130.03500 Z75.60000 E0.30810 F2400.00000
G1 X155.63699 Y182.91499 Z75.60000 E1.74529 F2400.00000
G1 X139.10201 Y182.63499 Z75.60000 E0.54573 F2400.00000
G1 X139.99699 Y129.75600 Z75.60000 E1.74526 F2400.00000
G1 X142.70605 Y129.80190 Z75.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 669
G0 X139.99699 Y129.75600 Z76.00000 F20000.00000
G0 X119.22200 Y129.40401 Z76.00000 F20000.00000
G0 X119.22200 Y129.40401 Z75.80000 F20000.00000
G0 X119.22200 Y129.40401 Z75.60000 F20000.00000
; Layers: 670
G0 X119.22200 Y129.40401 Z75.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.32700 Y182.28400 Z75.60000 E1.74529 F2400.00000
G1 X99.85100 Y181.97099 Z75.60000 E0.60980 F2400.00000
G1 X100.74500 Y129.09100 Z75.60000 E1.74529 F2400.00000
G1 X103.66900 Y129.14101 Z75.60000 E0.09651 F2400.00000
G1 X119.22200 Y129.40401 Z75.60000 E0.51332 F2400.00000
G1 X119.17615 Y132.11307 Z75.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 671
G0 X119.22200 Y129.40401 Z76.00000 F20000.00000
G0 X140.09801 Y129.75700 Z76.00000 F20000.00000
G0 X140.09801 Y129.75700 Z75.80000 F20000.00000
; Layers: 672
G0 X140.09801 Y129.75700 Z75.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.37399 Y129.88100 Z75.80000 E0.24014 F2400.00000
G1 X156.63600 Y130.03700 Z75.80000 E0.30569 F2400.00000
G1 X155.74200 Y182.91701 Z75.80000 E1.74529 F2400.00000
G1 X139.20300 Y182.63699 Z75.80000 E0.54587 F2400.00000
G1 X140.09801 Y129.75700 Z75.80000 E1.74529 F2400.00000
G1 X142.80706 Y129.80317 Z75.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 673
G0 X140.09801 Y129.75700 Z76.20000 F20000.00000
G0 X119.12000 Y129.40199 Z76.20000 F20000.00000
G0 X119.12000 Y129.40199 Z76.00000 F20000.00000
G0 X119.12000 Y129.40199 Z75.80000 F20000.00000
; Layers: 674
G0 X119.12000 Y129.40199 Z75.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.22500 Y182.28200 Z75.80000 E1.74529 F2400.00000
G1 X99.74500 Y181.96899 Z75.80000 E0.60993 F2400.00000
G1 X100.64000 Y129.09000 Z75.80000 E1.74526 F2400.00000
G1 X103.68800 Y129.14101 Z75.80000 E0.10060 F2400.00000
G1 X119.12000 Y129.40199 Z75.80000 E0.50933 F2400.00000
G1 X119.07415 Y132.11105 Z75.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 675
G0 X119.12000 Y129.40199 Z76.20000 F20000.00000
G0 X140.20000 Y129.75900 Z76.20000 F20000.00000
G0 X140.20000 Y129.75900 Z76.00000 F20000.00000
; Layers: 676
G0 X140.20000 Y129.75900 Z76.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.55200 Y129.88400 Z76.00000 E0.24265 F2400.00000
G1 X156.74100 Y130.03900 Z76.00000 E0.30328 F2400.00000
G1 X155.84599 Y182.91901 Z76.00000 E1.74529 F2400.00000
G1 X139.30499 Y182.63901 Z76.00000 E0.54593 F2400.00000
G1 X140.20000 Y129.75900 Z76.00000 E1.74529 F2400.00000
G1 X142.90905 Y129.80506 Z76.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 677
G0 X140.20000 Y129.75900 Z76.40000 F20000.00000
G0 X119.01800 Y129.40100 Z76.40000 F20000.00000
G0 X119.01800 Y129.40100 Z76.20000 F20000.00000
G0 X119.01800 Y129.40100 Z76.00000 F20000.00000
; Layers: 678
G0 X119.01800 Y129.40100 Z76.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.12300 Y182.28000 Z76.00000 E1.74526 F2400.00000
G1 X99.63900 Y181.96700 Z76.00000 E0.61006 F2400.00000
G1 X100.53400 Y129.08800 Z76.00000 E1.74526 F2400.00000
G1 X103.70700 Y129.14200 Z76.00000 E0.10472 F2400.00000
G1 X119.01800 Y129.40100 Z76.00000 E0.50534 F2400.00000
G1 X118.97215 Y132.11006 Z76.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 679
G0 X119.01800 Y129.40100 Z76.40000 F20000.00000
G0 X140.30200 Y129.76100 Z76.40000 F20000.00000
G0 X140.30200 Y129.76100 Z76.20000 F20000.00000
; Layers: 680
G0 X140.30200 Y129.76100 Z76.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.73000 Y129.88699 Z76.20000 E0.24516 F2400.00000
G1 X156.84599 Y130.04100 Z76.20000 E0.30087 F2400.00000
G1 X155.95100 Y182.92000 Z76.20000 E1.74526 F2400.00000
G1 X139.40700 Y182.64000 Z76.20000 E0.54603 F2400.00000
G1 X140.30200 Y129.76100 Z76.20000 E1.74526 F2400.00000
G1 X143.01106 Y129.80695 Z76.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 681
G0 X140.30200 Y129.76100 Z76.60000 F20000.00000
G0 X118.91500 Y129.39900 Z76.60000 F20000.00000
G0 X118.91500 Y129.39900 Z76.40000 F20000.00000
G0 X118.91500 Y129.39900 Z76.20000 F20000.00000
; Layers: 682
G0 X118.91500 Y129.39900 Z76.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.02100 Y182.27800 Z76.20000 E1.74526 F2400.00000
G1 X99.53300 Y181.96600 Z76.20000 E0.61019 F2400.00000
G1 X100.42800 Y129.08600 Z76.20000 E1.74529 F2400.00000
G1 X103.72600 Y129.14200 Z76.20000 E0.10885 F2400.00000
G1 X118.91500 Y129.39900 Z76.20000 E0.50131 F2400.00000
G1 X118.86920 Y132.10806 Z76.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 683
G0 X118.91500 Y129.39900 Z76.60000 F20000.00000
G0 X140.40401 Y129.76300 Z76.60000 F20000.00000
G0 X140.40401 Y129.76300 Z76.40000 F20000.00000
; Layers: 684
G0 X140.40401 Y129.76300 Z76.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.90700 Y129.89000 Z76.40000 E0.24763 F2400.00000
G1 X156.95000 Y130.04300 Z76.40000 E0.29846 F2400.00000
G1 X156.05499 Y182.92200 Z76.40000 E1.74526 F2400.00000
G1 X139.50900 Y182.64200 Z76.40000 E0.54610 F2400.00000
G1 X140.40401 Y129.76300 Z76.40000 E1.74526 F2400.00000
G1 X143.11307 Y129.80886 Z76.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 685
G0 X140.40401 Y129.76300 Z76.80000 F20000.00000
G0 X118.81300 Y129.39700 Z76.80000 F20000.00000
G0 X118.81300 Y129.39700 Z76.60000 F20000.00000
G0 X118.81300 Y129.39700 Z76.40000 F20000.00000
; Layers: 686
G0 X118.81300 Y129.39700 Z76.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.91800 Y182.27699 Z76.40000 E1.74529 F2400.00000
G1 X99.42700 Y181.96400 Z76.40000 E0.61029 F2400.00000
G1 X100.32200 Y129.08400 Z76.40000 E1.74529 F2400.00000
G1 X103.74500 Y129.14200 Z76.40000 E0.11298 F2400.00000
G1 X118.81300 Y129.39700 Z76.40000 E0.49732 F2400.00000
G1 X118.76715 Y132.10606 Z76.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 687
G0 X118.81300 Y129.39700 Z76.80000 F20000.00000
G0 X140.50500 Y129.76401 Z76.80000 F20000.00000
G0 X140.50500 Y129.76401 Z76.60000 F20000.00000
; Layers: 688
G0 X140.50500 Y129.76401 Z76.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.08501 Y129.89301 Z76.60000 E0.25018 F2400.00000
G1 X157.05499 Y130.04401 Z76.60000 E0.29605 F2400.00000
G1 X156.16000 Y182.92400 Z76.60000 E1.74529 F2400.00000
G1 X139.61099 Y182.64400 Z76.60000 E0.54620 F2400.00000
G1 X140.50500 Y129.76401 Z76.60000 E1.74529 F2400.00000
G1 X143.21406 Y129.81011 Z76.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 689
G0 X140.50500 Y129.76401 Z77.00000 F20000.00000
G0 X118.71100 Y129.39500 Z77.00000 F20000.00000
G0 X118.71100 Y129.39500 Z76.80000 F20000.00000
G0 X118.71100 Y129.39500 Z76.60000 F20000.00000
; Layers: 690
G0 X118.71100 Y129.39500 Z76.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.81600 Y182.27499 Z76.60000 E1.74529 F2400.00000
G1 X99.32100 Y181.96201 Z76.60000 E0.61042 F2400.00000
G1 X100.21600 Y129.08200 Z76.60000 E1.74529 F2400.00000
G1 X103.76300 Y129.14200 Z76.60000 E0.11707 F2400.00000
G1 X118.71100 Y129.39500 Z76.60000 E0.49335 F2400.00000
G1 X118.66515 Y132.10406 Z76.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 691
G0 X118.71100 Y129.39500 Z77.00000 F20000.00000
G0 X140.60699 Y129.76601 Z77.00000 F20000.00000
G0 X140.60699 Y129.76601 Z76.80000 F20000.00000
; Layers: 692
G0 X140.60699 Y129.76601 Z76.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.26300 Y129.89600 Z76.80000 E0.25268 F2400.00000
G1 X157.16000 Y130.04601 Z76.80000 E0.29364 F2400.00000
G1 X156.26500 Y182.92599 Z76.80000 E1.74529 F2400.00000
G1 X139.71201 Y182.64600 Z76.80000 E0.54633 F2400.00000
G1 X140.60699 Y129.76601 Z76.80000 E1.74529 F2400.00000
G1 X143.31605 Y129.81200 Z76.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 693
G0 X140.60699 Y129.76601 Z77.20000 F20000.00000
G0 X118.60900 Y129.39400 Z77.20000 F20000.00000
G0 X118.60900 Y129.39400 Z77.00000 F20000.00000
G0 X118.60900 Y129.39400 Z76.80000 F20000.00000
; Layers: 694
G0 X118.60900 Y129.39400 Z76.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.71400 Y182.27299 Z76.80000 E1.74526 F2400.00000
G1 X99.21600 Y181.96001 Z76.80000 E0.61052 F2400.00000
G1 X100.11000 Y129.08099 Z76.80000 E1.74526 F2400.00000
G1 X103.78200 Y129.14301 Z76.80000 E0.12119 F2400.00000
G1 X118.60900 Y129.39400 Z76.80000 E0.48936 F2400.00000
G1 X118.56315 Y132.10306 Z76.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 695
G0 X118.60900 Y129.39400 Z77.20000 F20000.00000
G0 X140.70900 Y129.76801 Z77.20000 F20000.00000
G0 X140.70900 Y129.76801 Z77.00000 F20000.00000
; Layers: 696
G0 X140.70900 Y129.76801 Z77.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.44000 Y129.89900 Z77.00000 E0.25516 F2400.00000
G1 X157.26401 Y130.04800 Z77.00000 E0.29123 F2400.00000
G1 X156.36900 Y182.92700 Z77.00000 E1.74526 F2400.00000
G1 X139.81400 Y182.64700 Z77.00000 E0.54639 F2400.00000
G1 X140.70900 Y129.76801 Z77.00000 E1.74526 F2400.00000
G1 X143.41806 Y129.81391 Z77.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 697
G0 X140.70900 Y129.76801 Z77.40000 F20000.00000
G0 X118.50700 Y129.39200 Z77.40000 F20000.00000
G0 X118.50700 Y129.39200 Z77.20000 F20000.00000
G0 X118.50700 Y129.39200 Z77.00000 F20000.00000
; Layers: 698
G0 X118.50700 Y129.39200 Z77.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.61200 Y182.27200 Z77.00000 E1.74529 F2400.00000
G1 X99.11000 Y181.95799 Z77.00000 E0.61065 F2400.00000
G1 X100.00500 Y129.07899 Z77.00000 E1.74526 F2400.00000
G1 X103.80100 Y129.14301 Z77.00000 E0.12529 F2400.00000
G1 X118.50700 Y129.39200 Z77.00000 E0.48537 F2400.00000
G1 X118.46115 Y132.10106 Z77.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 699
G0 X118.50700 Y129.39200 Z77.40000 F20000.00000
G0 X140.81100 Y129.76900 Z77.40000 F20000.00000
G0 X140.81100 Y129.76900 Z77.20000 F20000.00000
; Layers: 700
G0 X140.81100 Y129.76900 Z77.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.61800 Y129.90199 Z77.20000 E0.25767 F2400.00000
G1 X157.36900 Y130.05000 Z77.20000 E0.28882 F2400.00000
G1 X156.47400 Y182.92900 Z77.20000 E1.74526 F2400.00000
G1 X139.91600 Y182.64900 Z77.20000 E0.54649 F2400.00000
G1 X140.81100 Y129.76900 Z77.20000 E1.74529 F2400.00000
G1 X143.52006 Y129.81515 Z77.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 701
G0 X140.81100 Y129.76900 Z77.60000 F20000.00000
G0 X118.40500 Y129.39000 Z77.60000 F20000.00000
G0 X118.40500 Y129.39000 Z77.40000 F20000.00000
G0 X118.40500 Y129.39000 Z77.20000 F20000.00000
; Layers: 702
G0 X118.40500 Y129.39000 Z77.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.51000 Y182.27000 Z77.20000 E1.74529 F2400.00000
G1 X99.00400 Y181.95700 Z77.20000 E0.61079 F2400.00000
G1 X99.89900 Y129.07700 Z77.20000 E1.74529 F2400.00000
G1 X103.82000 Y129.14301 Z77.20000 E0.12941 F2400.00000
G1 X118.40500 Y129.39000 Z77.20000 E0.48137 F2400.00000
G1 X118.35915 Y132.09906 Z77.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 703
G0 X118.40500 Y129.39000 Z77.60000 F20000.00000
G0 X140.91299 Y129.77100 Z77.60000 F20000.00000
G0 X140.91299 Y129.77100 Z77.40000 F20000.00000
; Layers: 704
G0 X140.91299 Y129.77100 Z77.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.79601 Y129.90500 Z77.40000 E0.26018 F2400.00000
G1 X157.47301 Y130.05099 Z77.40000 E0.28638 F2400.00000
G1 X156.57800 Y182.93100 Z77.40000 E1.74529 F2400.00000
G1 X140.01801 Y182.65100 Z77.40000 E0.54656 F2400.00000
G1 X140.91299 Y129.77100 Z77.40000 E1.74529 F2400.00000
G1 X143.62205 Y129.81705 Z77.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 705
G0 X140.91299 Y129.77100 Z77.80000 F20000.00000
G0 X118.30300 Y129.38901 Z77.80000 F20000.00000
G0 X118.30300 Y129.38901 Z77.60000 F20000.00000
G0 X118.30300 Y129.38901 Z77.40000 F20000.00000
; Layers: 706
G0 X118.30300 Y129.38901 Z77.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.40800 Y182.26801 Z77.40000 E1.74526 F2400.00000
G1 X98.89800 Y181.95500 Z77.40000 E0.61092 F2400.00000
G1 X99.79300 Y129.07500 Z77.40000 E1.74529 F2400.00000
G1 X103.83900 Y129.14400 Z77.40000 E0.13354 F2400.00000
G1 X118.30300 Y129.38901 Z77.40000 E0.47738 F2400.00000
G1 X118.25715 Y132.09807 Z77.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 707
G0 X118.30300 Y129.38901 Z77.80000 F20000.00000
G0 X141.01401 Y129.77299 Z77.80000 F20000.00000
G0 X141.01401 Y129.77299 Z77.60000 F20000.00000
; Layers: 708
G0 X141.01401 Y129.77299 Z77.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.97301 Y129.90800 Z77.60000 E0.26268 F2400.00000
G1 X157.57800 Y130.05299 Z77.60000 E0.28401 F2400.00000
G1 X156.68300 Y182.93300 Z77.60000 E1.74529 F2400.00000
G1 X140.11900 Y182.65199 Z77.60000 E0.54669 F2400.00000
G1 X141.01401 Y129.77299 Z77.60000 E1.74526 F2400.00000
G1 X143.72307 Y129.81895 Z77.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 709
G0 X141.01401 Y129.77299 Z78.00000 F20000.00000
G0 X118.20100 Y129.38699 Z78.00000 F20000.00000
G0 X118.20100 Y129.38699 Z77.80000 F20000.00000
G0 X118.20100 Y129.38699 Z77.60000 F20000.00000
; Layers: 710
G0 X118.20100 Y129.38699 Z77.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.30600 Y182.26601 Z77.60000 E1.74526 F2400.00000
G1 X98.79200 Y181.95300 Z77.60000 E0.61105 F2400.00000
G1 X99.68700 Y129.07300 Z77.60000 E1.74529 F2400.00000
G1 X103.85800 Y129.14400 Z77.60000 E0.13766 F2400.00000
G1 X118.20100 Y129.38699 Z77.60000 E0.47339 F2400.00000
G1 X118.15514 Y132.09605 Z77.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 711
G0 X118.20100 Y129.38699 Z78.00000 F20000.00000
G0 X141.11600 Y129.77499 Z78.00000 F20000.00000
G0 X141.11600 Y129.77499 Z77.80000 F20000.00000
; Layers: 712
G0 X141.11600 Y129.77499 Z77.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.15100 Y129.91100 Z77.80000 E0.26519 F2400.00000
G1 X157.68300 Y130.05499 Z77.80000 E0.28160 F2400.00000
G1 X156.78799 Y182.93500 Z77.80000 E1.74529 F2400.00000
G1 X140.22099 Y182.65401 Z77.80000 E0.54679 F2400.00000
G1 X141.11600 Y129.77499 Z77.80000 E1.74526 F2400.00000
G1 X143.82506 Y129.82085 Z77.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 713
G0 X141.11600 Y129.77499 Z78.20000 F20000.00000
G0 X118.09800 Y129.38499 Z78.20000 F20000.00000
G0 X118.09800 Y129.38499 Z78.00000 F20000.00000
G0 X118.09800 Y129.38499 Z77.80000 F20000.00000
; Layers: 714
G0 X118.09800 Y129.38499 Z77.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.20400 Y182.26500 Z77.80000 E1.74529 F2400.00000
G1 X98.68600 Y181.95100 Z77.80000 E0.61118 F2400.00000
G1 X99.58100 Y129.07201 Z77.80000 E1.74526 F2400.00000
G1 X103.87700 Y129.14400 Z77.80000 E0.14179 F2400.00000
G1 X118.09800 Y129.38499 Z77.80000 E0.46936 F2400.00000
G1 X118.05220 Y132.09405 Z77.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 715
G0 X118.09800 Y129.38499 Z78.20000 F20000.00000
G0 X141.21800 Y129.77600 Z78.20000 F20000.00000
G0 X141.21800 Y129.77600 Z78.00000 F20000.00000
; Layers: 716
G0 X141.21800 Y129.77600 Z78.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.32899 Y129.91400 Z78.00000 E0.26770 F2400.00000
G1 X157.78700 Y130.05701 Z78.00000 E0.27915 F2400.00000
G1 X156.89200 Y182.93600 Z78.00000 E1.74526 F2400.00000
G1 X140.32300 Y182.65601 Z78.00000 E0.54686 F2400.00000
G1 X141.21800 Y129.77600 Z78.00000 E1.74529 F2400.00000
G1 X143.92706 Y129.82209 Z78.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 717
G0 X141.21800 Y129.77600 Z78.40000 F20000.00000
G0 X117.99600 Y129.38300 Z78.40000 F20000.00000
G0 X117.99600 Y129.38300 Z78.20000 F20000.00000
G0 X117.99600 Y129.38300 Z78.00000 F20000.00000
; Layers: 718
G0 X117.99600 Y129.38300 Z78.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.10100 Y182.26300 Z78.00000 E1.74529 F2400.00000
G1 X98.58000 Y181.94901 Z78.00000 E0.61128 F2400.00000
G1 X99.47500 Y129.07001 Z78.00000 E1.74526 F2400.00000
G1 X103.89600 Y129.14500 Z78.00000 E0.14591 F2400.00000
G1 X117.99600 Y129.38300 Z78.00000 E0.46537 F2400.00000
G1 X117.95015 Y132.09206 Z78.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 719
G0 X117.99600 Y129.38300 Z78.40000 F20000.00000
G0 X141.32001 Y129.77800 Z78.40000 F20000.00000
G0 X141.32001 Y129.77800 Z78.20000 F20000.00000
; Layers: 720
G0 X141.32001 Y129.77800 Z78.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.50600 Y129.91701 Z78.20000 E0.27018 F2400.00000
G1 X157.89200 Y130.05901 Z78.20000 E0.27678 F2400.00000
G1 X156.99699 Y182.93800 Z78.20000 E1.74526 F2400.00000
G1 X140.42500 Y182.65800 Z78.20000 E0.54695 F2400.00000
G1 X141.32001 Y129.77800 Z78.20000 E1.74529 F2400.00000
G1 X144.02906 Y129.82400 Z78.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 721
G0 X141.32001 Y129.77800 Z78.60000 F20000.00000
G0 X117.89400 Y129.38200 Z78.60000 F20000.00000
G0 X117.89400 Y129.38200 Z78.40000 F20000.00000
G0 X117.89400 Y129.38200 Z78.20000 F20000.00000
; Layers: 722
G0 X117.89400 Y129.38200 Z78.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.99900 Y182.26100 Z78.20000 E1.74526 F2400.00000
G1 X98.47500 Y181.94800 Z78.20000 E0.61138 F2400.00000
G1 X99.37000 Y129.06799 Z78.20000 E1.74529 F2400.00000
G1 X103.91400 Y129.14500 Z78.20000 E0.14997 F2400.00000
G1 X117.89400 Y129.38200 Z78.20000 E0.46141 F2400.00000
G1 X117.84815 Y132.09106 Z78.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 723
G0 X117.89400 Y129.38200 Z78.60000 F20000.00000
G0 X141.42101 Y129.78000 Z78.60000 F20000.00000
G0 X141.42101 Y129.78000 Z78.40000 F20000.00000
; Layers: 724
G0 X141.42101 Y129.78000 Z78.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.68401 Y129.92000 Z78.40000 E0.27272 F2400.00000
G1 X157.99600 Y130.06000 Z78.40000 E0.27433 F2400.00000
G1 X157.10201 Y182.94000 Z78.40000 E1.74529 F2400.00000
G1 X140.52699 Y182.65900 Z78.40000 E0.54705 F2400.00000
G1 X141.42101 Y129.78000 Z78.40000 E1.74526 F2400.00000
G1 X144.13006 Y129.82590 Z78.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 725
G0 X141.42101 Y129.78000 Z78.80000 F20000.00000
G0 X117.79200 Y129.38000 Z78.80000 F20000.00000
G0 X117.79200 Y129.38000 Z78.60000 F20000.00000
G0 X117.79200 Y129.38000 Z78.40000 F20000.00000
; Layers: 726
G0 X117.79200 Y129.38000 Z78.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.89700 Y182.25900 Z78.40000 E1.74526 F2400.00000
G1 X98.36900 Y181.94600 Z78.40000 E0.61151 F2400.00000
G1 X99.26400 Y129.06599 Z78.40000 E1.74529 F2400.00000
G1 X103.93300 Y129.14500 Z78.40000 E0.15410 F2400.00000
G1 X117.79200 Y129.38000 Z78.40000 E0.45741 F2400.00000
G1 X117.74615 Y132.08906 Z78.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 727
G0 X117.79200 Y129.38000 Z78.80000 F20000.00000
G0 X141.52299 Y129.78101 Z78.80000 F20000.00000
G0 X141.52299 Y129.78101 Z78.60000 F20000.00000
; Layers: 728
G0 X141.52299 Y129.78101 Z78.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.86200 Y129.92300 Z78.60000 E0.27523 F2400.00000
G1 X158.10100 Y130.06200 Z78.60000 E0.27193 F2400.00000
G1 X157.20599 Y182.94200 Z78.60000 E1.74529 F2400.00000
G1 X140.62801 Y182.66100 Z78.60000 E0.54715 F2400.00000
G1 X141.52299 Y129.78101 Z78.60000 E1.74529 F2400.00000
G1 X144.23205 Y129.82714 Z78.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 729
G0 X141.52299 Y129.78101 Z79.00000 F20000.00000
G0 X117.69000 Y129.37801 Z79.00000 F20000.00000
G0 X117.69000 Y129.37801 Z78.80000 F20000.00000
G0 X117.69000 Y129.37801 Z78.60000 F20000.00000
; Layers: 730
G0 X117.69000 Y129.37801 Z78.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.79500 Y182.25800 Z78.60000 E1.74529 F2400.00000
G1 X98.26300 Y181.94400 Z78.60000 E0.61164 F2400.00000
G1 X99.15800 Y129.06500 Z78.60000 E1.74526 F2400.00000
G1 X103.95200 Y129.14600 Z78.60000 E0.15822 F2400.00000
G1 X117.69000 Y129.37801 Z78.60000 E0.45342 F2400.00000
G1 X117.64415 Y132.08707 Z78.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 731
G0 X117.69000 Y129.37801 Z79.00000 F20000.00000
G0 X141.62500 Y129.78300 Z79.00000 F20000.00000
G0 X141.62500 Y129.78300 Z78.80000 F20000.00000
; Layers: 732
G0 X141.62500 Y129.78300 Z78.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.03900 Y129.92599 Z78.80000 E0.27770 F2400.00000
G1 X158.20599 Y130.06400 Z78.80000 E0.26955 F2400.00000
G1 X157.31100 Y182.94299 Z78.80000 E1.74526 F2400.00000
G1 X140.73000 Y182.66299 Z78.80000 E0.54725 F2400.00000
G1 X141.62500 Y129.78300 Z78.80000 E1.74529 F2400.00000
G1 X144.33406 Y129.82904 Z78.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 733
G0 X141.62500 Y129.78300 Z79.20000 F20000.00000
G0 X117.58800 Y129.37601 Z79.20000 F20000.00000
G0 X117.58800 Y129.37601 Z79.00000 F20000.00000
G0 X117.58800 Y129.37601 Z78.80000 F20000.00000
; Layers: 734
G0 X117.58800 Y129.37601 Z78.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.69300 Y182.25600 Z78.80000 E1.74529 F2400.00000
G1 X98.15700 Y181.94200 Z78.80000 E0.61178 F2400.00000
G1 X99.05200 Y129.06300 Z78.80000 E1.74526 F2400.00000
G1 X103.97100 Y129.14600 Z78.80000 E0.16235 F2400.00000
G1 X117.58800 Y129.37601 Z78.80000 E0.44942 F2400.00000
G1 X117.54215 Y132.08507 Z78.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 735
G0 X117.58800 Y129.37601 Z79.20000 F20000.00000
G0 X141.72701 Y129.78500 Z79.20000 F20000.00000
G0 X141.72701 Y129.78500 Z79.00000 F20000.00000
; Layers: 736
G0 X141.72701 Y129.78500 Z79.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.13499 Y129.92700 Z79.00000 E0.27750 F2400.00000
G1 X158.31000 Y130.06599 Z79.00000 E0.26981 F2400.00000
G1 X157.41499 Y182.94501 Z79.00000 E1.74526 F2400.00000
G1 X140.83200 Y182.66499 Z79.00000 E0.54732 F2400.00000
G1 X141.72701 Y129.78500 Z79.00000 E1.74529 F2400.00000
G1 X144.43607 Y129.83076 Z79.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 737
G0 X141.72701 Y129.78500 Z79.40000 F20000.00000
G0 X117.48600 Y129.37500 Z79.40000 F20000.00000
G0 X117.48600 Y129.37500 Z79.20000 F20000.00000
G0 X117.48600 Y129.37500 Z79.00000 F20000.00000
; Layers: 738
G0 X117.48600 Y129.37500 Z79.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.59100 Y182.25400 Z79.00000 E1.74526 F2400.00000
G1 X98.05100 Y181.94099 Z79.00000 E0.61191 F2400.00000
G1 X98.94600 Y129.06100 Z79.00000 E1.74529 F2400.00000
G1 X103.99000 Y129.14600 Z79.00000 E0.16648 F2400.00000
G1 X117.48600 Y129.37500 Z79.00000 E0.44543 F2400.00000
G1 X117.44015 Y132.08406 Z79.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 739
G0 X117.48600 Y129.37500 Z79.40000 F20000.00000
G0 X141.82899 Y129.78700 Z79.40000 F20000.00000
G0 X141.82899 Y129.78700 Z79.20000 F20000.00000
; Layers: 740
G0 X141.82899 Y129.78700 Z79.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.16100 Y129.92799 Z79.20000 E0.27500 F2400.00000
G1 X158.41499 Y130.06700 Z79.20000 E0.27242 F2400.00000
G1 X157.52000 Y182.94701 Z79.20000 E1.74529 F2400.00000
G1 X140.93401 Y182.66600 Z79.20000 E0.54742 F2400.00000
G1 X141.82899 Y129.78700 Z79.20000 E1.74526 F2400.00000
G1 X144.53805 Y129.83284 Z79.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 741
G0 X141.82899 Y129.78700 Z79.60000 F20000.00000
G0 X117.38400 Y129.37300 Z79.60000 F20000.00000
G0 X117.38400 Y129.37300 Z79.40000 F20000.00000
G0 X117.38400 Y129.37300 Z79.20000 F20000.00000
; Layers: 742
G0 X117.38400 Y129.37300 Z79.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.48900 Y182.25301 Z79.20000 E1.74529 F2400.00000
G1 X97.94500 Y181.93900 Z79.20000 E0.61204 F2400.00000
G1 X98.84000 Y129.05901 Z79.20000 E1.74529 F2400.00000
G1 X104.00900 Y129.14700 Z79.20000 E0.17060 F2400.00000
G1 X117.38400 Y129.37300 Z79.20000 E0.44144 F2400.00000
G1 X117.33815 Y132.08206 Z79.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 743
G0 X117.38400 Y129.37300 Z79.60000 F20000.00000
G0 X141.92999 Y129.78799 Z79.60000 F20000.00000
G0 X141.92999 Y129.78799 Z79.40000 F20000.00000
; Layers: 744
G0 X141.92999 Y129.78799 Z79.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.18700 Y129.92799 Z79.40000 E0.27252 F2400.00000
G1 X158.52000 Y130.06900 Z79.40000 E0.27503 F2400.00000
G1 X157.62500 Y182.94901 Z79.40000 E1.74529 F2400.00000
G1 X141.03500 Y182.66800 Z79.40000 E0.54755 F2400.00000
G1 X141.92999 Y129.78799 Z79.40000 E1.74529 F2400.00000
G1 X144.63905 Y129.83393 Z79.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 745
G0 X141.92999 Y129.78799 Z79.80000 F20000.00000
G0 X117.28200 Y129.37100 Z79.80000 F20000.00000
G0 X117.28200 Y129.37100 Z79.60000 F20000.00000
G0 X117.28200 Y129.37100 Z79.40000 F20000.00000
; Layers: 746
G0 X117.28200 Y129.37100 Z79.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.38700 Y182.25101 Z79.40000 E1.74529 F2400.00000
G1 X97.84000 Y181.93700 Z79.40000 E0.61214 F2400.00000
G1 X98.73500 Y129.05701 Z79.40000 E1.74529 F2400.00000
G1 X104.02800 Y129.14700 Z79.40000 E0.17469 F2400.00000
G1 X117.28200 Y129.37100 Z79.40000 E0.43744 F2400.00000
G1 X117.23615 Y132.08006 Z79.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 747
G0 X117.28200 Y129.37100 Z79.80000 F20000.00000
G0 X142.03200 Y129.78999 Z79.80000 F20000.00000
G0 X142.03200 Y129.78999 Z79.60000 F20000.00000
; Layers: 748
G0 X142.03200 Y129.78999 Z79.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.21300 Y129.92900 Z79.60000 E0.27001 F2400.00000
G1 X158.62399 Y130.07100 Z79.60000 E0.27760 F2400.00000
G1 X157.72900 Y182.95000 Z79.60000 E1.74526 F2400.00000
G1 X141.13699 Y182.67000 Z79.60000 E0.54761 F2400.00000
G1 X142.03200 Y129.78999 Z79.60000 E1.74529 F2400.00000
G1 X144.74105 Y129.83602 Z79.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 749
G0 X142.03200 Y129.78999 Z80.00000 F20000.00000
G0 X117.18000 Y129.37000 Z80.00000 F20000.00000
G0 X117.18000 Y129.37000 Z79.80000 F20000.00000
G0 X117.18000 Y129.37000 Z79.60000 F20000.00000
; Layers: 750
G0 X117.18000 Y129.37000 Z79.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.28500 Y182.24899 Z79.60000 E1.74526 F2400.00000
G1 X97.73400 Y181.93500 Z79.60000 E0.61227 F2400.00000
G1 X98.62900 Y129.05600 Z79.60000 E1.74526 F2400.00000
G1 X104.04600 Y129.14700 Z79.60000 E0.17879 F2400.00000
G1 X117.18000 Y129.37000 Z79.60000 E0.43348 F2400.00000
G1 X117.13415 Y132.07905 Z79.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 751
G0 X117.18000 Y129.37000 Z80.00000 F20000.00000
G0 X142.13400 Y129.79201 Z80.00000 F20000.00000
G0 X142.13400 Y129.79201 Z79.80000 F20000.00000
; Layers: 752
G0 X142.13400 Y129.79201 Z79.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.23801 Y129.92900 Z79.80000 E0.26747 F2400.00000
G1 X158.72900 Y130.07300 Z79.80000 E0.28024 F2400.00000
G1 X157.83400 Y182.95200 Z79.80000 E1.74526 F2400.00000
G1 X141.23900 Y182.67101 Z79.80000 E0.54771 F2400.00000
G1 X142.13400 Y129.79201 Z79.80000 E1.74526 F2400.00000
G1 X144.84306 Y129.83780 Z79.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 753
G0 X142.13400 Y129.79201 Z80.20000 F20000.00000
G0 X117.07800 Y129.36800 Z80.20000 F20000.00000
G0 X117.07800 Y129.36800 Z80.00000 F20000.00000
G0 X117.07800 Y129.36800 Z79.80000 F20000.00000
; Layers: 754
G0 X117.07800 Y129.36800 Z79.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.18300 Y182.24699 Z79.80000 E1.74526 F2400.00000
G1 X97.62800 Y181.93300 Z79.80000 E0.61240 F2400.00000
G1 X98.52300 Y129.05400 Z79.80000 E1.74526 F2400.00000
G1 X104.06500 Y129.14799 Z79.80000 E0.18291 F2400.00000
G1 X117.07800 Y129.36800 Z79.80000 E0.42949 F2400.00000
G1 X117.03215 Y132.07706 Z79.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 755
G0 X117.07800 Y129.36800 Z80.20000 F20000.00000
G0 X142.23599 Y129.79401 Z80.20000 F20000.00000
G0 X142.23599 Y129.79401 Z80.00000 F20000.00000
; Layers: 756
G0 X142.23599 Y129.79401 Z80.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.26401 Y129.92900 Z80.00000 E0.26496 F2400.00000
G1 X158.83299 Y130.07401 Z80.00000 E0.28282 F2400.00000
G1 X157.93800 Y182.95399 Z80.00000 E1.74529 F2400.00000
G1 X141.34100 Y182.67300 Z80.00000 E0.54778 F2400.00000
G1 X142.23599 Y129.79401 Z80.00000 E1.74526 F2400.00000
G1 X144.94506 Y129.83956 Z80.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 757
G0 X142.23599 Y129.79401 Z80.40000 F20000.00000
G0 X116.97500 Y129.36600 Z80.40000 F20000.00000
G0 X116.97500 Y129.36600 Z80.20000 F20000.00000
G0 X116.97500 Y129.36600 Z80.00000 F20000.00000
; Layers: 758
G0 X116.97500 Y129.36600 Z80.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.08100 Y182.24600 Z80.00000 E1.74529 F2400.00000
G1 X97.52200 Y181.93201 Z80.00000 E0.61253 F2400.00000
G1 X98.41700 Y129.05200 Z80.00000 E1.74529 F2400.00000
G1 X104.08400 Y129.14799 Z80.00000 E0.18704 F2400.00000
G1 X116.97500 Y129.36600 Z80.00000 E0.42546 F2400.00000
G1 X116.92920 Y132.07506 Z80.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 759
G0 X116.97500 Y129.36600 Z80.40000 F20000.00000
G0 X142.33701 Y129.79500 Z80.40000 F20000.00000
G0 X142.33701 Y129.79500 Z80.20000 F20000.00000
; Layers: 760
G0 X142.33701 Y129.79500 Z80.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.28999 Y129.92999 Z80.20000 E0.26249 F2400.00000
G1 X158.93800 Y130.07600 Z80.20000 E0.28543 F2400.00000
G1 X158.04300 Y182.95599 Z80.20000 E1.74529 F2400.00000
G1 X141.44299 Y182.67500 Z80.20000 E0.54788 F2400.00000
G1 X142.33701 Y129.79500 Z80.20000 E1.74529 F2400.00000
G1 X145.04606 Y129.84098 Z80.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 761
G0 X142.33701 Y129.79500 Z80.60000 F20000.00000
G0 X116.87300 Y129.36400 Z80.60000 F20000.00000
G0 X116.87300 Y129.36400 Z80.40000 F20000.00000
G0 X116.87300 Y129.36400 Z80.20000 F20000.00000
; Layers: 762
G0 X116.87300 Y129.36400 Z80.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.97800 Y182.24400 Z80.20000 E1.74529 F2400.00000
G1 X97.41600 Y181.92999 Z80.20000 E0.61263 F2400.00000
G1 X98.31100 Y129.05000 Z80.20000 E1.74529 F2400.00000
G1 X104.10300 Y129.14799 Z80.20000 E0.19116 F2400.00000
G1 X116.87300 Y129.36400 Z80.20000 E0.42147 F2400.00000
G1 X116.82715 Y132.07306 Z80.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 763
G0 X116.87300 Y129.36400 Z80.60000 F20000.00000
G0 X142.43900 Y129.79700 Z80.60000 F20000.00000
G0 X142.43900 Y129.79700 Z80.40000 F20000.00000
; Layers: 764
G0 X142.43900 Y129.79700 Z80.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.31599 Y129.92999 Z80.40000 E0.25998 F2400.00000
G1 X159.04300 Y130.07800 Z80.40000 E0.28803 F2400.00000
G1 X158.14799 Y182.95799 Z80.40000 E1.74529 F2400.00000
G1 X141.54401 Y182.67700 Z80.40000 E0.54801 F2400.00000
G1 X142.43900 Y129.79700 Z80.40000 E1.74529 F2400.00000
G1 X145.14806 Y129.84274 Z80.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 765
G0 X142.43900 Y129.79700 Z80.80000 F20000.00000
G0 X116.77100 Y129.36301 Z80.80000 F20000.00000
G0 X116.77100 Y129.36301 Z80.60000 F20000.00000
G0 X116.77100 Y129.36301 Z80.40000 F20000.00000
; Layers: 766
G0 X116.77100 Y129.36301 Z80.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.87600 Y182.24200 Z80.40000 E1.74526 F2400.00000
G1 X97.31000 Y181.92799 Z80.40000 E0.61277 F2400.00000
G1 X98.20500 Y129.04800 Z80.40000 E1.74529 F2400.00000
G1 X104.12200 Y129.14900 Z80.40000 E0.19529 F2400.00000
G1 X116.77100 Y129.36301 Z80.40000 E0.41748 F2400.00000
G1 X116.72515 Y132.07207 Z80.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 767
G0 X116.77100 Y129.36301 Z80.80000 F20000.00000
G0 X142.54100 Y129.79900 Z80.80000 F20000.00000
G0 X142.54100 Y129.79900 Z80.60000 F20000.00000
; Layers: 768
G0 X142.54100 Y129.79900 Z80.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.34200 Y129.93100 Z80.60000 E0.25747 F2400.00000
G1 X159.14700 Y130.08000 Z80.60000 E0.29061 F2400.00000
G1 X158.25200 Y182.95900 Z80.60000 E1.74526 F2400.00000
G1 X141.64600 Y182.67799 Z80.60000 E0.54808 F2400.00000
G1 X142.54100 Y129.79900 Z80.60000 E1.74526 F2400.00000
G1 X145.25006 Y129.84484 Z80.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 769
G0 X142.54100 Y129.79900 Z81.00000 F20000.00000
G0 X116.66900 Y129.36099 Z81.00000 F20000.00000
G0 X116.66900 Y129.36099 Z80.80000 F20000.00000
G0 X116.66900 Y129.36099 Z80.60000 F20000.00000
; Layers: 770
G0 X116.66900 Y129.36099 Z80.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.77400 Y182.24001 Z80.60000 E1.74526 F2400.00000
G1 X97.20500 Y181.92599 Z80.60000 E0.61286 F2400.00000
G1 X98.10000 Y129.04700 Z80.60000 E1.74526 F2400.00000
G1 X104.14100 Y129.14900 Z80.60000 E0.19938 F2400.00000
G1 X116.66900 Y129.36099 Z80.60000 E0.41348 F2400.00000
G1 X116.62315 Y132.07005 Z80.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 771
G0 X116.66900 Y129.36099 Z81.00000 F20000.00000
G0 X142.64301 Y129.80000 Z81.00000 F20000.00000
G0 X142.64301 Y129.80000 Z80.80000 F20000.00000
; Layers: 772
G0 X142.64301 Y129.80000 Z80.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.36800 Y129.93100 Z80.80000 E0.25496 F2400.00000
G1 X159.25200 Y130.08200 Z80.80000 E0.29321 F2400.00000
G1 X158.35699 Y182.96100 Z80.80000 E1.74526 F2400.00000
G1 X141.74800 Y182.67999 Z80.80000 E0.54818 F2400.00000
G1 X142.64301 Y129.80000 Z80.80000 E1.74529 F2400.00000
G1 X145.35206 Y129.84594 Z80.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 773
G0 X142.64301 Y129.80000 Z81.20000 F20000.00000
G0 X116.56700 Y129.35899 Z81.20000 F20000.00000
G0 X116.56700 Y129.35899 Z81.00000 F20000.00000
G0 X116.56700 Y129.35899 Z80.80000 F20000.00000
; Layers: 774
G0 X116.56700 Y129.35899 Z80.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.67200 Y182.23900 Z80.80000 E1.74529 F2400.00000
G1 X97.09900 Y181.92400 Z80.80000 E0.61300 F2400.00000
G1 X97.99400 Y129.04500 Z80.80000 E1.74526 F2400.00000
G1 X104.16000 Y129.14900 Z80.80000 E0.20351 F2400.00000
G1 X116.56700 Y129.35899 Z80.80000 E0.40949 F2400.00000
G1 X116.52115 Y132.06805 Z80.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 775
G0 X116.56700 Y129.35899 Z81.20000 F20000.00000
G0 X142.74500 Y129.80200 Z81.20000 F20000.00000
G0 X142.74500 Y129.80200 Z81.00000 F20000.00000
; Layers: 776
G0 X142.74500 Y129.80200 Z81.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.39400 Y129.93201 Z81.00000 E0.25245 F2400.00000
G1 X159.35600 Y130.08299 Z81.00000 E0.29579 F2400.00000
G1 X158.46201 Y182.96300 Z81.00000 E1.74529 F2400.00000
G1 X141.85001 Y182.68201 Z81.00000 E0.54827 F2400.00000
G1 X142.74500 Y129.80200 Z81.00000 E1.74529 F2400.00000
G1 X145.45405 Y129.84805 Z81.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 777
G0 X142.74500 Y129.80200 Z81.40000 F20000.00000
G0 X116.46500 Y129.35699 Z81.40000 F20000.00000
G0 X116.46500 Y129.35699 Z81.20000 F20000.00000
G0 X116.46500 Y129.35699 Z81.00000 F20000.00000
; Layers: 778
G0 X116.46500 Y129.35699 Z81.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.57000 Y182.23700 Z81.00000 E1.74529 F2400.00000
G1 X96.99300 Y181.92300 Z81.00000 E0.61313 F2400.00000
G1 X97.88800 Y129.04300 Z81.00000 E1.74529 F2400.00000
G1 X104.17900 Y129.14900 Z81.00000 E0.20763 F2400.00000
G1 X116.46500 Y129.35699 Z81.00000 E0.40550 F2400.00000
G1 X116.41915 Y132.06605 Z81.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 779
G0 X116.46500 Y129.35699 Z81.40000 F20000.00000
G0 X142.84599 Y129.80400 Z81.40000 F20000.00000
G0 X142.84599 Y129.80400 Z81.20000 F20000.00000
; Layers: 780
G0 X142.84599 Y129.80400 Z81.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.41901 Y129.93201 Z81.20000 E0.24995 F2400.00000
G1 X159.46100 Y130.08501 Z81.20000 E0.29843 F2400.00000
G1 X158.56599 Y182.96500 Z81.20000 E1.74529 F2400.00000
G1 X141.95100 Y182.68300 Z81.20000 E0.54837 F2400.00000
G1 X142.84599 Y129.80400 Z81.20000 E1.74526 F2400.00000
G1 X145.55505 Y129.84979 Z81.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 781
G0 X142.84599 Y129.80400 Z81.60000 F20000.00000
G0 X116.36300 Y129.35600 Z81.60000 F20000.00000
G0 X116.36300 Y129.35600 Z81.40000 F20000.00000
G0 X116.36300 Y129.35600 Z81.20000 F20000.00000
; Layers: 782
G0 X116.36300 Y129.35600 Z81.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.46800 Y182.23500 Z81.20000 E1.74526 F2400.00000
G1 X96.88700 Y181.92101 Z81.20000 E0.61326 F2400.00000
G1 X97.78200 Y129.04100 Z81.20000 E1.74529 F2400.00000
G1 X104.19700 Y129.14999 Z81.20000 E0.21173 F2400.00000
G1 X116.36300 Y129.35600 Z81.20000 E0.40154 F2400.00000
G1 X116.31715 Y132.06506 Z81.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 783
G0 X116.36300 Y129.35600 Z81.60000 F20000.00000
G0 X142.94800 Y129.80600 Z81.60000 F20000.00000
G0 X142.94800 Y129.80600 Z81.40000 F20000.00000
; Layers: 784
G0 X142.94800 Y129.80600 Z81.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.44501 Y129.93201 Z81.40000 E0.24744 F2400.00000
G1 X159.56599 Y130.08701 Z81.40000 E0.30104 F2400.00000
G1 X158.67101 Y182.96600 Z81.40000 E1.74526 F2400.00000
G1 X142.05299 Y182.68500 Z81.40000 E0.54847 F2400.00000
G1 X142.94800 Y129.80600 Z81.40000 E1.74526 F2400.00000
G1 X145.65706 Y129.85153 Z81.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 785
G0 X142.94800 Y129.80600 Z81.80000 F20000.00000
G0 X116.26100 Y129.35400 Z81.80000 F20000.00000
G0 X116.26100 Y129.35400 Z81.60000 F20000.00000
G0 X116.26100 Y129.35400 Z81.40000 F20000.00000
; Layers: 786
G0 X116.26100 Y129.35400 Z81.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.36600 Y182.23399 Z81.40000 E1.74529 F2400.00000
G1 X96.78100 Y181.91901 Z81.40000 E0.61339 F2400.00000
G1 X97.67600 Y129.03900 Z81.40000 E1.74529 F2400.00000
G1 X104.21600 Y129.14999 Z81.40000 E0.21585 F2400.00000
G1 X116.26100 Y129.35400 Z81.40000 E0.39754 F2400.00000
G1 X116.21515 Y132.06306 Z81.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 787
G0 X116.26100 Y129.35400 Z81.80000 F20000.00000
G0 X143.05000 Y129.80701 Z81.80000 F20000.00000
G0 X143.05000 Y129.80701 Z81.60000 F20000.00000
; Layers: 788
G0 X143.05000 Y129.80701 Z81.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.47099 Y129.93300 Z81.60000 E0.24493 F2400.00000
G1 X159.67000 Y130.08900 Z81.60000 E0.30361 F2400.00000
G1 X158.77499 Y182.96800 Z81.60000 E1.74526 F2400.00000
G1 X142.15500 Y182.68700 Z81.60000 E0.54854 F2400.00000
G1 X143.05000 Y129.80701 Z81.60000 E1.74529 F2400.00000
G1 X145.75906 Y129.85300 Z81.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 789
G0 X143.05000 Y129.80701 Z82.00000 F20000.00000
G0 X116.15900 Y129.35201 Z82.00000 F20000.00000
G0 X116.15900 Y129.35201 Z81.80000 F20000.00000
G0 X116.15900 Y129.35201 Z81.60000 F20000.00000
; Layers: 790
G0 X116.15900 Y129.35201 Z81.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.26400 Y182.23199 Z81.60000 E1.74529 F2400.00000
G1 X96.67500 Y181.91701 Z81.60000 E0.61352 F2400.00000
G1 X97.57000 Y129.03799 Z81.60000 E1.74526 F2400.00000
G1 X104.23500 Y129.14999 Z81.60000 E0.21998 F2400.00000
G1 X116.15900 Y129.35201 Z81.60000 E0.39355 F2400.00000
G1 X116.11315 Y132.06106 Z81.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 791
G0 X116.15900 Y129.35201 Z82.00000 F20000.00000
G0 X143.15199 Y129.80901 Z82.00000 F20000.00000
G0 X143.15199 Y129.80901 Z81.80000 F20000.00000
; Layers: 792
G0 X143.15199 Y129.80901 Z81.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.49699 Y129.93300 Z81.80000 E0.24242 F2400.00000
G1 X159.77499 Y130.09000 Z81.80000 E0.30622 F2400.00000
G1 X158.88000 Y182.97000 Z81.80000 E1.74529 F2400.00000
G1 X142.25700 Y182.68900 Z81.80000 E0.54864 F2400.00000
G1 X143.15199 Y129.80901 Z81.80000 E1.74529 F2400.00000
G1 X145.86105 Y129.85474 Z81.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 793
G0 X143.15199 Y129.80901 Z82.20000 F20000.00000
G0 X116.05700 Y129.35100 Z82.20000 F20000.00000
G0 X116.05700 Y129.35100 Z82.00000 F20000.00000
G0 X116.05700 Y129.35100 Z81.80000 F20000.00000
; Layers: 794
G0 X116.05700 Y129.35100 Z81.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.16200 Y182.23000 Z81.80000 E1.74526 F2400.00000
G1 X96.57000 Y181.91499 Z81.80000 E0.61362 F2400.00000
G1 X97.46500 Y129.03600 Z81.80000 E1.74526 F2400.00000
G1 X104.25400 Y129.15100 Z81.80000 E0.22407 F2400.00000
G1 X116.05700 Y129.35100 Z81.80000 E0.38955 F2400.00000
G1 X116.01115 Y132.06006 Z81.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 795
G0 X116.05700 Y129.35100 Z82.20000 F20000.00000
G0 X143.25301 Y129.81100 Z82.20000 F20000.00000
G0 X143.25301 Y129.81100 Z82.00000 F20000.00000
; Layers: 796
G0 X143.25301 Y129.81100 Z82.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.52299 Y129.93401 Z82.00000 E0.23994 F2400.00000
G1 X159.88000 Y130.09200 Z82.00000 E0.30883 F2400.00000
G1 X158.98500 Y182.97200 Z82.00000 E1.74529 F2400.00000
G1 X142.35899 Y182.69000 Z82.00000 E0.54874 F2400.00000
G1 X143.25301 Y129.81100 Z82.00000 E1.74526 F2400.00000
G1 X145.96207 Y129.85684 Z82.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 797
G0 X143.25301 Y129.81100 Z82.40000 F20000.00000
G0 X115.95500 Y129.34900 Z82.40000 F20000.00000
G0 X115.95500 Y129.34900 Z82.20000 F20000.00000
G0 X115.95500 Y129.34900 Z82.00000 F20000.00000
; Layers: 798
G0 X115.95500 Y129.34900 Z82.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.06000 Y182.22800 Z82.00000 E1.74526 F2400.00000
G1 X96.46400 Y181.91400 Z82.00000 E0.61376 F2400.00000
G1 X97.35900 Y129.03400 Z82.00000 E1.74529 F2400.00000
G1 X104.27300 Y129.15100 Z82.00000 E0.22819 F2400.00000
G1 X115.95500 Y129.34900 Z82.00000 E0.38556 F2400.00000
G1 X115.90915 Y132.05806 Z82.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 799
G0 X115.95500 Y129.34900 Z82.40000 F20000.00000
G0 X143.35500 Y129.81200 Z82.40000 F20000.00000
G0 X143.35500 Y129.81200 Z82.20000 F20000.00000
; Layers: 800
G0 X143.35500 Y129.81200 Z82.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.54900 Y129.93401 Z82.20000 E0.23744 F2400.00000
G1 X159.98399 Y130.09399 Z82.20000 E0.31140 F2400.00000
G1 X159.08900 Y182.97301 Z82.20000 E1.74526 F2400.00000
G1 X142.46001 Y182.69200 Z82.20000 E0.54884 F2400.00000
G1 X143.35500 Y129.81200 Z82.20000 E1.74529 F2400.00000
G1 X146.06405 Y129.85794 Z82.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 801
G0 X143.35500 Y129.81200 Z82.60000 F20000.00000
G0 X115.85300 Y129.34700 Z82.60000 F20000.00000
G0 X115.85300 Y129.34700 Z82.40000 F20000.00000
G0 X115.85300 Y129.34700 Z82.20000 F20000.00000
; Layers: 802
G0 X115.85300 Y129.34700 Z82.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.95800 Y182.22701 Z82.20000 E1.74529 F2400.00000
G1 X96.35800 Y181.91200 Z82.20000 E0.61389 F2400.00000
G1 X97.25300 Y129.03200 Z82.20000 E1.74529 F2400.00000
G1 X104.29200 Y129.15100 Z82.20000 E0.23232 F2400.00000
G1 X115.85300 Y129.34700 Z82.20000 E0.38157 F2400.00000
G1 X115.80715 Y132.05606 Z82.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 803
G0 X115.85300 Y129.34700 Z82.60000 F20000.00000
G0 X143.45700 Y129.81400 Z82.60000 F20000.00000
G0 X143.45700 Y129.81400 Z82.40000 F20000.00000
; Layers: 804
G0 X143.45700 Y129.81400 Z82.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.57401 Y129.93500 Z82.40000 E0.23490 F2400.00000
G1 X160.08900 Y130.09599 Z82.40000 E0.31404 F2400.00000
G1 X159.19400 Y182.97501 Z82.40000 E1.74526 F2400.00000
G1 X142.56200 Y182.69400 Z82.40000 E0.54893 F2400.00000
G1 X143.45700 Y129.81400 Z82.40000 E1.74529 F2400.00000
G1 X146.16606 Y129.86005 Z82.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 805
G0 X143.45700 Y129.81400 Z82.80000 F20000.00000
G0 X115.75100 Y129.34500 Z82.80000 F20000.00000
G0 X115.75100 Y129.34500 Z82.60000 F20000.00000
G0 X115.75100 Y129.34500 Z82.40000 F20000.00000
; Layers: 806
G0 X115.75100 Y129.34500 Z82.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.85600 Y182.22501 Z82.40000 E1.74529 F2400.00000
G1 X96.25200 Y181.91000 Z82.40000 E0.61402 F2400.00000
G1 X97.14700 Y129.03101 Z82.40000 E1.74526 F2400.00000
G1 X104.31100 Y129.15199 Z82.40000 E0.23645 F2400.00000
G1 X115.75100 Y129.34500 Z82.40000 E0.37757 F2400.00000
G1 X115.70515 Y132.05406 Z82.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 807
G0 X115.75100 Y129.34500 Z82.80000 F20000.00000
G0 X143.55901 Y129.81599 Z82.80000 F20000.00000
G0 X143.55901 Y129.81599 Z82.60000 F20000.00000
; Layers: 808
G0 X143.55901 Y129.81599 Z82.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.60001 Y129.93500 Z82.60000 E0.23239 F2400.00000
G1 X160.19299 Y130.09700 Z82.60000 E0.31661 F2400.00000
G1 X159.29800 Y182.97701 Z82.60000 E1.74529 F2400.00000
G1 X142.66400 Y182.69600 Z82.60000 E0.54900 F2400.00000
G1 X143.55901 Y129.81599 Z82.60000 E1.74529 F2400.00000
G1 X146.26807 Y129.86178 Z82.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 809
G0 X143.55901 Y129.81599 Z83.00000 F20000.00000
G0 X115.64900 Y129.34399 Z83.00000 F20000.00000
G0 X115.64900 Y129.34399 Z82.80000 F20000.00000
G0 X115.64900 Y129.34399 Z82.60000 F20000.00000
; Layers: 810
G0 X115.64900 Y129.34399 Z82.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.75400 Y182.22301 Z82.60000 E1.74526 F2400.00000
G1 X96.14600 Y181.90800 Z82.60000 E0.61415 F2400.00000
G1 X97.04100 Y129.02901 Z82.60000 E1.74526 F2400.00000
G1 X104.32900 Y129.15199 Z82.60000 E0.24054 F2400.00000
G1 X115.64900 Y129.34399 Z82.60000 E0.37361 F2400.00000
G1 X115.60315 Y132.05305 Z82.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 811
G0 X115.64900 Y129.34399 Z83.00000 F20000.00000
G0 X143.66100 Y129.81799 Z83.00000 F20000.00000
G0 X143.66100 Y129.81799 Z82.80000 F20000.00000
; Layers: 812
G0 X143.66100 Y129.81799 Z82.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.62601 Y129.93600 Z82.80000 E0.22988 F2400.00000
G1 X160.29800 Y130.09900 Z82.80000 E0.31922 F2400.00000
G1 X159.40300 Y182.97900 Z82.80000 E1.74529 F2400.00000
G1 X142.76601 Y182.69701 Z82.80000 E0.54910 F2400.00000
G1 X143.66100 Y129.81799 Z82.80000 E1.74526 F2400.00000
G1 X146.37005 Y129.86389 Z82.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 813
G0 X143.66100 Y129.81799 Z83.20000 F20000.00000
G0 X115.54700 Y129.34200 Z83.20000 F20000.00000
G0 X115.54700 Y129.34200 Z83.00000 F20000.00000
G0 X115.54700 Y129.34200 Z82.80000 F20000.00000
; Layers: 814
G0 X115.54700 Y129.34200 Z82.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.65200 Y182.22099 Z82.80000 E1.74526 F2400.00000
G1 X96.04000 Y181.90601 Z82.80000 E0.61428 F2400.00000
G1 X96.93500 Y129.02699 Z82.80000 E1.74526 F2400.00000
G1 X104.34800 Y129.15199 Z82.80000 E0.24466 F2400.00000
G1 X115.54700 Y129.34200 Z82.80000 E0.36962 F2400.00000
G1 X115.50115 Y132.05105 Z82.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 815
G0 X115.54700 Y129.34200 Z83.20000 F20000.00000
G0 X143.76199 Y129.81900 Z83.20000 F20000.00000
G0 X143.76199 Y129.81900 Z83.00000 F20000.00000
; Layers: 816
G0 X143.76199 Y129.81900 Z83.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.65199 Y129.93600 Z83.00000 E0.22740 F2400.00000
G1 X160.40300 Y130.10100 Z83.00000 E0.32183 F2400.00000
G1 X159.50800 Y182.98100 Z83.00000 E1.74529 F2400.00000
G1 X142.86700 Y182.69901 Z83.00000 E0.54923 F2400.00000
G1 X143.76199 Y129.81900 Z83.00000 E1.74529 F2400.00000
G1 X146.47105 Y129.86500 Z83.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 817
G0 X143.76199 Y129.81900 Z83.40000 F20000.00000
G0 X115.44500 Y129.34000 Z83.40000 F20000.00000
G0 X115.44500 Y129.34000 Z83.20000 F20000.00000
G0 X115.44500 Y129.34000 Z83.00000 F20000.00000
; Layers: 818
G0 X115.44500 Y129.34000 Z83.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.55000 Y182.22000 Z83.00000 E1.74529 F2400.00000
G1 X95.93500 Y181.90500 Z83.00000 E0.61438 F2400.00000
G1 X96.83000 Y129.02499 Z83.00000 E1.74529 F2400.00000
G1 X104.36700 Y129.15300 Z83.00000 E0.24876 F2400.00000
G1 X115.44500 Y129.34000 Z83.00000 E0.36563 F2400.00000
G1 X115.39915 Y132.04906 Z83.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 819
G0 X115.44500 Y129.34000 Z83.40000 F20000.00000
G0 X143.86400 Y129.82100 Z83.40000 F20000.00000
G0 X143.86400 Y129.82100 Z83.20000 F20000.00000
; Layers: 820
G0 X143.86400 Y129.82100 Z83.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.67799 Y129.93600 Z83.20000 E0.22489 F2400.00000
G1 X160.50700 Y130.10300 Z83.20000 E0.32440 F2400.00000
G1 X159.61200 Y182.98199 Z83.20000 E1.74526 F2400.00000
G1 X142.96899 Y182.70100 Z83.20000 E0.54930 F2400.00000
G1 X143.86400 Y129.82100 Z83.20000 E1.74529 F2400.00000
G1 X146.57306 Y129.86672 Z83.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 821
G0 X143.86400 Y129.82100 Z83.60000 F20000.00000
G0 X115.34200 Y129.33800 Z83.60000 F20000.00000
G0 X115.34200 Y129.33800 Z83.40000 F20000.00000
G0 X115.34200 Y129.33800 Z83.20000 F20000.00000
; Layers: 822
G0 X115.34200 Y129.33800 Z83.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.44800 Y182.21800 Z83.20000 E1.74529 F2400.00000
G1 X95.82900 Y181.90300 Z83.20000 E0.61451 F2400.00000
G1 X96.72400 Y129.02299 Z83.20000 E1.74529 F2400.00000
G1 X104.38600 Y129.15300 Z83.20000 E0.25288 F2400.00000
G1 X115.34200 Y129.33800 Z83.20000 E0.36160 F2400.00000
G1 X115.29620 Y132.04706 Z83.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 823
G0 X115.34200 Y129.33800 Z83.60000 F20000.00000
G0 X143.96600 Y129.82300 Z83.60000 F20000.00000
G0 X143.96600 Y129.82300 Z83.40000 F20000.00000
; Layers: 824
G0 X143.96600 Y129.82300 Z83.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.70399 Y129.93700 Z83.40000 E0.22239 F2400.00000
G1 X160.61200 Y130.10500 Z83.40000 E0.32701 F2400.00000
G1 X159.71700 Y182.98399 Z83.40000 E1.74526 F2400.00000
G1 X143.07100 Y182.70200 Z83.40000 E0.54940 F2400.00000
G1 X143.96600 Y129.82300 Z83.40000 E1.74526 F2400.00000
G1 X146.67506 Y129.86883 Z83.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 825
G0 X143.96600 Y129.82300 Z83.80000 F20000.00000
G0 X115.24000 Y129.33701 Z83.80000 F20000.00000
G0 X115.24000 Y129.33701 Z83.60000 F20000.00000
G0 X115.24000 Y129.33701 Z83.40000 F20000.00000
; Layers: 826
G0 X115.24000 Y129.33701 Z83.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.34600 Y182.21600 Z83.40000 E1.74526 F2400.00000
G1 X95.72300 Y181.90100 Z83.40000 E0.61465 F2400.00000
G1 X96.61800 Y129.02200 Z83.40000 E1.74526 F2400.00000
G1 X104.40500 Y129.15300 Z83.40000 E0.25701 F2400.00000
G1 X115.24000 Y129.33701 Z83.40000 E0.35761 F2400.00000
G1 X115.19420 Y132.04607 Z83.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 827
G0 X115.24000 Y129.33701 Z83.80000 F20000.00000
G0 X144.06799 Y129.82500 Z83.80000 F20000.00000
G0 X144.06799 Y129.82500 Z83.60000 F20000.00000
; Layers: 828
G0 X144.06799 Y129.82500 Z83.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.73000 Y129.93700 Z83.60000 E0.21988 F2400.00000
G1 X160.71600 Y130.10600 Z83.60000 E0.32959 F2400.00000
G1 X159.82201 Y182.98599 Z83.60000 E1.74529 F2400.00000
G1 X143.17300 Y182.70399 Z83.60000 E0.54950 F2400.00000
G1 X144.06799 Y129.82500 Z83.60000 E1.74526 F2400.00000
G1 X146.77706 Y129.87054 Z83.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 829
G0 X144.06799 Y129.82500 Z84.00000 F20000.00000
G0 X115.13800 Y129.33501 Z84.00000 F20000.00000
G0 X115.13800 Y129.33501 Z83.80000 F20000.00000
G0 X115.13800 Y129.33501 Z83.60000 F20000.00000
; Layers: 830
G0 X115.13800 Y129.33501 Z83.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.24300 Y182.21500 Z83.60000 E1.74529 F2400.00000
G1 X95.61700 Y181.89900 Z83.60000 E0.61475 F2400.00000
G1 X96.51200 Y129.02000 Z83.60000 E1.74526 F2400.00000
G1 X104.42400 Y129.15401 Z83.60000 E0.26113 F2400.00000
G1 X115.13800 Y129.33501 Z83.60000 E0.35361 F2400.00000
G1 X115.09215 Y132.04407 Z83.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 831
G0 X115.13800 Y129.33501 Z84.00000 F20000.00000
G0 X144.16901 Y129.82600 Z84.00000 F20000.00000
G0 X144.16901 Y129.82600 Z83.80000 F20000.00000
; Layers: 832
G0 X144.16901 Y129.82600 Z83.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.75500 Y129.93800 Z83.80000 E0.21737 F2400.00000
G1 X160.82100 Y130.10800 Z83.80000 E0.33223 F2400.00000
G1 X159.92599 Y182.98801 Z83.80000 E1.74529 F2400.00000
G1 X143.27499 Y182.70599 Z83.80000 E0.54956 F2400.00000
G1 X144.16901 Y129.82600 Z83.80000 E1.74529 F2400.00000
G1 X146.87806 Y129.87207 Z83.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 833
G0 X144.16901 Y129.82600 Z84.20000 F20000.00000
G0 X115.03600 Y129.33299 Z84.20000 F20000.00000
G0 X115.03600 Y129.33299 Z84.00000 F20000.00000
G0 X115.03600 Y129.33299 Z83.80000 F20000.00000
; Layers: 834
G0 X115.03600 Y129.33299 Z83.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.14100 Y182.21300 Z83.80000 E1.74529 F2400.00000
G1 X95.51100 Y181.89799 Z83.80000 E0.61488 F2400.00000
G1 X96.40600 Y129.01801 Z83.80000 E1.74529 F2400.00000
G1 X104.44300 Y129.15401 Z83.80000 E0.26526 F2400.00000
G1 X115.03600 Y129.33299 Z83.80000 E0.34962 F2400.00000
G1 X114.99015 Y132.04205 Z83.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 835
G0 X115.03600 Y129.33299 Z84.20000 F20000.00000
G0 X144.27100 Y129.82800 Z84.20000 F20000.00000
G0 X144.27100 Y129.82800 Z84.00000 F20000.00000
; Layers: 836
G0 X144.27100 Y129.82800 Z84.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.78101 Y129.93800 Z84.00000 E0.21486 F2400.00000
G1 X160.92599 Y130.11000 Z84.00000 E0.33483 F2400.00000
G1 X160.03101 Y182.98900 Z84.00000 E1.74526 F2400.00000
G1 X143.37601 Y182.70799 Z84.00000 E0.54969 F2400.00000
G1 X144.27100 Y129.82800 Z84.00000 E1.74529 F2400.00000
G1 X146.98006 Y129.87378 Z84.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 837
G0 X144.27100 Y129.82800 Z84.40000 F20000.00000
G0 X114.93400 Y129.33200 Z84.40000 F20000.00000
G0 X114.93400 Y129.33200 Z84.20000 F20000.00000
G0 X114.93400 Y129.33200 Z84.00000 F20000.00000
; Layers: 838
G0 X114.93400 Y129.33200 Z84.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.03900 Y182.21100 Z84.00000 E1.74526 F2400.00000
G1 X95.40500 Y181.89600 Z84.00000 E0.61501 F2400.00000
G1 X96.30000 Y129.01601 Z84.00000 E1.74529 F2400.00000
G1 X104.46200 Y129.15401 Z84.00000 E0.26938 F2400.00000
G1 X114.93400 Y129.33200 Z84.00000 E0.34563 F2400.00000
G1 X114.88815 Y132.04106 Z84.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 839
G0 X114.93400 Y129.33200 Z84.40000 F20000.00000
G0 X144.37300 Y129.83000 Z84.40000 F20000.00000
G0 X144.37300 Y129.83000 Z84.20000 F20000.00000
; Layers: 840
G0 X144.37300 Y129.83000 Z84.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.80701 Y129.93900 Z84.20000 E0.21235 F2400.00000
G1 X161.03000 Y130.11200 Z84.20000 E0.33741 F2400.00000
G1 X160.13499 Y182.99100 Z84.20000 E1.74526 F2400.00000
G1 X143.47800 Y182.70900 Z84.20000 E0.54976 F2400.00000
G1 X144.37300 Y129.83000 Z84.20000 E1.74526 F2400.00000
G1 X147.08206 Y129.87589 Z84.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 841
G0 X144.37300 Y129.83000 Z84.60000 F20000.00000
G0 X114.83200 Y129.33000 Z84.60000 F20000.00000
G0 X114.83200 Y129.33000 Z84.40000 F20000.00000
G0 X114.83200 Y129.33000 Z84.20000 F20000.00000
; Layers: 842
G0 X114.83200 Y129.33000 Z84.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.93700 Y182.20900 Z84.20000 E1.74526 F2400.00000
G1 X95.30000 Y181.89400 Z84.20000 E0.61511 F2400.00000
G1 X96.19400 Y129.01401 Z84.20000 E1.74529 F2400.00000
G1 X104.48000 Y129.15500 Z84.20000 E0.27348 F2400.00000
G1 X114.83200 Y129.33000 Z84.20000 E0.34166 F2400.00000
G1 X114.78615 Y132.03906 Z84.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 843
G0 X114.83200 Y129.33000 Z84.60000 F20000.00000
G0 X144.47501 Y129.83099 Z84.60000 F20000.00000
G0 X144.47501 Y129.83099 Z84.40000 F20000.00000
; Layers: 844
G0 X144.47501 Y129.83099 Z84.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.83299 Y129.93900 Z84.40000 E0.20984 F2400.00000
G1 X161.13499 Y130.11301 Z84.40000 E0.34001 F2400.00000
G1 X160.24001 Y182.99300 Z84.40000 E1.74529 F2400.00000
G1 X143.58000 Y182.71100 Z84.40000 E0.54986 F2400.00000
G1 X144.47501 Y129.83099 Z84.40000 E1.74529 F2400.00000
G1 X147.18406 Y129.87701 Z84.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 845
G0 X144.47501 Y129.83099 Z84.80000 F20000.00000
G0 X114.73000 Y129.32800 Z84.80000 F20000.00000
G0 X114.73000 Y129.32800 Z84.60000 F20000.00000
G0 X114.73000 Y129.32800 Z84.40000 F20000.00000
; Layers: 846
G0 X114.73000 Y129.32800 Z84.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.83500 Y182.20799 Z84.40000 E1.74529 F2400.00000
G1 X95.19400 Y181.89200 Z84.40000 E0.61524 F2400.00000
G1 X96.08900 Y129.01300 Z84.40000 E1.74526 F2400.00000
G1 X104.49900 Y129.15500 Z84.40000 E0.27757 F2400.00000
G1 X114.73000 Y129.32800 Z84.40000 E0.33767 F2400.00000
G1 X114.68415 Y132.03706 Z84.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 847
G0 X114.73000 Y129.32800 Z84.80000 F20000.00000
G0 X144.57700 Y129.83299 Z84.80000 F20000.00000
G0 X144.57700 Y129.83299 Z84.60000 F20000.00000
; Layers: 848
G0 X144.57700 Y129.83299 Z84.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.85899 Y129.93900 Z84.60000 E0.20734 F2400.00000
G1 X161.24001 Y130.11501 Z84.60000 E0.34262 F2400.00000
G1 X160.34500 Y182.99500 Z84.60000 E1.74529 F2400.00000
G1 X143.68201 Y182.71300 Z84.60000 E0.54996 F2400.00000
G1 X144.57700 Y129.83299 Z84.60000 E1.74529 F2400.00000
G1 X147.28606 Y129.87871 Z84.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 849
G0 X144.57700 Y129.83299 Z85.00000 F20000.00000
G0 X114.62800 Y129.32600 Z85.00000 F20000.00000
G0 X114.62800 Y129.32600 Z84.80000 F20000.00000
G0 X114.62800 Y129.32600 Z84.60000 F20000.00000
; Layers: 850
G0 X114.62800 Y129.32600 Z84.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.73300 Y182.20599 Z84.60000 E1.74529 F2400.00000
G1 X95.08800 Y181.89000 Z84.60000 E0.61537 F2400.00000
G1 X95.98300 Y129.01100 Z84.60000 E1.74526 F2400.00000
G1 X104.51800 Y129.15500 Z84.60000 E0.28169 F2400.00000
G1 X114.62800 Y129.32600 Z84.60000 E0.33368 F2400.00000
G1 X114.58215 Y132.03506 Z84.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 851
G0 X114.62800 Y129.32600 Z85.00000 F20000.00000
G0 X144.67799 Y129.83501 Z85.00000 F20000.00000
G0 X144.67799 Y129.83501 Z84.80000 F20000.00000
; Layers: 852
G0 X144.67799 Y129.83501 Z84.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.88499 Y129.94000 Z84.80000 E0.20486 F2400.00000
G1 X161.34399 Y130.11700 Z84.80000 E0.34520 F2400.00000
G1 X160.44901 Y182.99699 Z84.80000 E1.74529 F2400.00000
G1 X143.78300 Y182.71400 Z84.80000 E0.55006 F2400.00000
G1 X144.67799 Y129.83501 Z84.80000 E1.74526 F2400.00000
G1 X147.38705 Y129.88083 Z84.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 853
G0 X144.67799 Y129.83501 Z85.20000 F20000.00000
G0 X114.52600 Y129.32500 Z85.20000 F20000.00000
G0 X114.52600 Y129.32500 Z85.00000 F20000.00000
G0 X114.52600 Y129.32500 Z84.80000 F20000.00000
; Layers: 854
G0 X114.52600 Y129.32500 Z84.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.63100 Y182.20399 Z84.80000 E1.74526 F2400.00000
G1 X94.98200 Y181.88901 Z84.80000 E0.61550 F2400.00000
G1 X95.87700 Y129.00900 Z84.80000 E1.74529 F2400.00000
G1 X104.53700 Y129.15601 Z84.80000 E0.28582 F2400.00000
G1 X114.52600 Y129.32500 Z84.80000 E0.32968 F2400.00000
G1 X114.48015 Y132.03406 Z84.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 855
G0 X114.52600 Y129.32500 Z85.20000 F20000.00000
G0 X144.78000 Y129.83701 Z85.20000 F20000.00000
G0 X144.78000 Y129.83701 Z85.00000 F20000.00000
; Layers: 856
G0 X144.78000 Y129.83701 Z85.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.91000 Y129.94000 Z85.00000 E0.20232 F2400.00000
G1 X161.44901 Y130.11900 Z85.00000 E0.34784 F2400.00000
G1 X160.55400 Y182.99800 Z85.00000 E1.74526 F2400.00000
G1 X143.88499 Y182.71600 Z85.00000 E0.55016 F2400.00000
G1 X144.78000 Y129.83701 Z85.00000 E1.74526 F2400.00000
G1 X147.48906 Y129.88252 Z85.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 857
G0 X144.78000 Y129.83701 Z85.40000 F20000.00000
G0 X114.42400 Y129.32300 Z85.40000 F20000.00000
G0 X114.42400 Y129.32300 Z85.20000 F20000.00000
G0 X114.42400 Y129.32300 Z85.00000 F20000.00000
; Layers: 858
G0 X114.42400 Y129.32300 Z85.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.52900 Y182.20200 Z85.00000 E1.74526 F2400.00000
G1 X94.87600 Y181.88699 Z85.00000 E0.61564 F2400.00000
G1 X95.77100 Y129.00700 Z85.00000 E1.74529 F2400.00000
G1 X104.55600 Y129.15601 Z85.00000 E0.28995 F2400.00000
G1 X114.42400 Y129.32300 Z85.00000 E0.32569 F2400.00000
G1 X114.37815 Y132.03206 Z85.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 859
G0 X114.42400 Y129.32300 Z85.40000 F20000.00000
G0 X144.88200 Y129.83800 Z85.40000 F20000.00000
G0 X144.88200 Y129.83800 Z85.20000 F20000.00000
; Layers: 860
G0 X144.88200 Y129.83800 Z85.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.93600 Y129.94099 Z85.20000 E0.19981 F2400.00000
G1 X161.55299 Y130.12000 Z85.20000 E0.35041 F2400.00000
G1 X160.65800 Y183.00000 Z85.20000 E1.74529 F2400.00000
G1 X143.98700 Y182.71800 Z85.20000 E0.55022 F2400.00000
G1 X144.88200 Y129.83800 Z85.20000 E1.74529 F2400.00000
G1 X147.59106 Y129.88409 Z85.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 861
G0 X144.88200 Y129.83800 Z85.60000 F20000.00000
G0 X114.32200 Y129.32100 Z85.60000 F20000.00000
G0 X114.32200 Y129.32100 Z85.40000 F20000.00000
G0 X114.32200 Y129.32100 Z85.20000 F20000.00000
; Layers: 862
G0 X114.32200 Y129.32100 Z85.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.42700 Y182.20100 Z85.20000 E1.74529 F2400.00000
G1 X94.77000 Y181.88499 Z85.20000 E0.61577 F2400.00000
G1 X95.66500 Y129.00500 Z85.20000 E1.74529 F2400.00000
G1 X104.57500 Y129.15601 Z85.20000 E0.29407 F2400.00000
G1 X114.32200 Y129.32100 Z85.20000 E0.32170 F2400.00000
G1 X114.27615 Y132.03006 Z85.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 863
G0 X114.32200 Y129.32100 Z85.60000 F20000.00000
G0 X144.98399 Y129.84000 Z85.60000 F20000.00000
G0 X144.98399 Y129.84000 Z85.40000 F20000.00000
; Layers: 864
G0 X144.98399 Y129.84000 Z85.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.96201 Y129.94099 Z85.40000 E0.19730 F2400.00000
G1 X161.65800 Y130.12199 Z85.40000 E0.35302 F2400.00000
G1 X160.76300 Y183.00200 Z85.40000 E1.74529 F2400.00000
G1 X144.08900 Y182.72000 Z85.40000 E0.55032 F2400.00000
G1 X144.98399 Y129.84000 Z85.40000 E1.74529 F2400.00000
G1 X147.69305 Y129.88577 Z85.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 865
G0 X144.98399 Y129.84000 Z85.80000 F20000.00000
G0 X114.22000 Y129.31900 Z85.80000 F20000.00000
G0 X114.22000 Y129.31900 Z85.60000 F20000.00000
G0 X114.22000 Y129.31900 Z85.40000 F20000.00000
; Layers: 866
G0 X114.22000 Y129.31900 Z85.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.32500 Y182.19901 Z85.40000 E1.74529 F2400.00000
G1 X94.66500 Y181.88300 Z85.40000 E0.61587 F2400.00000
G1 X95.55900 Y129.00400 Z85.40000 E1.74526 F2400.00000
G1 X104.59400 Y129.15700 Z85.40000 E0.29820 F2400.00000
G1 X114.22000 Y129.31900 Z85.40000 E0.31770 F2400.00000
G1 X114.17415 Y132.02806 Z85.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 867
G0 X114.22000 Y129.31900 Z85.80000 F20000.00000
G0 X145.08501 Y129.84200 Z85.80000 F20000.00000
G0 X145.08501 Y129.84200 Z85.60000 F20000.00000
; Layers: 868
G0 X145.08501 Y129.84200 Z85.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.98801 Y129.94200 Z85.60000 E0.19483 F2400.00000
G1 X161.76300 Y130.12399 Z85.60000 E0.35563 F2400.00000
G1 X160.86800 Y183.00400 Z85.60000 E1.74529 F2400.00000
G1 X144.19099 Y182.72099 Z85.60000 E0.55042 F2400.00000
G1 X145.08501 Y129.84200 Z85.60000 E1.74526 F2400.00000
G1 X147.79407 Y129.88789 Z85.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 869
G0 X145.08501 Y129.84200 Z86.00000 F20000.00000
G0 X114.11800 Y129.31799 Z86.00000 F20000.00000
G0 X114.11800 Y129.31799 Z85.80000 F20000.00000
G0 X114.11800 Y129.31799 Z85.60000 F20000.00000
; Layers: 870
G0 X114.11800 Y129.31799 Z85.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.22300 Y182.19701 Z85.60000 E1.74526 F2400.00000
G1 X94.55900 Y181.88100 Z85.60000 E0.61600 F2400.00000
G1 X95.45400 Y129.00200 Z85.60000 E1.74526 F2400.00000
G1 X104.61200 Y129.15700 Z85.60000 E0.30226 F2400.00000
G1 X114.11800 Y129.31799 Z85.60000 E0.31374 F2400.00000
G1 X114.07214 Y132.02705 Z85.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 871
G0 X114.11800 Y129.31799 Z86.00000 F20000.00000
G0 X145.18700 Y129.84300 Z86.00000 F20000.00000
G0 X145.18700 Y129.84300 Z85.80000 F20000.00000
; Layers: 872
G0 X145.18700 Y129.84300 Z85.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.01401 Y129.94200 Z85.80000 E0.19232 F2400.00000
G1 X161.86700 Y130.12601 Z85.80000 E0.35820 F2400.00000
G1 X160.97200 Y183.00500 Z85.80000 E1.74526 F2400.00000
G1 X144.29201 Y182.72301 Z85.80000 E0.55052 F2400.00000
G1 X145.18700 Y129.84300 Z85.80000 E1.74529 F2400.00000
G1 X147.89605 Y129.88903 Z85.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 873
G0 X145.18700 Y129.84300 Z86.20000 F20000.00000
G0 X114.01600 Y129.31599 Z86.20000 F20000.00000
G0 X114.01600 Y129.31599 Z86.00000 F20000.00000
G0 X114.01600 Y129.31599 Z85.80000 F20000.00000
; Layers: 874
G0 X114.01600 Y129.31599 Z85.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.12100 Y182.19600 Z85.80000 E1.74529 F2400.00000
G1 X94.45300 Y181.88000 Z85.80000 E0.61613 F2400.00000
G1 X95.34800 Y129.00000 Z85.80000 E1.74529 F2400.00000
G1 X104.63100 Y129.15700 Z85.80000 E0.30638 F2400.00000
G1 X114.01600 Y129.31599 Z85.80000 E0.30975 F2400.00000
G1 X113.97015 Y132.02505 Z85.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 875
G0 X114.01600 Y129.31599 Z86.20000 F20000.00000
G0 X145.28900 Y129.84500 Z86.20000 F20000.00000
G0 X145.28900 Y129.84500 Z86.00000 F20000.00000
; Layers: 876
G0 X145.28900 Y129.84500 Z86.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.03999 Y129.94299 Z86.00000 E0.18981 F2400.00000
G1 X161.97200 Y130.12801 Z86.00000 E0.36081 F2400.00000
G1 X161.07700 Y183.00700 Z86.00000 E1.74526 F2400.00000
G1 X144.39400 Y182.72501 Z86.00000 E0.55062 F2400.00000
G1 X145.28900 Y129.84500 Z86.00000 E1.74529 F2400.00000
G1 X147.99806 Y129.89116 Z86.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 877
G0 X145.28900 Y129.84500 Z86.40000 F20000.00000
G0 X113.91400 Y129.31400 Z86.40000 F20000.00000
G0 X113.91400 Y129.31400 Z86.20000 F20000.00000
G0 X113.91400 Y129.31400 Z86.00000 F20000.00000
; Layers: 878
G0 X113.91400 Y129.31400 Z86.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.01900 Y182.19400 Z86.00000 E1.74529 F2400.00000
G1 X94.34700 Y181.87801 Z86.00000 E0.61626 F2400.00000
G1 X95.24200 Y128.99800 Z86.00000 E1.74529 F2400.00000
G1 X104.65000 Y129.15700 Z86.00000 E0.31051 F2400.00000
G1 X113.91400 Y129.31400 Z86.00000 E0.30576 F2400.00000
G1 X113.86815 Y132.02305 Z86.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 879
G0 X113.91400 Y129.31400 Z86.40000 F20000.00000
G0 X145.39101 Y129.84700 Z86.40000 F20000.00000
G0 X145.39101 Y129.84700 Z86.20000 F20000.00000
; Layers: 880
G0 X145.39101 Y129.84700 Z86.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.06500 Y129.94299 Z86.20000 E0.18727 F2400.00000
G1 X162.07600 Y130.12900 Z86.20000 E0.36341 F2400.00000
G1 X161.18201 Y183.00900 Z86.20000 E1.74529 F2400.00000
G1 X144.49600 Y182.72701 Z86.20000 E0.55072 F2400.00000
G1 X145.39101 Y129.84700 Z86.20000 E1.74529 F2400.00000
G1 X148.10007 Y129.89283 Z86.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 881
G0 X145.39101 Y129.84700 Z86.60000 F20000.00000
G0 X113.81200 Y129.31300 Z86.60000 F20000.00000
G0 X113.81200 Y129.31300 Z86.40000 F20000.00000
G0 X113.81200 Y129.31300 Z86.20000 F20000.00000
; Layers: 882
G0 X113.81200 Y129.31300 Z86.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.91700 Y182.19200 Z86.20000 E1.74526 F2400.00000
G1 X94.24100 Y181.87601 Z86.20000 E0.61640 F2400.00000
G1 X95.13600 Y128.99600 Z86.20000 E1.74529 F2400.00000
G1 X104.66900 Y129.15800 Z86.20000 E0.31463 F2400.00000
G1 X113.81200 Y129.31300 Z86.20000 E0.30176 F2400.00000
G1 X113.76614 Y132.02206 Z86.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 883
G0 X113.81200 Y129.31300 Z86.60000 F20000.00000
G0 X145.49300 Y129.84900 Z86.60000 F20000.00000
G0 X145.49300 Y129.84900 Z86.40000 F20000.00000
; Layers: 884
G0 X145.49300 Y129.84900 Z86.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.09100 Y129.94299 Z86.40000 E0.18476 F2400.00000
G1 X162.18100 Y130.13100 Z86.40000 E0.36602 F2400.00000
G1 X161.28600 Y183.01100 Z86.40000 E1.74529 F2400.00000
G1 X144.59801 Y182.72800 Z86.40000 E0.55078 F2400.00000
G1 X145.49300 Y129.84900 Z86.40000 E1.74526 F2400.00000
G1 X148.20206 Y129.89449 Z86.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 885
G0 X145.49300 Y129.84900 Z86.80000 F20000.00000
G0 X113.71000 Y129.31100 Z86.80000 F20000.00000
G0 X113.71000 Y129.31100 Z86.60000 F20000.00000
G0 X113.71000 Y129.31100 Z86.40000 F20000.00000
; Layers: 886
G0 X113.71000 Y129.31100 Z86.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.81500 Y182.19000 Z86.40000 E1.74526 F2400.00000
G1 X94.13500 Y181.87399 Z86.40000 E0.61653 F2400.00000
G1 X95.03000 Y128.99500 Z86.40000 E1.74526 F2400.00000
G1 X104.68800 Y129.15800 Z86.40000 E0.31876 F2400.00000
G1 X113.71000 Y129.31100 Z86.40000 E0.29777 F2400.00000
G1 X113.66415 Y132.02006 Z86.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 887
G0 X113.71000 Y129.31100 Z86.80000 F20000.00000
G0 X145.59399 Y129.85001 Z86.80000 F20000.00000
G0 X145.59399 Y129.85001 Z86.60000 F20000.00000
; Layers: 888
G0 X145.59399 Y129.85001 Z86.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.11700 Y129.94400 Z86.60000 E0.18229 F2400.00000
G1 X162.28600 Y130.13300 Z86.60000 E0.36863 F2400.00000
G1 X161.39101 Y183.01199 Z86.60000 E1.74526 F2400.00000
G1 X144.69901 Y182.73000 Z86.60000 E0.55091 F2400.00000
G1 X145.59399 Y129.85001 Z86.60000 E1.74529 F2400.00000
G1 X148.30305 Y129.89611 Z86.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 889
G0 X145.59399 Y129.85001 Z87.00000 F20000.00000
G0 X113.60700 Y129.30901 Z87.00000 F20000.00000
G0 X113.60700 Y129.30901 Z86.80000 F20000.00000
G0 X113.60700 Y129.30901 Z86.60000 F20000.00000
; Layers: 890
G0 X113.60700 Y129.30901 Z86.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.71300 Y182.18900 Z86.60000 E1.74529 F2400.00000
G1 X94.03000 Y181.87199 Z86.60000 E0.61663 F2400.00000
G1 X94.92400 Y128.99300 Z86.60000 E1.74526 F2400.00000
G1 X104.70700 Y129.15800 Z86.60000 E0.32288 F2400.00000
G1 X113.60700 Y129.30901 Z86.60000 E0.29374 F2400.00000
G1 X113.56120 Y132.01807 Z86.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 891
G0 X113.60700 Y129.30901 Z87.00000 F20000.00000
G0 X145.69600 Y129.85201 Z87.00000 F20000.00000
G0 X145.69600 Y129.85201 Z86.80000 F20000.00000
; Layers: 892
G0 X145.69600 Y129.85201 Z86.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.14301 Y129.94400 Z86.80000 E0.17978 F2400.00000
G1 X162.39000 Y130.13499 Z86.80000 E0.37120 F2400.00000
G1 X161.49500 Y183.01401 Z86.80000 E1.74526 F2400.00000
G1 X144.80099 Y182.73199 Z86.80000 E0.55098 F2400.00000
G1 X145.69600 Y129.85201 Z86.80000 E1.74529 F2400.00000
G1 X148.40506 Y129.89776 Z86.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 893
G0 X145.69600 Y129.85201 Z87.20000 F20000.00000
G0 X113.50500 Y129.30701 Z87.20000 F20000.00000
G0 X113.50500 Y129.30701 Z87.00000 F20000.00000
G0 X113.50500 Y129.30701 Z86.80000 F20000.00000
; Layers: 894
G0 X113.50500 Y129.30701 Z86.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.61100 Y182.18700 Z86.80000 E1.74529 F2400.00000
G1 X93.92400 Y181.87100 Z86.80000 E0.61676 F2400.00000
G1 X94.81900 Y128.99100 Z86.80000 E1.74529 F2400.00000
G1 X104.72600 Y129.15900 Z86.80000 E0.32698 F2400.00000
G1 X113.50500 Y129.30701 Z86.80000 E0.28975 F2400.00000
G1 X113.45920 Y132.01607 Z86.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 895
G0 X113.50500 Y129.30701 Z87.20000 F20000.00000
G0 X145.79800 Y129.85400 Z87.20000 F20000.00000
G0 X145.79800 Y129.85400 Z87.00000 F20000.00000
; Layers: 896
G0 X145.79800 Y129.85400 Z87.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.16901 Y129.94501 Z87.00000 E0.17727 F2400.00000
G1 X162.49500 Y130.13600 Z87.00000 E0.37381 F2400.00000
G1 X161.60001 Y183.01601 Z87.00000 E1.74529 F2400.00000
G1 X144.90300 Y182.73300 Z87.00000 E0.55108 F2400.00000
G1 X145.79800 Y129.85400 Z87.00000 E1.74526 F2400.00000
G1 X148.50706 Y129.89990 Z87.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 897
G0 X145.79800 Y129.85400 Z87.40000 F20000.00000
G0 X113.40300 Y129.30600 Z87.40000 F20000.00000
G0 X113.40300 Y129.30600 Z87.20000 F20000.00000
G0 X113.40300 Y129.30600 Z87.00000 F20000.00000
; Layers: 898
G0 X113.40300 Y129.30600 Z87.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.50800 Y182.18500 Z87.00000 E1.74526 F2400.00000
G1 X93.81800 Y181.86900 Z87.00000 E0.61686 F2400.00000
G1 X94.71300 Y128.98900 Z87.00000 E1.74529 F2400.00000
G1 X104.74500 Y129.15900 Z87.00000 E0.33110 F2400.00000
G1 X113.40300 Y129.30600 Z87.00000 E0.28576 F2400.00000
G1 X113.35715 Y132.01506 Z87.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 899
G0 X113.40300 Y129.30600 Z87.40000 F20000.00000
G0 X145.89999 Y129.85600 Z87.40000 F20000.00000
G0 X145.89999 Y129.85600 Z87.20000 F20000.00000
; Layers: 900
G0 X145.89999 Y129.85600 Z87.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.19501 Y129.94501 Z87.20000 E0.17476 F2400.00000
G1 X162.60001 Y130.13800 Z87.20000 E0.37642 F2400.00000
G1 X161.70500 Y183.01801 Z87.20000 E1.74529 F2400.00000
G1 X145.00500 Y182.73500 Z87.20000 E0.55118 F2400.00000
G1 X145.89999 Y129.85600 Z87.20000 E1.74526 F2400.00000
G1 X148.60906 Y129.90154 Z87.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 901
G0 X145.89999 Y129.85600 Z87.60000 F20000.00000
G0 X113.30100 Y129.30400 Z87.60000 F20000.00000
G0 X113.30100 Y129.30400 Z87.40000 F20000.00000
G0 X113.30100 Y129.30400 Z87.20000 F20000.00000
; Layers: 902
G0 X113.30100 Y129.30400 Z87.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.40600 Y182.18300 Z87.20000 E1.74526 F2400.00000
G1 X93.71200 Y181.86700 Z87.20000 E0.61699 F2400.00000
G1 X94.60700 Y128.98801 Z87.20000 E1.74526 F2400.00000
G1 X104.76300 Y129.15900 Z87.20000 E0.33520 F2400.00000
G1 X113.30100 Y129.30400 Z87.20000 E0.28179 F2400.00000
G1 X113.25515 Y132.01306 Z87.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 903
G0 X113.30100 Y129.30400 Z87.60000 F20000.00000
G0 X146.00101 Y129.85699 Z87.60000 F20000.00000
G0 X146.00101 Y129.85699 Z87.40000 F20000.00000
; Layers: 904
G0 X146.00101 Y129.85699 Z87.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.22099 Y129.94600 Z87.40000 E0.17228 F2400.00000
G1 X162.70399 Y130.14000 Z87.40000 E0.37899 F2400.00000
G1 X161.80901 Y183.02000 Z87.40000 E1.74529 F2400.00000
G1 X145.10699 Y182.73700 Z87.40000 E0.55125 F2400.00000
G1 X146.00101 Y129.85699 Z87.40000 E1.74529 F2400.00000
G1 X148.71006 Y129.90319 Z87.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 905
G0 X146.00101 Y129.85699 Z87.80000 F20000.00000
G0 X113.19900 Y129.30200 Z87.80000 F20000.00000
G0 X113.19900 Y129.30200 Z87.60000 F20000.00000
G0 X113.19900 Y129.30200 Z87.40000 F20000.00000
; Layers: 906
G0 X113.19900 Y129.30200 Z87.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.30400 Y182.18201 Z87.40000 E1.74529 F2400.00000
G1 X93.60600 Y181.86501 Z87.40000 E0.61712 F2400.00000
G1 X94.50100 Y128.98599 Z87.40000 E1.74526 F2400.00000
G1 X104.78200 Y129.16000 Z87.40000 E0.33932 F2400.00000
G1 X113.19900 Y129.30200 Z87.40000 E0.27780 F2400.00000
G1 X113.15315 Y132.01106 Z87.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 907
G0 X113.19900 Y129.30200 Z87.80000 F20000.00000
G0 X146.10300 Y129.85899 Z87.80000 F20000.00000
G0 X146.10300 Y129.85899 Z87.60000 F20000.00000
; Layers: 908
G0 X146.10300 Y129.85899 Z87.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.24600 Y129.94600 Z87.60000 E0.16974 F2400.00000
G1 X162.80901 Y130.14200 Z87.60000 E0.38163 F2400.00000
G1 X161.91400 Y183.02100 Z87.60000 E1.74526 F2400.00000
G1 X145.20799 Y182.73900 Z87.60000 E0.55138 F2400.00000
G1 X146.10300 Y129.85899 Z87.60000 E1.74529 F2400.00000
G1 X148.81206 Y129.90482 Z87.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 909
G0 X146.10300 Y129.85899 Z88.00000 F20000.00000
G0 X113.09700 Y129.30000 Z88.00000 F20000.00000
G0 X113.09700 Y129.30000 Z87.80000 F20000.00000
G0 X113.09700 Y129.30000 Z87.60000 F20000.00000
; Layers: 910
G0 X113.09700 Y129.30000 Z87.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.20200 Y182.17999 Z87.60000 E1.74529 F2400.00000
G1 X93.50000 Y181.86400 Z87.60000 E0.61725 F2400.00000
G1 X94.39500 Y128.98399 Z87.60000 E1.74529 F2400.00000
G1 X104.80100 Y129.16000 Z87.60000 E0.34345 F2400.00000
G1 X113.09700 Y129.30000 Z87.60000 E0.27381 F2400.00000
G1 X113.05115 Y132.00906 Z87.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 911
G0 X113.09700 Y129.30000 Z88.00000 F20000.00000
G0 X146.20500 Y129.86099 Z88.00000 F20000.00000
G0 X146.20500 Y129.86099 Z87.80000 F20000.00000
; Layers: 912
G0 X146.20500 Y129.86099 Z87.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.27200 Y129.94600 Z87.80000 E0.16723 F2400.00000
G1 X162.91299 Y130.14301 Z87.80000 E0.38421 F2400.00000
G1 X162.01801 Y183.02299 Z87.80000 E1.74529 F2400.00000
G1 X145.31000 Y182.74001 Z87.80000 E0.55144 F2400.00000
G1 X146.20500 Y129.86099 Z87.80000 E1.74526 F2400.00000
G1 X148.91407 Y129.90644 Z87.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 913
G0 X146.20500 Y129.86099 Z88.20000 F20000.00000
G0 X112.99500 Y129.29900 Z88.20000 F20000.00000
G0 X112.99500 Y129.29900 Z88.00000 F20000.00000
G0 X112.99500 Y129.29900 Z87.80000 F20000.00000
; Layers: 914
G0 X112.99500 Y129.29900 Z87.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.10000 Y182.17799 Z87.80000 E1.74526 F2400.00000
G1 X93.39500 Y181.86200 Z87.80000 E0.61735 F2400.00000
G1 X94.28900 Y128.98199 Z87.80000 E1.74529 F2400.00000
G1 X104.82000 Y129.16000 Z87.80000 E0.34757 F2400.00000
G1 X112.99500 Y129.29900 Z87.80000 E0.26981 F2400.00000
G1 X112.94915 Y132.00806 Z87.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 915
G0 X112.99500 Y129.29900 Z88.20000 F20000.00000
G0 X146.30701 Y129.86200 Z88.20000 F20000.00000
G0 X146.30701 Y129.86200 Z88.00000 F20000.00000
; Layers: 916
G0 X146.30701 Y129.86200 Z88.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.29800 Y129.94701 Z88.00000 E0.16473 F2400.00000
G1 X163.01801 Y130.14500 Z88.00000 E0.38682 F2400.00000
G1 X162.12300 Y183.02499 Z88.00000 E1.74529 F2400.00000
G1 X145.41200 Y182.74200 Z88.00000 E0.55154 F2400.00000
G1 X146.30701 Y129.86200 Z88.00000 E1.74529 F2400.00000
G1 X149.01606 Y129.90814 Z88.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 917
G0 X146.30701 Y129.86200 Z88.40000 F20000.00000
G0 X112.89300 Y129.29700 Z88.40000 F20000.00000
G0 X112.89300 Y129.29700 Z88.20000 F20000.00000
G0 X112.89300 Y129.29700 Z88.00000 F20000.00000
; Layers: 918
G0 X112.89300 Y129.29700 Z88.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.99800 Y182.17700 Z88.00000 E1.74529 F2400.00000
G1 X93.28900 Y181.86000 Z88.00000 E0.61749 F2400.00000
G1 X94.18400 Y128.98000 Z88.00000 E1.74529 F2400.00000
G1 X104.83900 Y129.16100 Z88.00000 E0.35167 F2400.00000
G1 X112.89300 Y129.29700 Z88.00000 E0.26582 F2400.00000
G1 X112.84715 Y132.00606 Z88.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 919
G0 X112.89300 Y129.29700 Z88.40000 F20000.00000
G0 X146.40900 Y129.86400 Z88.40000 F20000.00000
G0 X146.40900 Y129.86400 Z88.20000 F20000.00000
; Layers: 920
G0 X146.40900 Y129.86400 Z88.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.32401 Y129.94701 Z88.20000 E0.16222 F2400.00000
G1 X163.12300 Y130.14700 Z88.20000 E0.38942 F2400.00000
G1 X162.22800 Y183.02699 Z88.20000 E1.74529 F2400.00000
G1 X145.51401 Y182.74400 Z88.20000 E0.55164 F2400.00000
G1 X146.40900 Y129.86400 Z88.20000 E1.74529 F2400.00000
G1 X149.11806 Y129.90975 Z88.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 921
G0 X146.40900 Y129.86400 Z88.60000 F20000.00000
G0 X112.79100 Y129.29500 Z88.60000 F20000.00000
G0 X112.79100 Y129.29500 Z88.40000 F20000.00000
G0 X112.79100 Y129.29500 Z88.20000 F20000.00000
; Layers: 922
G0 X112.79100 Y129.29500 Z88.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.89600 Y182.17500 Z88.20000 E1.74529 F2400.00000
G1 X93.18300 Y181.85800 Z88.20000 E0.61762 F2400.00000
G1 X94.07800 Y128.97900 Z88.20000 E1.74526 F2400.00000
G1 X104.85800 Y129.16100 Z88.20000 E0.35579 F2400.00000
G1 X112.79100 Y129.29500 Z88.20000 E0.26183 F2400.00000
G1 X112.74515 Y132.00406 Z88.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 923
G0 X112.79100 Y129.29500 Z88.60000 F20000.00000
G0 X146.50999 Y129.86600 Z88.60000 F20000.00000
G0 X146.50999 Y129.86600 Z88.40000 F20000.00000
; Layers: 924
G0 X146.50999 Y129.86600 Z88.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.35001 Y129.94800 Z88.40000 E0.15974 F2400.00000
G1 X163.22701 Y130.14900 Z88.40000 E0.39200 F2400.00000
G1 X162.33200 Y183.02800 Z88.40000 E1.74526 F2400.00000
G1 X145.61501 Y182.74500 Z88.40000 E0.55174 F2400.00000
G1 X146.50999 Y129.86600 Z88.40000 E1.74526 F2400.00000
G1 X149.21905 Y129.91189 Z88.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 925
G0 X146.50999 Y129.86600 Z88.80000 F20000.00000
G0 X112.68900 Y129.29401 Z88.80000 F20000.00000
G0 X112.68900 Y129.29401 Z88.60000 F20000.00000
G0 X112.68900 Y129.29401 Z88.40000 F20000.00000
; Layers: 926
G0 X112.68900 Y129.29401 Z88.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.79400 Y182.17300 Z88.40000 E1.74526 F2400.00000
G1 X93.07700 Y181.85600 Z88.40000 E0.61775 F2400.00000
G1 X93.97200 Y128.97701 Z88.40000 E1.74526 F2400.00000
G1 X104.87700 Y129.16100 Z88.40000 E0.35992 F2400.00000
G1 X112.68900 Y129.29401 Z88.40000 E0.25783 F2400.00000
G1 X112.64315 Y132.00307 Z88.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 927
G0 X112.68900 Y129.29401 Z88.80000 F20000.00000
G0 X146.61200 Y129.86800 Z88.80000 F20000.00000
G0 X146.61200 Y129.86800 Z88.60000 F20000.00000
; Layers: 928
G0 X146.61200 Y129.86800 Z88.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.37601 Y129.94800 Z88.60000 E0.15723 F2400.00000
G1 X163.33200 Y130.15100 Z88.60000 E0.39460 F2400.00000
G1 X162.43700 Y183.03000 Z88.60000 E1.74526 F2400.00000
G1 X145.71700 Y182.74699 Z88.60000 E0.55184 F2400.00000
G1 X146.61200 Y129.86800 Z88.60000 E1.74526 F2400.00000
G1 X149.32106 Y129.91349 Z88.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 929
G0 X146.61200 Y129.86800 Z89.00000 F20000.00000
G0 X112.58700 Y129.29201 Z89.00000 F20000.00000
G0 X112.58700 Y129.29201 Z88.80000 F20000.00000
G0 X112.58700 Y129.29201 Z88.60000 F20000.00000
; Layers: 930
G0 X112.58700 Y129.29201 Z88.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.69200 Y182.17101 Z88.60000 E1.74526 F2400.00000
G1 X92.97100 Y181.85500 Z88.60000 E0.61788 F2400.00000
G1 X93.86600 Y128.97501 Z88.60000 E1.74529 F2400.00000
G1 X104.89500 Y129.16200 Z88.60000 E0.36401 F2400.00000
G1 X112.58700 Y129.29201 Z88.60000 E0.25387 F2400.00000
G1 X112.54115 Y132.00107 Z88.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 931
G0 X112.58700 Y129.29201 Z89.00000 F20000.00000
G0 X146.71400 Y129.86900 Z89.00000 F20000.00000
G0 X146.71400 Y129.86900 Z88.80000 F20000.00000
; Layers: 932
G0 X146.71400 Y129.86900 Z88.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.40100 Y129.94901 Z88.80000 E0.15469 F2400.00000
G1 X163.43600 Y130.15199 Z88.80000 E0.39721 F2400.00000
G1 X162.54201 Y183.03200 Z88.80000 E1.74529 F2400.00000
G1 X145.81900 Y182.74899 Z88.80000 E0.55194 F2400.00000
G1 X146.71400 Y129.86900 Z88.80000 E1.74529 F2400.00000
G1 X149.42306 Y129.91524 Z88.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 933
G0 X146.71400 Y129.86900 Z89.20000 F20000.00000
G0 X112.48500 Y129.28999 Z89.20000 F20000.00000
G0 X112.48500 Y129.28999 Z89.00000 F20000.00000
G0 X112.48500 Y129.28999 Z88.80000 F20000.00000
; Layers: 934
G0 X112.48500 Y129.28999 Z88.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.59000 Y182.17000 Z88.80000 E1.74529 F2400.00000
G1 X92.86500 Y181.85300 Z88.80000 E0.61801 F2400.00000
G1 X93.76000 Y128.97301 Z88.80000 E1.74529 F2400.00000
G1 X104.91400 Y129.16200 Z88.80000 E0.36813 F2400.00000
G1 X112.48500 Y129.28999 Z88.80000 E0.24988 F2400.00000
G1 X112.43915 Y131.99905 Z88.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 935
G0 X112.48500 Y129.28999 Z89.20000 F20000.00000
G0 X146.81599 Y129.87100 Z89.20000 F20000.00000
G0 X146.81599 Y129.87100 Z89.00000 F20000.00000
; Layers: 936
G0 X146.81599 Y129.87100 Z89.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.42700 Y129.94901 Z89.00000 E0.15219 F2400.00000
G1 X163.54100 Y130.15401 Z89.00000 E0.39982 F2400.00000
G1 X162.64600 Y183.03400 Z89.00000 E1.74529 F2400.00000
G1 X145.92101 Y182.75101 Z89.00000 E0.55200 F2400.00000
G1 X146.81599 Y129.87100 Z89.00000 E1.74529 F2400.00000
G1 X149.52505 Y129.91683 Z89.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 937
G0 X146.81599 Y129.87100 Z89.40000 F20000.00000
G0 X112.38300 Y129.28799 Z89.40000 F20000.00000
G0 X112.38300 Y129.28799 Z89.20000 F20000.00000
G0 X112.38300 Y129.28799 Z89.00000 F20000.00000
; Layers: 938
G0 X112.38300 Y129.28799 Z89.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.48800 Y182.16800 Z89.00000 E1.74529 F2400.00000
G1 X92.76000 Y181.85100 Z89.00000 E0.61811 F2400.00000
G1 X93.65400 Y128.97099 Z89.00000 E1.74529 F2400.00000
G1 X104.93300 Y129.16200 Z89.00000 E0.37226 F2400.00000
G1 X112.38300 Y129.28799 Z89.00000 E0.24589 F2400.00000
G1 X112.33715 Y131.99705 Z89.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 939
G0 X112.38300 Y129.28799 Z89.40000 F20000.00000
G0 X146.91701 Y129.87300 Z89.40000 F20000.00000
G0 X146.91701 Y129.87300 Z89.20000 F20000.00000
; Layers: 940
G0 X146.91701 Y129.87300 Z89.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.45300 Y129.95000 Z89.20000 E0.14971 F2400.00000
G1 X163.64600 Y130.15601 Z89.20000 E0.40243 F2400.00000
G1 X162.75101 Y183.03500 Z89.20000 E1.74526 F2400.00000
G1 X146.02299 Y182.75200 Z89.20000 E0.55210 F2400.00000
G1 X146.91701 Y129.87300 Z89.20000 E1.74526 F2400.00000
G1 X149.62606 Y129.91899 Z89.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 941
G0 X146.91701 Y129.87300 Z89.60000 F20000.00000
G0 X112.28100 Y129.28700 Z89.60000 F20000.00000
G0 X112.28100 Y129.28700 Z89.40000 F20000.00000
G0 X112.28100 Y129.28700 Z89.20000 F20000.00000
; Layers: 942
G0 X112.28100 Y129.28700 Z89.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.38600 Y182.16600 Z89.20000 E1.74526 F2400.00000
G1 X92.65400 Y181.84900 Z89.20000 E0.61824 F2400.00000
G1 X93.54900 Y128.97000 Z89.20000 E1.74526 F2400.00000
G1 X104.95200 Y129.16299 Z89.20000 E0.37635 F2400.00000
G1 X112.28100 Y129.28700 Z89.20000 E0.24189 F2400.00000
G1 X112.23515 Y131.99606 Z89.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 943
G0 X112.28100 Y129.28700 Z89.60000 F20000.00000
G0 X147.01900 Y129.87500 Z89.60000 F20000.00000
G0 X147.01900 Y129.87500 Z89.40000 F20000.00000
; Layers: 944
G0 X147.01900 Y129.87500 Z89.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.47900 Y129.95000 Z89.40000 E0.14720 F2400.00000
G1 X163.75000 Y130.15800 Z89.40000 E0.40500 F2400.00000
G1 X162.85500 Y183.03700 Z89.40000 E1.74526 F2400.00000
G1 X146.12399 Y182.75400 Z89.40000 E0.55220 F2400.00000
G1 X147.01900 Y129.87500 Z89.40000 E1.74526 F2400.00000
G1 X149.72806 Y129.92055 Z89.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 945
G0 X147.01900 Y129.87500 Z89.80000 F20000.00000
G0 X112.17900 Y129.28500 Z89.80000 F20000.00000
G0 X112.17900 Y129.28500 Z89.60000 F20000.00000
G0 X112.17900 Y129.28500 Z89.40000 F20000.00000
; Layers: 946
G0 X112.17900 Y129.28500 Z89.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.28400 Y182.16400 Z89.40000 E1.74526 F2400.00000
G1 X92.54800 Y181.84700 Z89.40000 E0.61838 F2400.00000
G1 X93.44300 Y128.96800 Z89.40000 E1.74526 F2400.00000
G1 X104.97100 Y129.16299 Z89.40000 E0.38048 F2400.00000
G1 X112.17900 Y129.28500 Z89.40000 E0.23790 F2400.00000
G1 X112.13315 Y131.99406 Z89.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 947
G0 X112.17900 Y129.28500 Z89.80000 F20000.00000
G0 X147.12100 Y129.87601 Z89.80000 F20000.00000
G0 X147.12100 Y129.87601 Z89.60000 F20000.00000
; Layers: 948
G0 X147.12100 Y129.87601 Z89.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.50500 Y129.95000 Z89.60000 E0.14469 F2400.00000
G1 X163.85500 Y130.15900 Z89.60000 E0.40761 F2400.00000
G1 X162.96001 Y183.03900 Z89.60000 E1.74529 F2400.00000
G1 X146.22600 Y182.75600 Z89.60000 E0.55230 F2400.00000
G1 X147.12100 Y129.87601 Z89.60000 E1.74529 F2400.00000
G1 X149.83006 Y129.92173 Z89.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 949
G0 X147.12100 Y129.87601 Z90.00000 F20000.00000
G0 X112.07700 Y129.28300 Z90.00000 F20000.00000
G0 X112.07700 Y129.28300 Z89.80000 F20000.00000
G0 X112.07700 Y129.28300 Z89.60000 F20000.00000
; Layers: 950
G0 X112.07700 Y129.28300 Z89.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.18200 Y182.16299 Z89.60000 E1.74529 F2400.00000
G1 X92.44200 Y181.84599 Z89.60000 E0.61851 F2400.00000
G1 X93.33700 Y128.96600 Z89.60000 E1.74529 F2400.00000
G1 X104.99000 Y129.16299 Z89.60000 E0.38460 F2400.00000
G1 X112.07700 Y129.28300 Z89.60000 E0.23390 F2400.00000
G1 X112.03115 Y131.99206 Z89.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 951
G0 X112.07700 Y129.28300 Z90.00000 F20000.00000
G0 X147.22301 Y129.87801 Z90.00000 F20000.00000
G0 X147.22301 Y129.87801 Z89.80000 F20000.00000
; Layers: 952
G0 X147.22301 Y129.87801 Z89.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.53101 Y129.95100 Z89.80000 E0.14218 F2400.00000
G1 X163.96001 Y130.16100 Z89.80000 E0.41022 F2400.00000
G1 X163.06500 Y183.04100 Z89.80000 E1.74529 F2400.00000
G1 X146.32800 Y182.75800 Z89.80000 E0.55240 F2400.00000
G1 X147.22301 Y129.87801 Z89.80000 E1.74529 F2400.00000
G1 X149.93207 Y129.92391 Z89.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 953
G0 X147.22301 Y129.87801 Z90.20000 F20000.00000
G0 X111.97500 Y129.28101 Z90.20000 F20000.00000
G0 X111.97500 Y129.28101 Z90.00000 F20000.00000
G0 X111.97500 Y129.28101 Z89.80000 F20000.00000
; Layers: 954
G0 X111.97500 Y129.28101 Z89.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.08000 Y182.16100 Z89.80000 E1.74529 F2400.00000
G1 X92.33600 Y181.84399 Z89.80000 E0.61864 F2400.00000
G1 X93.23100 Y128.96400 Z89.80000 E1.74529 F2400.00000
G1 X105.00900 Y129.16400 Z89.80000 E0.38873 F2400.00000
G1 X111.97500 Y129.28101 Z89.80000 E0.22991 F2400.00000
G1 X111.92915 Y131.99007 Z89.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 955
G0 X111.97500 Y129.28101 Z90.20000 F20000.00000
G0 X147.32500 Y129.88000 Z90.20000 F20000.00000
G0 X147.32500 Y129.88000 Z90.00000 F20000.00000
; Layers: 956
G0 X147.32500 Y129.88000 Z90.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.55600 Y129.95100 Z90.00000 E0.13964 F2400.00000
G1 X164.06400 Y130.16299 Z90.00000 E0.41282 F2400.00000
G1 X163.16901 Y183.04300 Z90.00000 E1.74529 F2400.00000
G1 X146.42999 Y182.75900 Z90.00000 E0.55247 F2400.00000
G1 X147.32500 Y129.88000 Z90.00000 E1.74526 F2400.00000
G1 X150.03406 Y129.92546 Z90.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 957
G0 X147.32500 Y129.88000 Z90.40000 F20000.00000
G0 X111.87200 Y129.28000 Z90.40000 F20000.00000
G0 X111.87200 Y129.28000 Z90.20000 F20000.00000
G0 X111.87200 Y129.28000 Z90.00000 F20000.00000
; Layers: 958
G0 X111.87200 Y129.28000 Z90.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.97800 Y182.15900 Z90.00000 E1.74526 F2400.00000
G1 X92.23000 Y181.84200 Z90.00000 E0.61877 F2400.00000
G1 X93.12500 Y128.96201 Z90.00000 E1.74529 F2400.00000
G1 X105.02800 Y129.16400 Z90.00000 E0.39286 F2400.00000
G1 X111.87200 Y129.28000 Z90.00000 E0.22588 F2400.00000
G1 X111.82620 Y131.98906 Z90.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 959
G0 X111.87200 Y129.28000 Z90.40000 F20000.00000
G0 X147.42599 Y129.88100 Z90.40000 F20000.00000
G0 X147.42599 Y129.88100 Z90.20000 F20000.00000
; Layers: 960
G0 X147.42599 Y129.88100 Z90.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.58200 Y129.95200 Z90.20000 E0.13717 F2400.00000
G1 X164.16901 Y130.16499 Z90.20000 E0.41543 F2400.00000
G1 X163.27400 Y183.04401 Z90.20000 E1.74526 F2400.00000
G1 X146.53101 Y182.76100 Z90.20000 E0.55260 F2400.00000
G1 X147.42599 Y129.88100 Z90.20000 E1.74529 F2400.00000
G1 X150.13505 Y129.92728 Z90.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 961
G0 X147.42599 Y129.88100 Z90.60000 F20000.00000
G0 X111.77000 Y129.27800 Z90.60000 F20000.00000
G0 X111.77000 Y129.27800 Z90.40000 F20000.00000
G0 X111.77000 Y129.27800 Z90.20000 F20000.00000
; Layers: 962
G0 X111.77000 Y129.27800 Z90.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.87600 Y182.15800 Z90.20000 E1.74529 F2400.00000
G1 X92.12500 Y181.84000 Z90.20000 E0.61887 F2400.00000
G1 X93.01900 Y128.96100 Z90.20000 E1.74526 F2400.00000
G1 X105.04600 Y129.16400 Z90.20000 E0.39695 F2400.00000
G1 X111.77000 Y129.27800 Z90.20000 E0.22192 F2400.00000
G1 X111.72420 Y131.98706 Z90.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 963
G0 X111.77000 Y129.27800 Z90.60000 F20000.00000
G0 X147.52800 Y129.88300 Z90.60000 F20000.00000
G0 X147.52800 Y129.88300 Z90.40000 F20000.00000
; Layers: 964
G0 X147.52800 Y129.88300 Z90.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.60800 Y129.95200 Z90.40000 E0.13466 F2400.00000
G1 X164.27299 Y130.16701 Z90.40000 E0.41801 F2400.00000
G1 X163.37801 Y183.04601 Z90.40000 E1.74526 F2400.00000
G1 X146.63300 Y182.76300 Z90.40000 E0.55266 F2400.00000
G1 X147.52800 Y129.88300 Z90.40000 E1.74529 F2400.00000
G1 X150.23706 Y129.92881 Z90.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 965
G0 X147.52800 Y129.88300 Z90.80000 F20000.00000
G0 X111.66800 Y129.27600 Z90.80000 F20000.00000
G0 X111.66800 Y129.27600 Z90.60000 F20000.00000
G0 X111.66800 Y129.27600 Z90.40000 F20000.00000
; Layers: 966
G0 X111.66800 Y129.27600 Z90.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.77300 Y182.15601 Z90.40000 E1.74529 F2400.00000
G1 X92.01900 Y181.83800 Z90.40000 E0.61897 F2400.00000
G1 X92.91400 Y128.95900 Z90.40000 E1.74526 F2400.00000
G1 X105.06500 Y129.16499 Z90.40000 E0.40104 F2400.00000
G1 X111.66800 Y129.27600 Z90.40000 E0.21793 F2400.00000
G1 X111.62215 Y131.98506 Z90.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 967
G0 X111.66800 Y129.27600 Z90.80000 F20000.00000
G0 X147.63000 Y129.88499 Z90.80000 F20000.00000
G0 X147.63000 Y129.88499 Z90.60000 F20000.00000
; Layers: 968
G0 X147.63000 Y129.88499 Z90.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.63400 Y129.95300 Z90.60000 E0.13215 F2400.00000
G1 X164.37801 Y130.16800 Z90.60000 E0.42061 F2400.00000
G1 X163.48300 Y183.04800 Z90.60000 E1.74529 F2400.00000
G1 X146.73500 Y182.76401 Z90.60000 E0.55276 F2400.00000
G1 X147.63000 Y129.88499 Z90.60000 E1.74526 F2400.00000
G1 X150.33906 Y129.93101 Z90.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 969
G0 X147.63000 Y129.88499 Z91.00000 F20000.00000
G0 X111.56600 Y129.27499 Z91.00000 F20000.00000
G0 X111.56600 Y129.27499 Z90.80000 F20000.00000
G0 X111.56600 Y129.27499 Z90.60000 F20000.00000
; Layers: 970
G0 X111.56600 Y129.27499 Z90.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.67100 Y182.15401 Z90.60000 E1.74526 F2400.00000
G1 X91.91300 Y181.83701 Z90.60000 E0.61910 F2400.00000
G1 X92.80800 Y128.95700 Z90.60000 E1.74529 F2400.00000
G1 X105.08400 Y129.16499 Z90.60000 E0.40517 F2400.00000
G1 X111.56600 Y129.27499 Z90.60000 E0.21394 F2400.00000
G1 X111.52015 Y131.98405 Z90.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 971
G0 X111.56600 Y129.27499 Z91.00000 F20000.00000
G0 X147.73199 Y129.88699 Z91.00000 F20000.00000
G0 X147.73199 Y129.88699 Z90.80000 F20000.00000
; Layers: 972
G0 X147.73199 Y129.88699 Z90.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.66000 Y129.95300 Z90.80000 E0.12964 F2400.00000
G1 X164.48300 Y130.17000 Z90.80000 E0.42322 F2400.00000
G1 X163.58800 Y183.05000 Z90.80000 E1.74529 F2400.00000
G1 X146.83701 Y182.76601 Z90.80000 E0.55286 F2400.00000
G1 X147.73199 Y129.88699 Z90.80000 E1.74526 F2400.00000
G1 X150.44106 Y129.93252 Z90.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 973
G0 X147.73199 Y129.88699 Z91.20000 F20000.00000
G0 X111.46400 Y129.27299 Z91.20000 F20000.00000
G0 X111.46400 Y129.27299 Z91.00000 F20000.00000
G0 X111.46400 Y129.27299 Z90.80000 F20000.00000
; Layers: 974
G0 X111.46400 Y129.27299 Z90.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.56900 Y182.15199 Z90.80000 E1.74526 F2400.00000
G1 X91.80700 Y181.83501 Z90.80000 E0.61923 F2400.00000
G1 X92.70200 Y128.95500 Z90.80000 E1.74529 F2400.00000
G1 X105.10300 Y129.16499 Z90.80000 E0.40929 F2400.00000
G1 X111.46400 Y129.27299 Z90.80000 E0.20994 F2400.00000
G1 X111.41815 Y131.98205 Z90.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 975
G0 X111.46400 Y129.27299 Z91.20000 F20000.00000
G0 X147.83299 Y129.88800 Z91.20000 F20000.00000
G0 X147.83299 Y129.88800 Z91.00000 F20000.00000
; Layers: 976
G0 X147.83299 Y129.88800 Z91.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.68600 Y129.95300 Z91.00000 E0.12717 F2400.00000
G1 X164.58701 Y130.17200 Z91.00000 E0.42579 F2400.00000
G1 X163.69200 Y183.05099 Z91.00000 E1.74526 F2400.00000
G1 X146.93900 Y182.76801 Z91.00000 E0.55293 F2400.00000
G1 X147.83299 Y129.88800 Z91.00000 E1.74529 F2400.00000
G1 X150.54205 Y129.93370 Z91.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 977
G0 X147.83299 Y129.88800 Z91.40000 F20000.00000
G0 X111.36200 Y129.27100 Z91.40000 F20000.00000
G0 X111.36200 Y129.27100 Z91.20000 F20000.00000
G0 X111.36200 Y129.27100 Z91.00000 F20000.00000
; Layers: 978
G0 X111.36200 Y129.27100 Z91.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.46700 Y182.15100 Z91.00000 E1.74529 F2400.00000
G1 X91.70100 Y181.83299 Z91.00000 E0.61937 F2400.00000
G1 X92.59600 Y128.95300 Z91.00000 E1.74529 F2400.00000
G1 X105.12200 Y129.16499 Z91.00000 E0.41342 F2400.00000
G1 X111.36200 Y129.27100 Z91.00000 E0.20595 F2400.00000
G1 X111.31615 Y131.98006 Z91.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 979
G0 X111.36200 Y129.27100 Z91.40000 F20000.00000
G0 X147.93500 Y129.89000 Z91.40000 F20000.00000
G0 X147.93500 Y129.89000 Z91.20000 F20000.00000
; Layers: 980
G0 X147.93500 Y129.89000 Z91.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.71201 Y129.95399 Z91.20000 E0.12466 F2400.00000
G1 X164.69200 Y130.17400 Z91.20000 E0.42840 F2400.00000
G1 X163.79700 Y183.05299 Z91.20000 E1.74526 F2400.00000
G1 X147.03999 Y182.77000 Z91.20000 E0.55306 F2400.00000
G1 X147.93500 Y129.89000 Z91.20000 E1.74529 F2400.00000
G1 X150.64406 Y129.93590 Z91.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 981
G0 X147.93500 Y129.89000 Z91.60000 F20000.00000
G0 X111.26000 Y129.26900 Z91.60000 F20000.00000
G0 X111.26000 Y129.26900 Z91.40000 F20000.00000
G0 X111.26000 Y129.26900 Z91.20000 F20000.00000
; Layers: 982
G0 X111.26000 Y129.26900 Z91.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.36500 Y182.14900 Z91.20000 E1.74529 F2400.00000
G1 X91.59500 Y181.83099 Z91.20000 E0.61950 F2400.00000
G1 X92.49000 Y128.95200 Z91.20000 E1.74526 F2400.00000
G1 X105.14100 Y129.16600 Z91.20000 E0.41754 F2400.00000
G1 X111.26000 Y129.26900 Z91.20000 E0.20196 F2400.00000
G1 X111.21415 Y131.97806 Z91.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 983
G0 X111.26000 Y129.26900 Z91.60000 F20000.00000
G0 X148.03700 Y129.89200 Z91.60000 F20000.00000
G0 X148.03700 Y129.89200 Z91.40000 F20000.00000
; Layers: 984
G0 X148.03700 Y129.89200 Z91.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.73700 Y129.95399 Z91.40000 E0.12212 F2400.00000
G1 X164.79601 Y130.17500 Z91.40000 E0.43101 F2400.00000
G1 X163.90199 Y183.05499 Z91.40000 E1.74529 F2400.00000
G1 X147.14200 Y182.77100 Z91.40000 E0.55316 F2400.00000
G1 X148.03700 Y129.89200 Z91.40000 E1.74526 F2400.00000
G1 X150.74607 Y129.93739 Z91.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 985
G0 X148.03700 Y129.89200 Z91.80000 F20000.00000
G0 X111.15800 Y129.26801 Z91.80000 F20000.00000
G0 X111.15800 Y129.26801 Z91.60000 F20000.00000
G0 X111.15800 Y129.26801 Z91.40000 F20000.00000
; Layers: 986
G0 X111.15800 Y129.26801 Z91.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.26300 Y182.14700 Z91.40000 E1.74526 F2400.00000
G1 X91.49000 Y181.82899 Z91.40000 E0.61960 F2400.00000
G1 X92.38400 Y128.95000 Z91.40000 E1.74526 F2400.00000
G1 X105.16000 Y129.16600 Z91.40000 E0.42167 F2400.00000
G1 X111.15800 Y129.26801 Z91.40000 E0.19796 F2400.00000
G1 X111.11215 Y131.97706 Z91.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 987
G0 X111.15800 Y129.26801 Z91.80000 F20000.00000
G0 X148.13901 Y129.89301 Z91.80000 F20000.00000
G0 X148.13901 Y129.89301 Z91.60000 F20000.00000
; Layers: 988
G0 X148.13901 Y129.89301 Z91.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.76300 Y129.95500 Z91.60000 E0.11961 F2400.00000
G1 X164.90100 Y130.17700 Z91.60000 E0.43362 F2400.00000
G1 X164.00600 Y183.05701 Z91.60000 E1.74529 F2400.00000
G1 X147.24400 Y182.77299 Z91.60000 E0.55323 F2400.00000
G1 X148.13901 Y129.89301 Z91.60000 E1.74529 F2400.00000
G1 X150.84806 Y129.93935 Z91.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 989
G0 X148.13901 Y129.89301 Z92.00000 F20000.00000
G0 X111.05600 Y129.26601 Z92.00000 F20000.00000
G0 X111.05600 Y129.26601 Z91.80000 F20000.00000
G0 X111.05600 Y129.26601 Z91.60000 F20000.00000
; Layers: 990
G0 X111.05600 Y129.26601 Z91.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.16100 Y182.14500 Z91.60000 E1.74526 F2400.00000
G1 X91.38400 Y181.82800 Z91.60000 E0.61973 F2400.00000
G1 X92.27900 Y128.94800 Z91.60000 E1.74529 F2400.00000
G1 X105.17900 Y129.16600 Z91.60000 E0.42576 F2400.00000
G1 X111.05600 Y129.26601 Z91.60000 E0.19397 F2400.00000
G1 X111.01015 Y131.97507 Z91.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 991
G0 X111.05600 Y129.26601 Z92.00000 F20000.00000
G0 X148.24100 Y129.89500 Z92.00000 F20000.00000
G0 X148.24100 Y129.89500 Z91.80000 F20000.00000
; Layers: 992
G0 X148.24100 Y129.89500 Z91.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.78900 Y129.95500 Z91.80000 E0.11710 F2400.00000
G1 X165.00600 Y130.17900 Z91.80000 E0.43622 F2400.00000
G1 X164.11099 Y183.05800 Z91.80000 E1.74526 F2400.00000
G1 X147.34599 Y182.77499 Z91.80000 E0.55332 F2400.00000
G1 X148.24100 Y129.89500 Z91.80000 E1.74529 F2400.00000
G1 X150.95006 Y129.94082 Z91.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 993
G0 X148.24100 Y129.89500 Z92.20000 F20000.00000
G0 X110.95400 Y129.26401 Z92.20000 F20000.00000
G0 X110.95400 Y129.26401 Z92.00000 F20000.00000
G0 X110.95400 Y129.26401 Z91.80000 F20000.00000
; Layers: 994
G0 X110.95400 Y129.26401 Z91.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.05900 Y182.14400 Z91.80000 E1.74529 F2400.00000
G1 X91.27800 Y181.82600 Z91.80000 E0.61986 F2400.00000
G1 X92.17300 Y128.94600 Z91.80000 E1.74529 F2400.00000
G1 X105.19700 Y129.16701 Z91.80000 E0.42985 F2400.00000
G1 X110.95400 Y129.26401 Z91.80000 E0.19001 F2400.00000
G1 X110.90815 Y131.97307 Z91.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 995
G0 X110.95400 Y129.26401 Z92.20000 F20000.00000
G0 X148.34200 Y129.89700 Z92.20000 F20000.00000
G0 X148.34200 Y129.89700 Z92.00000 F20000.00000
; Layers: 996
G0 X148.34200 Y129.89700 Z92.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.81500 Y129.95599 Z92.00000 E0.11463 F2400.00000
G1 X165.11000 Y130.18100 Z92.00000 E0.43880 F2400.00000
G1 X164.21500 Y183.06000 Z92.00000 E1.74526 F2400.00000
G1 X147.44701 Y182.77600 Z92.00000 E0.55342 F2400.00000
G1 X148.34200 Y129.89700 Z92.00000 E1.74526 F2400.00000
G1 X151.05105 Y129.94302 Z92.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 997
G0 X148.34200 Y129.89700 Z92.40000 F20000.00000
G0 X110.85200 Y129.26199 Z92.40000 F20000.00000
G0 X110.85200 Y129.26199 Z92.20000 F20000.00000
G0 X110.85200 Y129.26199 Z92.00000 F20000.00000
; Layers: 998
G0 X110.85200 Y129.26199 Z92.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.95700 Y182.14200 Z92.00000 E1.74529 F2400.00000
G1 X91.17200 Y181.82401 Z92.00000 E0.61999 F2400.00000
G1 X92.06700 Y128.94501 Z92.00000 E1.74526 F2400.00000
G1 X105.21600 Y129.16701 Z92.00000 E0.43398 F2400.00000
G1 X110.85200 Y129.26199 Z92.00000 E0.18601 F2400.00000
G1 X110.80615 Y131.97105 Z92.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 999
G0 X110.85200 Y129.26199 Z92.40000 F20000.00000
G0 X148.44400 Y129.89900 Z92.40000 F20000.00000
G0 X148.44400 Y129.89900 Z92.20000 F20000.00000
; Layers: 1000
G0 X148.44400 Y129.89900 Z92.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.84100 Y129.95599 Z92.20000 E0.11212 F2400.00000
G1 X165.21500 Y130.18201 Z92.20000 E0.44140 F2400.00000
G1 X164.32001 Y183.06200 Z92.20000 E1.74529 F2400.00000
G1 X147.54900 Y182.77800 Z92.20000 E0.55352 F2400.00000
G1 X148.44400 Y129.89900 Z92.20000 E1.74526 F2400.00000
G1 X151.15307 Y129.94445 Z92.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1001
G0 X148.44400 Y129.89900 Z92.60000 F20000.00000
G0 X110.75000 Y129.26100 Z92.60000 F20000.00000
G0 X110.75000 Y129.26100 Z92.40000 F20000.00000
G0 X110.75000 Y129.26100 Z92.20000 F20000.00000
; Layers: 1002
G0 X110.75000 Y129.26100 Z92.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.85500 Y182.14000 Z92.20000 E1.74526 F2400.00000
G1 X91.06600 Y181.82201 Z92.20000 E0.62013 F2400.00000
G1 X91.96100 Y128.94299 Z92.20000 E1.74526 F2400.00000
G1 X105.23500 Y129.16701 Z92.20000 E0.43810 F2400.00000
G1 X110.75000 Y129.26100 Z92.20000 E0.18202 F2400.00000
G1 X110.70415 Y131.97006 Z92.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1003
G0 X110.75000 Y129.26100 Z92.60000 F20000.00000
G0 X148.54601 Y129.89999 Z92.60000 F20000.00000
G0 X148.54601 Y129.89999 Z92.40000 F20000.00000
; Layers: 1004
G0 X148.54601 Y129.89999 Z92.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.86700 Y129.95700 Z92.40000 E0.10961 F2400.00000
G1 X165.32001 Y130.18401 Z92.40000 E0.44401 F2400.00000
G1 X164.42500 Y183.06400 Z92.40000 E1.74529 F2400.00000
G1 X147.65100 Y182.78000 Z92.40000 E0.55362 F2400.00000
G1 X148.54601 Y129.89999 Z92.40000 E1.74529 F2400.00000
G1 X151.25505 Y129.94650 Z92.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1005
G0 X148.54601 Y129.89999 Z92.80000 F20000.00000
G0 X110.64800 Y129.25900 Z92.80000 F20000.00000
G0 X110.64800 Y129.25900 Z92.60000 F20000.00000
G0 X110.64800 Y129.25900 Z92.40000 F20000.00000
; Layers: 1006
G0 X110.64800 Y129.25900 Z92.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.75300 Y182.13901 Z92.40000 E1.74529 F2400.00000
G1 X90.96000 Y181.82100 Z92.40000 E0.62026 F2400.00000
G1 X91.85500 Y128.94099 Z92.40000 E1.74529 F2400.00000
G1 X105.25400 Y129.16800 Z92.40000 E0.44223 F2400.00000
G1 X110.64800 Y129.25900 Z92.40000 E0.17803 F2400.00000
G1 X110.60215 Y131.96806 Z92.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1007
G0 X110.64800 Y129.25900 Z92.80000 F20000.00000
G0 X148.64799 Y129.90199 Z92.80000 F20000.00000
G0 X148.64799 Y129.90199 Z92.60000 F20000.00000
; Layers: 1008
G0 X148.64799 Y129.90199 Z92.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.89200 Y129.95700 Z92.60000 E0.10707 F2400.00000
G1 X165.42400 Y130.18600 Z92.60000 E0.44662 F2400.00000
G1 X164.52901 Y183.06599 Z92.60000 E1.74529 F2400.00000
G1 X147.75301 Y182.78200 Z92.60000 E0.55369 F2400.00000
G1 X148.64799 Y129.90199 Z92.60000 E1.74529 F2400.00000
G1 X151.35705 Y129.94793 Z92.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1009
G0 X148.64799 Y129.90199 Z93.00000 F20000.00000
G0 X110.54600 Y129.25700 Z93.00000 F20000.00000
G0 X110.54600 Y129.25700 Z92.80000 F20000.00000
G0 X110.54600 Y129.25700 Z92.60000 F20000.00000
; Layers: 1010
G0 X110.54600 Y129.25700 Z92.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.65100 Y182.13699 Z92.60000 E1.74529 F2400.00000
G1 X90.85500 Y181.81900 Z92.60000 E0.62036 F2400.00000
G1 X91.74900 Y128.93900 Z92.60000 E1.74529 F2400.00000
G1 X105.27300 Y129.16800 Z92.60000 E0.44636 F2400.00000
G1 X110.54600 Y129.25700 Z92.60000 E0.17403 F2400.00000
G1 X110.50015 Y131.96606 Z92.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1011
G0 X110.54600 Y129.25700 Z93.00000 F20000.00000
G0 X148.74899 Y129.90401 Z93.00000 F20000.00000
G0 X148.74899 Y129.90401 Z92.80000 F20000.00000
; Layers: 1012
G0 X148.74899 Y129.90401 Z92.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.91800 Y129.95700 Z92.80000 E0.10459 F2400.00000
G1 X165.52901 Y130.18800 Z92.80000 E0.44923 F2400.00000
G1 X164.63400 Y183.06700 Z92.80000 E1.74526 F2400.00000
G1 X147.85500 Y182.78300 Z92.80000 E0.55379 F2400.00000
G1 X148.74899 Y129.90401 Z92.80000 E1.74526 F2400.00000
G1 X151.45806 Y129.94931 Z92.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1013
G0 X148.74899 Y129.90401 Z93.20000 F20000.00000
G0 X110.44400 Y129.25600 Z93.20000 F20000.00000
G0 X110.44400 Y129.25600 Z93.00000 F20000.00000
G0 X110.44400 Y129.25600 Z92.80000 F20000.00000
; Layers: 1014
G0 X110.44400 Y129.25600 Z92.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.54900 Y182.13499 Z92.80000 E1.74526 F2400.00000
G1 X90.74900 Y181.81700 Z92.80000 E0.62049 F2400.00000
G1 X91.64400 Y128.93700 Z92.80000 E1.74529 F2400.00000
G1 X105.29200 Y129.16800 Z92.80000 E0.45045 F2400.00000
G1 X110.44400 Y129.25600 Z92.80000 E0.17004 F2400.00000
G1 X110.39815 Y131.96506 Z92.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1015
G0 X110.44400 Y129.25600 Z93.20000 F20000.00000
G0 X148.85100 Y129.90601 Z93.20000 F20000.00000
G0 X148.85100 Y129.90601 Z93.00000 F20000.00000
; Layers: 1016
G0 X148.85100 Y129.90601 Z93.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.94400 Y129.95799 Z93.00000 E0.10208 F2400.00000
G1 X165.63300 Y130.19000 Z93.00000 E0.45180 F2400.00000
G1 X164.73801 Y183.06900 Z93.00000 E1.74526 F2400.00000
G1 X147.95599 Y182.78500 Z93.00000 E0.55389 F2400.00000
G1 X148.85100 Y129.90601 Z93.00000 E1.74526 F2400.00000
G1 X151.56006 Y129.95154 Z93.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1017
G0 X148.85100 Y129.90601 Z93.40000 F20000.00000
G0 X110.34200 Y129.25400 Z93.40000 F20000.00000
G0 X110.34200 Y129.25400 Z93.20000 F20000.00000
G0 X110.34200 Y129.25400 Z93.00000 F20000.00000
; Layers: 1018
G0 X110.34200 Y129.25400 Z93.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.44700 Y182.13300 Z93.00000 E1.74526 F2400.00000
G1 X90.64300 Y181.81500 Z93.00000 E0.62062 F2400.00000
G1 X91.53800 Y128.93600 Z93.00000 E1.74526 F2400.00000
G1 X105.31100 Y129.16901 Z93.00000 E0.45457 F2400.00000
G1 X110.34200 Y129.25400 Z93.00000 E0.16605 F2400.00000
G1 X110.29615 Y131.96306 Z93.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1019
G0 X110.34200 Y129.25400 Z93.40000 F20000.00000
G0 X148.95300 Y129.90700 Z93.40000 F20000.00000
G0 X148.95300 Y129.90700 Z93.20000 F20000.00000
; Layers: 1020
G0 X148.95300 Y129.90700 Z93.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.97000 Y129.95799 Z93.20000 E0.09958 F2400.00000
G1 X165.73801 Y130.19099 Z93.20000 E0.45441 F2400.00000
G1 X164.84300 Y183.07100 Z93.20000 E1.74529 F2400.00000
G1 X148.05800 Y182.78700 Z93.20000 E0.55398 F2400.00000
G1 X148.95300 Y129.90700 Z93.20000 E1.74529 F2400.00000
G1 X151.66206 Y129.95279 Z93.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1021
G0 X148.95300 Y129.90700 Z93.60000 F20000.00000
G0 X110.24000 Y129.25200 Z93.60000 F20000.00000
G0 X110.24000 Y129.25200 Z93.40000 F20000.00000
G0 X110.24000 Y129.25200 Z93.20000 F20000.00000
; Layers: 1022
G0 X110.24000 Y129.25200 Z93.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.34500 Y182.13200 Z93.20000 E1.74529 F2400.00000
G1 X90.53700 Y181.81300 Z93.20000 E0.62075 F2400.00000
G1 X91.43200 Y128.93401 Z93.20000 E1.74526 F2400.00000
G1 X105.32900 Y129.16901 Z93.20000 E0.45867 F2400.00000
G1 X110.24000 Y129.25200 Z93.20000 E0.16209 F2400.00000
G1 X110.19415 Y131.96106 Z93.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1023
G0 X110.24000 Y129.25200 Z93.60000 F20000.00000
G0 X149.05499 Y129.90900 Z93.60000 F20000.00000
G0 X149.05499 Y129.90900 Z93.40000 F20000.00000
; Layers: 1024
G0 X149.05499 Y129.90900 Z93.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.99600 Y129.95900 Z93.40000 E0.09707 F2400.00000
G1 X165.84300 Y130.19299 Z93.40000 E0.45702 F2400.00000
G1 X164.94800 Y183.07300 Z93.40000 E1.74529 F2400.00000
G1 X148.16000 Y182.78900 Z93.40000 E0.55408 F2400.00000
G1 X149.05499 Y129.90900 Z93.40000 E1.74529 F2400.00000
G1 X151.76405 Y129.95506 Z93.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1025
G0 X149.05499 Y129.90900 Z93.80000 F20000.00000
G0 X110.13700 Y129.25000 Z93.80000 F20000.00000
G0 X110.13700 Y129.25000 Z93.60000 F20000.00000
G0 X110.13700 Y129.25000 Z93.40000 F20000.00000
; Layers: 1026
G0 X110.13700 Y129.25000 Z93.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.24300 Y182.13000 Z93.40000 E1.74529 F2400.00000
G1 X90.43100 Y181.81200 Z93.40000 E0.62088 F2400.00000
G1 X91.32600 Y128.93201 Z93.40000 E1.74529 F2400.00000
G1 X105.34800 Y129.16901 Z93.40000 E0.46279 F2400.00000
G1 X110.13700 Y129.25000 Z93.40000 E0.15806 F2400.00000
G1 X110.09120 Y131.95906 Z93.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1027
G0 X110.13700 Y129.25000 Z93.80000 F20000.00000
G0 X149.15700 Y129.91100 Z93.80000 F20000.00000
G0 X149.15700 Y129.91100 Z93.60000 F20000.00000
; Layers: 1028
G0 X149.15700 Y129.91100 Z93.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.02200 Y129.95900 Z93.60000 E0.09456 F2400.00000
G1 X165.94701 Y130.19501 Z93.60000 E0.45959 F2400.00000
G1 X165.05200 Y183.07401 Z93.60000 E1.74526 F2400.00000
G1 X148.26199 Y182.78999 Z93.60000 E0.55415 F2400.00000
G1 X149.15700 Y129.91100 Z93.60000 E1.74526 F2400.00000
G1 X151.86606 Y129.95639 Z93.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1029
G0 X149.15700 Y129.91100 Z94.00000 F20000.00000
G0 X110.03500 Y129.24899 Z94.00000 F20000.00000
G0 X110.03500 Y129.24899 Z93.80000 F20000.00000
G0 X110.03500 Y129.24899 Z93.60000 F20000.00000
; Layers: 1030
G0 X110.03500 Y129.24899 Z93.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.14000 Y182.12801 Z93.60000 E1.74526 F2400.00000
G1 X90.32500 Y181.81000 Z93.60000 E0.62098 F2400.00000
G1 X91.22000 Y128.92999 Z93.60000 E1.74529 F2400.00000
G1 X105.36700 Y129.17000 Z93.60000 E0.46692 F2400.00000
G1 X110.03500 Y129.24899 Z93.60000 E0.15407 F2400.00000
G1 X109.98915 Y131.95805 Z93.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1031
G0 X110.03500 Y129.24899 Z94.00000 F20000.00000
G0 X149.25800 Y129.91200 Z94.00000 F20000.00000
G0 X149.25800 Y129.91200 Z93.80000 F20000.00000
; Layers: 1032
G0 X149.25800 Y129.91200 Z93.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.04700 Y129.96001 Z93.80000 E0.09205 F2400.00000
G1 X166.05200 Y130.19701 Z93.80000 E0.46223 F2400.00000
G1 X165.15700 Y183.07600 Z93.80000 E1.74526 F2400.00000
G1 X148.36301 Y182.79201 Z93.80000 E0.55428 F2400.00000
G1 X149.25800 Y129.91200 Z93.80000 E1.74529 F2400.00000
G1 X151.96704 Y129.95863 Z93.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1033
G0 X149.25800 Y129.91200 Z94.20000 F20000.00000
G0 X109.93300 Y129.24699 Z94.20000 F20000.00000
G0 X109.93300 Y129.24699 Z94.00000 F20000.00000
G0 X109.93300 Y129.24699 Z93.80000 F20000.00000
; Layers: 1034
G0 X109.93300 Y129.24699 Z93.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.03800 Y182.12601 Z93.80000 E1.74526 F2400.00000
G1 X90.22000 Y181.80800 Z93.80000 E0.62108 F2400.00000
G1 X91.11400 Y128.92799 Z93.80000 E1.74529 F2400.00000
G1 X105.38600 Y129.17000 Z93.80000 E0.47104 F2400.00000
G1 X109.93300 Y129.24699 Z93.80000 E0.15007 F2400.00000
G1 X109.88715 Y131.95605 Z93.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1035
G0 X109.93300 Y129.24699 Z94.20000 F20000.00000
G0 X149.36000 Y129.91400 Z94.20000 F20000.00000
G0 X149.36000 Y129.91400 Z94.00000 F20000.00000
; Layers: 1036
G0 X149.36000 Y129.91400 Z94.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.07300 Y129.96001 Z94.00000 E0.08954 F2400.00000
G1 X166.15601 Y130.19800 Z94.00000 E0.46481 F2400.00000
G1 X165.26199 Y183.07800 Z94.00000 E1.74529 F2400.00000
G1 X148.46500 Y182.79401 Z94.00000 E0.55438 F2400.00000
G1 X149.36000 Y129.91400 Z94.00000 E1.74529 F2400.00000
G1 X152.06906 Y129.95994 Z94.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1037
G0 X149.36000 Y129.91400 Z94.40000 F20000.00000
G0 X109.83100 Y129.24500 Z94.40000 F20000.00000
G0 X109.83100 Y129.24500 Z94.20000 F20000.00000
G0 X109.83100 Y129.24500 Z94.00000 F20000.00000
; Layers: 1038
G0 X109.83100 Y129.24500 Z94.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.93600 Y182.12500 Z94.00000 E1.74529 F2400.00000
G1 X90.11400 Y181.80600 Z94.00000 E0.62122 F2400.00000
G1 X91.00900 Y128.92700 Z94.00000 E1.74526 F2400.00000
G1 X105.40500 Y129.17000 Z94.00000 E0.47514 F2400.00000
G1 X109.83100 Y129.24500 Z94.00000 E0.14608 F2400.00000
G1 X109.78515 Y131.95405 Z94.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1039
G0 X109.83100 Y129.24500 Z94.40000 F20000.00000
G0 X149.46201 Y129.91600 Z94.40000 F20000.00000
G0 X149.46201 Y129.91600 Z94.20000 F20000.00000
; Layers: 1040
G0 X149.46201 Y129.91600 Z94.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.09900 Y129.96001 Z94.20000 E0.08703 F2400.00000
G1 X166.26100 Y130.20000 Z94.20000 E0.46741 F2400.00000
G1 X165.36600 Y183.08000 Z94.20000 E1.74529 F2400.00000
G1 X148.56700 Y182.79500 Z94.20000 E0.55445 F2400.00000
G1 X149.46201 Y129.91600 Z94.20000 E1.74526 F2400.00000
G1 X152.09900 Y129.96001 Z94.20000 E-0.73978 F2400.00000
G1 X152.17108 Y129.96123 Z94.20000 E-0.02022 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1041
G0 X149.46201 Y129.91600 Z94.60000 F20000.00000
G0 X109.72900 Y129.24300 Z94.60000 F20000.00000
G0 X109.72900 Y129.24300 Z94.40000 F20000.00000
G0 X109.72900 Y129.24300 Z94.20000 F20000.00000
; Layers: 1042
G0 X109.72900 Y129.24300 Z94.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.83400 Y182.12300 Z94.20000 E1.74529 F2400.00000
G1 X90.00800 Y181.80400 Z94.20000 E0.62135 F2400.00000
G1 X90.90300 Y128.92500 Z94.20000 E1.74526 F2400.00000
G1 X105.42400 Y129.17101 Z94.20000 E0.47926 F2400.00000
G1 X109.72900 Y129.24300 Z94.20000 E0.14208 F2400.00000
G1 X109.68315 Y131.95206 Z94.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1043
G0 X109.72900 Y129.24300 Z94.60000 F20000.00000
G0 X149.56400 Y129.91800 Z94.60000 F20000.00000
G0 X149.56400 Y129.91800 Z94.40000 F20000.00000
; Layers: 1044
G0 X149.56400 Y129.91800 Z94.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.12500 Y129.96100 Z94.40000 E0.08453 F2400.00000
G1 X166.36600 Y130.20200 Z94.40000 E0.47002 F2400.00000
G1 X165.47099 Y183.08099 Z94.40000 E1.74526 F2400.00000
G1 X148.66901 Y182.79700 Z94.40000 E0.55454 F2400.00000
G1 X149.56400 Y129.91800 Z94.40000 E1.74526 F2400.00000
G1 X152.12500 Y129.96100 Z94.40000 E-0.71846 F2400.00000
G1 X152.27306 Y129.96350 Z94.40000 E-0.04154 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1045
G0 X149.56400 Y129.91800 Z94.80000 F20000.00000
G0 X109.62700 Y129.24200 Z94.80000 F20000.00000
G0 X109.62700 Y129.24200 Z94.60000 F20000.00000
G0 X109.62700 Y129.24200 Z94.40000 F20000.00000
; Layers: 1046
G0 X109.62700 Y129.24200 Z94.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.73200 Y182.12100 Z94.40000 E1.74526 F2400.00000
G1 X89.90200 Y181.80299 Z94.40000 E0.62148 F2400.00000
G1 X90.79700 Y128.92300 Z94.40000 E1.74529 F2400.00000
G1 X105.44300 Y129.17101 Z94.40000 E0.48339 F2400.00000
G1 X109.62700 Y129.24200 Z94.40000 E0.13809 F2400.00000
G1 X109.58115 Y131.95106 Z94.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1047
G0 X109.62700 Y129.24200 Z94.80000 F20000.00000
G0 X149.66499 Y129.91901 Z94.80000 F20000.00000
G0 X149.66499 Y129.91901 Z94.60000 F20000.00000
; Layers: 1048
G0 X149.66499 Y129.91901 Z94.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.15100 Y129.96100 Z94.60000 E0.08205 F2400.00000
G1 X166.47000 Y130.20399 Z94.60000 E0.47260 F2400.00000
G1 X165.57500 Y183.08299 Z94.60000 E1.74526 F2400.00000
G1 X148.77000 Y182.79900 Z94.60000 E0.55464 F2400.00000
G1 X149.66499 Y129.91901 Z94.60000 E1.74529 F2400.00000
G1 X152.15100 Y129.96100 Z94.60000 E-0.69742 F2400.00000
G1 X152.37405 Y129.96478 Z94.60000 E-0.06258 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1049
G0 X149.66499 Y129.91901 Z95.00000 F20000.00000
G0 X109.52500 Y129.24001 Z95.00000 F20000.00000
G0 X109.52500 Y129.24001 Z94.80000 F20000.00000
G0 X109.52500 Y129.24001 Z94.60000 F20000.00000
; Layers: 1050
G0 X109.52500 Y129.24001 Z94.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.63000 Y182.12000 Z94.60000 E1.74529 F2400.00000
G1 X89.79600 Y181.80099 Z94.60000 E0.62161 F2400.00000
G1 X90.69100 Y128.92101 Z94.60000 E1.74529 F2400.00000
G1 X105.46200 Y129.17101 Z94.60000 E0.48751 F2400.00000
G1 X109.52500 Y129.24001 Z94.60000 E0.13410 F2400.00000
G1 X109.47915 Y131.94906 Z94.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1051
G0 X109.52500 Y129.24001 Z95.00000 F20000.00000
G0 X149.76700 Y129.92101 Z95.00000 F20000.00000
G0 X149.76700 Y129.92101 Z94.80000 F20000.00000
; Layers: 1052
G0 X149.76700 Y129.92101 Z94.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.17700 Y129.96201 Z94.80000 E0.07954 F2400.00000
G1 X166.57500 Y130.20500 Z94.80000 E0.47520 F2400.00000
G1 X165.67999 Y183.08501 Z94.80000 E1.74529 F2400.00000
G1 X148.87199 Y182.80099 Z94.80000 E0.55474 F2400.00000
G1 X149.76700 Y129.92101 Z94.80000 E1.74529 F2400.00000
G1 X152.17700 Y129.96201 Z94.80000 E-0.67610 F2400.00000
G1 X152.47605 Y129.96705 Z94.80000 E-0.08390 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1053
G0 X149.76700 Y129.92101 Z95.20000 F20000.00000
G0 X109.42300 Y129.23801 Z95.20000 F20000.00000
G0 X109.42300 Y129.23801 Z95.00000 F20000.00000
G0 X109.42300 Y129.23801 Z94.80000 F20000.00000
; Layers: 1054
G0 X109.42300 Y129.23801 Z94.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.52800 Y182.11800 Z94.80000 E1.74529 F2400.00000
G1 X89.69000 Y181.79900 Z94.80000 E0.62174 F2400.00000
G1 X90.58500 Y128.91901 Z94.80000 E1.74529 F2400.00000
G1 X105.48000 Y129.17200 Z94.80000 E0.49161 F2400.00000
G1 X109.42300 Y129.23801 Z94.80000 E0.13014 F2400.00000
G1 X109.37715 Y131.94707 Z94.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1055
G0 X109.42300 Y129.23801 Z95.20000 F20000.00000
G0 X149.86900 Y129.92300 Z95.20000 F20000.00000
G0 X149.86900 Y129.92300 Z95.00000 F20000.00000
; Layers: 1056
G0 X149.86900 Y129.92300 Z95.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.20300 Y129.96201 Z95.00000 E0.07703 F2400.00000
G1 X166.67999 Y130.20700 Z95.00000 E0.47781 F2400.00000
G1 X165.78500 Y183.08701 Z95.00000 E1.74529 F2400.00000
G1 X148.97400 Y182.80200 Z95.00000 E0.55484 F2400.00000
G1 X149.86900 Y129.92300 Z95.00000 E1.74526 F2400.00000
G1 X152.20300 Y129.96201 Z95.00000 E-0.65478 F2400.00000
G1 X152.57807 Y129.96835 Z95.00000 E-0.10522 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1057
G0 X149.86900 Y129.92300 Z95.40000 F20000.00000
G0 X109.32100 Y129.23700 Z95.40000 F20000.00000
G0 X109.32100 Y129.23700 Z95.20000 F20000.00000
G0 X109.32100 Y129.23700 Z95.00000 F20000.00000
; Layers: 1058
G0 X109.32100 Y129.23700 Z95.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.42600 Y182.11600 Z95.00000 E1.74526 F2400.00000
G1 X89.58400 Y181.79700 Z95.00000 E0.62188 F2400.00000
G1 X90.47900 Y128.91800 Z95.00000 E1.74526 F2400.00000
G1 X105.49900 Y129.17200 Z95.00000 E0.49573 F2400.00000
G1 X109.32100 Y129.23700 Z95.00000 E0.12614 F2400.00000
G1 X109.27515 Y131.94606 Z95.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1059
G0 X109.32100 Y129.23700 Z95.40000 F20000.00000
G0 X149.97099 Y129.92400 Z95.40000 F20000.00000
G0 X149.97099 Y129.92400 Z95.20000 F20000.00000
; Layers: 1060
G0 X149.97099 Y129.92400 Z95.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.22800 Y129.96300 Z95.20000 E0.07449 F2400.00000
G1 X166.78400 Y130.20900 Z95.20000 E0.48042 F2400.00000
G1 X165.88901 Y183.08900 Z95.20000 E1.74529 F2400.00000
G1 X149.07600 Y182.80400 Z95.20000 E0.55491 F2400.00000
G1 X149.97099 Y129.92400 Z95.20000 E1.74529 F2400.00000
G1 X152.22800 Y129.96300 Z95.20000 E-0.63318 F2400.00000
G1 X152.68004 Y129.97064 Z95.20000 E-0.12682 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1061
G0 X149.97099 Y129.92400 Z95.60000 F20000.00000
G0 X109.21900 Y129.23500 Z95.60000 F20000.00000
G0 X109.21900 Y129.23500 Z95.40000 F20000.00000
G0 X109.21900 Y129.23500 Z95.20000 F20000.00000
; Layers: 1062
G0 X109.21900 Y129.23500 Z95.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.32400 Y182.11400 Z95.20000 E1.74526 F2400.00000
G1 X89.47900 Y181.79500 Z95.20000 E0.62197 F2400.00000
G1 X90.37400 Y128.91600 Z95.20000 E1.74526 F2400.00000
G1 X105.51800 Y129.17200 Z95.20000 E0.49982 F2400.00000
G1 X109.21900 Y129.23500 Z95.20000 E0.12215 F2400.00000
G1 X109.17315 Y131.94406 Z95.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1063
G0 X109.21900 Y129.23500 Z95.60000 F20000.00000
G0 X150.07300 Y129.92599 Z95.60000 F20000.00000
G0 X150.07300 Y129.92599 Z95.40000 F20000.00000
; Layers: 1064
G0 X150.07300 Y129.92599 Z95.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.25400 Y129.96300 Z95.40000 E0.07198 F2400.00000
G1 X166.88901 Y130.21100 Z95.40000 E0.48302 F2400.00000
G1 X165.99400 Y183.09000 Z95.40000 E1.74526 F2400.00000
G1 X149.17799 Y182.80600 Z95.40000 E0.55501 F2400.00000
G1 X150.07300 Y129.92599 Z95.40000 E1.74529 F2400.00000
G1 X152.25400 Y129.96300 Z95.40000 E-0.61186 F2400.00000
G1 X152.78206 Y129.97195 Z95.40000 E-0.14814 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1065
G0 X150.07300 Y129.92599 Z95.80000 F20000.00000
G0 X109.11700 Y129.23300 Z95.80000 F20000.00000
G0 X109.11700 Y129.23300 Z95.60000 F20000.00000
G0 X109.11700 Y129.23300 Z95.40000 F20000.00000
; Layers: 1066
G0 X109.11700 Y129.23300 Z95.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.22200 Y182.11301 Z95.40000 E1.74529 F2400.00000
G1 X89.37300 Y181.79401 Z95.40000 E0.62211 F2400.00000
G1 X90.26800 Y128.91400 Z95.40000 E1.74529 F2400.00000
G1 X105.53700 Y129.17200 Z95.40000 E0.50395 F2400.00000
G1 X109.11700 Y129.23300 Z95.40000 E0.11816 F2400.00000
G1 X109.07115 Y131.94206 Z95.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1067
G0 X109.11700 Y129.23300 Z95.80000 F20000.00000
G0 X150.17400 Y129.92799 Z95.80000 F20000.00000
G0 X150.17400 Y129.92799 Z95.60000 F20000.00000
; Layers: 1068
G0 X150.17400 Y129.92799 Z95.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.28000 Y129.96400 Z95.60000 E0.06951 F2400.00000
G1 X166.99300 Y130.21300 Z95.60000 E0.48560 F2400.00000
G1 X166.09801 Y183.09200 Z95.60000 E1.74526 F2400.00000
G1 X149.27901 Y182.80701 Z95.60000 E0.55511 F2400.00000
G1 X150.17400 Y129.92799 Z95.60000 E1.74526 F2400.00000
G1 X152.28000 Y129.96400 Z95.60000 E-0.59082 F2400.00000
G1 X152.88305 Y129.97421 Z95.60000 E-0.16918 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1069
G0 X150.17400 Y129.92799 Z96.00000 F20000.00000
G0 X109.01500 Y129.23100 Z96.00000 F20000.00000
G0 X109.01500 Y129.23100 Z95.80000 F20000.00000
G0 X109.01500 Y129.23100 Z95.60000 F20000.00000
; Layers: 1070
G0 X109.01500 Y129.23100 Z95.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.12000 Y182.11099 Z95.60000 E1.74529 F2400.00000
G1 X89.26700 Y181.79201 Z95.60000 E0.62224 F2400.00000
G1 X90.16200 Y128.91200 Z95.60000 E1.74529 F2400.00000
G1 X105.55600 Y129.17300 Z95.60000 E0.50807 F2400.00000
G1 X109.01500 Y129.23100 Z95.60000 E0.11416 F2400.00000
G1 X108.96915 Y131.94006 Z95.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1071
G0 X109.01500 Y129.23100 Z96.00000 F20000.00000
G0 X150.27600 Y129.92999 Z96.00000 F20000.00000
G0 X150.27600 Y129.92999 Z95.80000 F20000.00000
; Layers: 1072
G0 X150.27600 Y129.92999 Z95.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.30600 Y129.96400 Z95.80000 E0.06700 F2400.00000
G1 X167.09801 Y130.21400 Z95.80000 E0.48821 F2400.00000
G1 X166.20300 Y183.09399 Z95.80000 E1.74529 F2400.00000
G1 X149.38100 Y182.80901 Z95.80000 E0.55521 F2400.00000
G1 X150.27600 Y129.92999 Z95.80000 E1.74526 F2400.00000
G1 X152.30600 Y129.96400 Z95.80000 E-0.56949 F2400.00000
G1 X152.98507 Y129.97548 Z95.80000 E-0.19051 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1073
G0 X150.27600 Y129.92999 Z96.20000 F20000.00000
G0 X108.91300 Y129.23000 Z96.20000 F20000.00000
G0 X108.91300 Y129.23000 Z96.00000 F20000.00000
G0 X108.91300 Y129.23000 Z95.80000 F20000.00000
; Layers: 1074
G0 X108.91300 Y129.23000 Z95.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.01800 Y182.10899 Z95.80000 E1.74526 F2400.00000
G1 X89.16100 Y181.78999 Z95.80000 E0.62237 F2400.00000
G1 X90.05600 Y128.91000 Z95.80000 E1.74529 F2400.00000
G1 X105.57500 Y129.17300 Z95.80000 E0.51220 F2400.00000
G1 X108.91300 Y129.23000 Z95.80000 E0.11017 F2400.00000
G1 X108.86715 Y131.93906 Z95.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1075
G0 X108.91300 Y129.23000 Z96.20000 F20000.00000
G0 X150.37801 Y129.93100 Z96.20000 F20000.00000
G0 X150.37801 Y129.93100 Z96.00000 F20000.00000
; Layers: 1076
G0 X150.37801 Y129.93100 Z96.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.33200 Y129.96400 Z96.00000 E0.06449 F2400.00000
G1 X167.20300 Y130.21600 Z96.00000 E0.49081 F2400.00000
G1 X166.30800 Y183.09599 Z96.00000 E1.74529 F2400.00000
G1 X149.48300 Y182.81100 Z96.00000 E0.55530 F2400.00000
G1 X150.37801 Y129.93100 Z96.00000 E1.74529 F2400.00000
G1 X152.33200 Y129.96400 Z96.00000 E-0.54817 F2400.00000
G1 X153.08707 Y129.97680 Z96.00000 E-0.21183 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1077
G0 X150.37801 Y129.93100 Z96.40000 F20000.00000
G0 X108.81100 Y129.22800 Z96.40000 F20000.00000
G0 X108.81100 Y129.22800 Z96.20000 F20000.00000
G0 X108.81100 Y129.22800 Z96.00000 F20000.00000
; Layers: 1078
G0 X108.81100 Y129.22800 Z96.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.91600 Y182.10699 Z96.00000 E1.74526 F2400.00000
G1 X89.05500 Y181.78799 Z96.00000 E0.62250 F2400.00000
G1 X89.95000 Y128.90900 Z96.00000 E1.74526 F2400.00000
G1 X105.59400 Y129.17300 Z96.00000 E0.51633 F2400.00000
G1 X108.81100 Y129.22800 Z96.00000 E0.10618 F2400.00000
G1 X108.76515 Y131.93706 Z96.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1079
G0 X108.81100 Y129.22800 Z96.40000 F20000.00000
G0 X150.48000 Y129.93300 Z96.40000 F20000.00000
G0 X150.48000 Y129.93300 Z96.20000 F20000.00000
; Layers: 1080
G0 X150.48000 Y129.93300 Z96.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.35800 Y129.96500 Z96.20000 E0.06198 F2400.00000
G1 X167.30701 Y130.21800 Z96.20000 E0.49339 F2400.00000
G1 X166.41200 Y183.09700 Z96.20000 E1.74526 F2400.00000
G1 X149.58501 Y182.81300 Z96.20000 E0.55537 F2400.00000
G1 X150.48000 Y129.93300 Z96.20000 E1.74529 F2400.00000
G1 X152.35800 Y129.96500 Z96.20000 E-0.52686 F2400.00000
G1 X153.18905 Y129.97906 Z96.20000 E-0.23314 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1081
G0 X150.48000 Y129.93300 Z96.60000 F20000.00000
G0 X108.70900 Y129.22600 Z96.60000 F20000.00000
G0 X108.70900 Y129.22600 Z96.40000 F20000.00000
G0 X108.70900 Y129.22600 Z96.20000 F20000.00000
; Layers: 1082
G0 X108.70900 Y129.22600 Z96.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.81400 Y182.10600 Z96.20000 E1.74529 F2400.00000
G1 X88.94900 Y181.78600 Z96.20000 E0.62263 F2400.00000
G1 X89.84400 Y128.90700 Z96.20000 E1.74526 F2400.00000
G1 X105.61200 Y129.17400 Z96.20000 E0.52042 F2400.00000
G1 X108.70900 Y129.22600 Z96.20000 E0.10222 F2400.00000
G1 X108.66315 Y131.93506 Z96.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1083
G0 X108.70900 Y129.22600 Z96.60000 F20000.00000
G0 X150.58099 Y129.93500 Z96.60000 F20000.00000
G0 X150.58099 Y129.93500 Z96.40000 F20000.00000
; Layers: 1084
G0 X150.58099 Y129.93500 Z96.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.38300 Y129.96500 Z96.40000 E0.05947 F2400.00000
G1 X167.41200 Y130.22000 Z96.40000 E0.49603 F2400.00000
G1 X166.51700 Y183.09900 Z96.40000 E1.74526 F2400.00000
G1 X149.68600 Y182.81400 Z96.40000 E0.55550 F2400.00000
G1 X150.58099 Y129.93500 Z96.40000 E1.74526 F2400.00000
G1 X152.38300 Y129.96500 Z96.40000 E-0.50553 F2400.00000
G1 X153.29006 Y129.98039 Z96.40000 E-0.25447 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1085
G0 X150.58099 Y129.93500 Z96.80000 F20000.00000
G0 X108.60700 Y129.22400 Z96.80000 F20000.00000
G0 X108.60700 Y129.22400 Z96.60000 F20000.00000
G0 X108.60700 Y129.22400 Z96.40000 F20000.00000
; Layers: 1086
G0 X108.60700 Y129.22400 Z96.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.71200 Y182.10400 Z96.40000 E1.74529 F2400.00000
G1 X88.84400 Y181.78500 Z96.40000 E0.62273 F2400.00000
G1 X89.73900 Y128.90500 Z96.40000 E1.74529 F2400.00000
G1 X105.63100 Y129.17400 Z96.40000 E0.52451 F2400.00000
G1 X108.60700 Y129.22400 Z96.40000 E0.09822 F2400.00000
G1 X108.56115 Y131.93306 Z96.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1087
G0 X108.60700 Y129.22400 Z96.80000 F20000.00000
G0 X150.68300 Y129.93700 Z96.80000 F20000.00000
G0 X150.68300 Y129.93700 Z96.60000 F20000.00000
; Layers: 1088
G0 X150.68300 Y129.93700 Z96.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.40900 Y129.96600 Z96.60000 E0.05697 F2400.00000
G1 X167.51601 Y130.22099 Z96.60000 E0.49860 F2400.00000
G1 X166.62199 Y183.10100 Z96.60000 E1.74529 F2400.00000
G1 X149.78799 Y182.81599 Z96.60000 E0.55560 F2400.00000
G1 X150.68300 Y129.93700 Z96.60000 E1.74526 F2400.00000
G1 X152.40900 Y129.96600 Z96.60000 E-0.48421 F2400.00000
G1 X153.39206 Y129.98260 Z96.60000 E-0.27579 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1089
G0 X150.68300 Y129.93700 Z97.00000 F20000.00000
G0 X108.50400 Y129.22301 Z97.00000 F20000.00000
G0 X108.50400 Y129.22301 Z96.80000 F20000.00000
G0 X108.50400 Y129.22301 Z96.60000 F20000.00000
; Layers: 1090
G0 X108.50400 Y129.22301 Z96.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.61000 Y182.10201 Z96.60000 E1.74526 F2400.00000
G1 X88.73800 Y181.78300 Z96.60000 E0.62287 F2400.00000
G1 X89.63300 Y128.90300 Z96.60000 E1.74529 F2400.00000
G1 X105.65000 Y129.17400 Z96.60000 E0.52864 F2400.00000
G1 X108.50400 Y129.22301 Z96.60000 E0.09420 F2400.00000
G1 X108.45820 Y131.93207 Z96.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1091
G0 X108.50400 Y129.22301 Z97.00000 F20000.00000
G0 X150.78500 Y129.93800 Z97.00000 F20000.00000
G0 X150.78500 Y129.93800 Z96.80000 F20000.00000
; Layers: 1092
G0 X150.78500 Y129.93800 Z96.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.43500 Y129.96600 Z96.80000 E0.05446 F2400.00000
G1 X167.62100 Y130.22301 Z96.80000 E0.50121 F2400.00000
G1 X166.72600 Y183.10300 Z96.80000 E1.74529 F2400.00000
G1 X149.89000 Y182.81799 Z96.80000 E0.55567 F2400.00000
G1 X150.78500 Y129.93800 Z96.80000 E1.74529 F2400.00000
G1 X152.43500 Y129.96600 Z96.80000 E-0.46289 F2400.00000
G1 X153.49406 Y129.98393 Z96.80000 E-0.29711 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1093
G0 X150.78500 Y129.93800 Z97.20000 F20000.00000
G0 X108.40200 Y129.22099 Z97.20000 F20000.00000
G0 X108.40200 Y129.22099 Z97.00000 F20000.00000
G0 X108.40200 Y129.22099 Z96.80000 F20000.00000
; Layers: 1094
G0 X108.40200 Y129.22099 Z96.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.50800 Y182.10100 Z96.80000 E1.74529 F2400.00000
G1 X88.63200 Y181.78101 Z96.80000 E0.62300 F2400.00000
G1 X89.52700 Y128.90199 Z96.80000 E1.74526 F2400.00000
G1 X105.66900 Y129.17500 Z96.80000 E0.53276 F2400.00000
G1 X108.40200 Y129.22099 Z96.80000 E0.09020 F2400.00000
G1 X108.35620 Y131.93005 Z96.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1095
G0 X108.40200 Y129.22099 Z97.20000 F20000.00000
G0 X150.88699 Y129.94000 Z97.20000 F20000.00000
G0 X150.88699 Y129.94000 Z97.00000 F20000.00000
; Layers: 1096
G0 X150.88699 Y129.94000 Z97.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.46100 Y129.96700 Z97.00000 E0.05195 F2400.00000
G1 X167.72600 Y130.22501 Z97.00000 E0.50382 F2400.00000
G1 X166.83099 Y183.10500 Z97.00000 E1.74529 F2400.00000
G1 X149.99200 Y182.82001 Z97.00000 E0.55577 F2400.00000
G1 X150.88699 Y129.94000 Z97.00000 E1.74529 F2400.00000
G1 X152.46100 Y129.96700 Z97.00000 E-0.44157 F2400.00000
G1 X153.59605 Y129.98618 Z97.00000 E-0.31843 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1097
G0 X150.88699 Y129.94000 Z97.40000 F20000.00000
G0 X108.30000 Y129.21899 Z97.40000 F20000.00000
G0 X108.30000 Y129.21899 Z97.20000 F20000.00000
G0 X108.30000 Y129.21899 Z97.00000 F20000.00000
; Layers: 1098
G0 X108.30000 Y129.21899 Z97.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.40500 Y182.09900 Z97.00000 E1.74529 F2400.00000
G1 X88.52600 Y181.77901 Z97.00000 E0.62310 F2400.00000
G1 X89.42100 Y128.89999 Z97.00000 E1.74526 F2400.00000
G1 X105.68800 Y129.17500 Z97.00000 E0.53689 F2400.00000
G1 X108.30000 Y129.21899 Z97.00000 E0.08621 F2400.00000
G1 X108.25415 Y131.92805 Z97.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1099
G0 X108.30000 Y129.21899 Z97.40000 F20000.00000
G0 X150.98900 Y129.94200 Z97.40000 F20000.00000
G0 X150.98900 Y129.94200 Z97.20000 F20000.00000
; Layers: 1100
G0 X150.98900 Y129.94200 Z97.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.48700 Y129.96700 Z97.20000 E0.04944 F2400.00000
G1 X167.83000 Y130.22701 Z97.20000 E0.50639 F2400.00000
G1 X166.93500 Y183.10600 Z97.20000 E1.74526 F2400.00000
G1 X150.09399 Y182.82100 Z97.20000 E0.55583 F2400.00000
G1 X150.98900 Y129.94200 Z97.20000 E1.74526 F2400.00000
G1 X152.48700 Y129.96700 Z97.20000 E-0.42025 F2400.00000
G1 X153.69806 Y129.98752 Z97.20000 E-0.33975 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1101
G0 X150.98900 Y129.94200 Z97.60000 F20000.00000
G0 X108.19800 Y129.21800 Z97.60000 F20000.00000
G0 X108.19800 Y129.21800 Z97.40000 F20000.00000
G0 X108.19800 Y129.21800 Z97.20000 F20000.00000
; Layers: 1102
G0 X108.19800 Y129.21800 Z97.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.30300 Y182.09700 Z97.20000 E1.74526 F2400.00000
G1 X88.42000 Y181.77800 Z97.20000 E0.62323 F2400.00000
G1 X89.31500 Y128.89799 Z97.20000 E1.74529 F2400.00000
G1 X105.70700 Y129.17500 Z97.20000 E0.54101 F2400.00000
G1 X108.19800 Y129.21800 Z97.20000 E0.08222 F2400.00000
G1 X108.15215 Y131.92706 Z97.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1103
G0 X108.19800 Y129.21800 Z97.60000 F20000.00000
G0 X151.09000 Y129.94299 Z97.60000 F20000.00000
G0 X151.09000 Y129.94299 Z97.40000 F20000.00000
; Layers: 1104
G0 X151.09000 Y129.94299 Z97.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.51300 Y129.96700 Z97.40000 E0.04697 F2400.00000
G1 X167.93500 Y130.22800 Z97.40000 E0.50900 F2400.00000
G1 X167.03999 Y183.10800 Z97.40000 E1.74529 F2400.00000
G1 X150.19501 Y182.82300 Z97.40000 E0.55596 F2400.00000
G1 X151.09000 Y129.94299 Z97.40000 E1.74529 F2400.00000
G1 X152.51300 Y129.96700 Z97.40000 E-0.39921 F2400.00000
G1 X153.79906 Y129.98876 Z97.40000 E-0.36079 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1105
G0 X151.09000 Y129.94299 Z97.80000 F20000.00000
G0 X108.09600 Y129.21600 Z97.80000 F20000.00000
G0 X108.09600 Y129.21600 Z97.60000 F20000.00000
G0 X108.09600 Y129.21600 Z97.40000 F20000.00000
; Layers: 1106
G0 X108.09600 Y129.21600 Z97.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.20100 Y182.09500 Z97.40000 E1.74526 F2400.00000
G1 X88.31400 Y181.77600 Z97.40000 E0.62336 F2400.00000
G1 X89.20900 Y128.89600 Z97.40000 E1.74529 F2400.00000
G1 X105.72600 Y129.17599 Z97.40000 E0.54514 F2400.00000
G1 X108.09600 Y129.21600 Z97.40000 E0.07822 F2400.00000
G1 X108.05015 Y131.92506 Z97.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1107
G0 X108.09600 Y129.21600 Z97.80000 F20000.00000
G0 X151.19200 Y129.94501 Z97.80000 F20000.00000
G0 X151.19200 Y129.94501 Z97.60000 F20000.00000
; Layers: 1108
G0 X151.19200 Y129.94501 Z97.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.53799 Y129.96800 Z97.60000 E0.04442 F2400.00000
G1 X168.03900 Y130.23000 Z97.60000 E0.51161 F2400.00000
G1 X167.14500 Y183.11000 Z97.60000 E1.74529 F2400.00000
G1 X150.29700 Y182.82500 Z97.60000 E0.55606 F2400.00000
G1 X151.19200 Y129.94501 Z97.60000 E1.74529 F2400.00000
G1 X152.53799 Y129.96800 Z97.60000 E-0.37761 F2400.00000
G1 X153.90106 Y129.99104 Z97.60000 E-0.38239 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1109
G0 X151.19200 Y129.94501 Z98.00000 F20000.00000
G0 X107.99400 Y129.21400 Z98.00000 F20000.00000
G0 X107.99400 Y129.21400 Z97.80000 F20000.00000
G0 X107.99400 Y129.21400 Z97.60000 F20000.00000
; Layers: 1110
G0 X107.99400 Y129.21400 Z97.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.09900 Y182.09399 Z97.60000 E1.74529 F2400.00000
G1 X88.20900 Y181.77400 Z97.60000 E0.62346 F2400.00000
G1 X89.10400 Y128.89400 Z97.60000 E1.74529 F2400.00000
G1 X105.74500 Y129.17599 Z97.60000 E0.54923 F2400.00000
G1 X107.99400 Y129.21400 Z97.60000 E0.07423 F2400.00000
G1 X107.94815 Y131.92306 Z97.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1111
G0 X107.99400 Y129.21400 Z98.00000 F20000.00000
G0 X151.29401 Y129.94701 Z98.00000 F20000.00000
G0 X151.29401 Y129.94701 Z97.80000 F20000.00000
; Layers: 1112
G0 X151.29401 Y129.94701 Z97.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.56400 Y129.96800 Z97.80000 E0.04192 F2400.00000
G1 X168.14400 Y130.23199 Z97.80000 E0.51421 F2400.00000
G1 X167.24899 Y183.11200 Z97.80000 E1.74529 F2400.00000
G1 X150.39900 Y182.82600 Z97.80000 E0.55613 F2400.00000
G1 X151.29401 Y129.94701 Z97.80000 E1.74526 F2400.00000
G1 X152.56400 Y129.96800 Z97.80000 E-0.35628 F2400.00000
G1 X154.00307 Y129.99239 Z97.80000 E-0.40372 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1113
G0 X151.29401 Y129.94701 Z98.20000 F20000.00000
G0 X107.89200 Y129.21201 Z98.20000 F20000.00000
G0 X107.89200 Y129.21201 Z98.00000 F20000.00000
G0 X107.89200 Y129.21201 Z97.80000 F20000.00000
; Layers: 1114
G0 X107.89200 Y129.21201 Z97.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.99700 Y182.09200 Z97.80000 E1.74529 F2400.00000
G1 X88.10300 Y181.77200 Z97.80000 E0.62359 F2400.00000
G1 X88.99800 Y128.89301 Z97.80000 E1.74526 F2400.00000
G1 X105.76300 Y129.17599 Z97.80000 E0.55332 F2400.00000
G1 X107.89200 Y129.21201 Z97.80000 E0.07027 F2400.00000
G1 X107.84615 Y131.92107 Z97.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1115
G0 X107.89200 Y129.21201 Z98.20000 F20000.00000
G0 X151.39600 Y129.94901 Z98.20000 F20000.00000
G0 X151.39600 Y129.94901 Z98.00000 F20000.00000
; Layers: 1116
G0 X151.39600 Y129.94901 Z98.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.59000 Y129.96899 Z98.00000 E0.03941 F2400.00000
G1 X168.24899 Y130.23399 Z98.00000 E0.51682 F2400.00000
G1 X167.35400 Y183.11301 Z98.00000 E1.74526 F2400.00000
G1 X150.50101 Y182.82800 Z98.00000 E0.55623 F2400.00000
G1 X151.39600 Y129.94901 Z98.00000 E1.74526 F2400.00000
G1 X152.59000 Y129.96899 Z98.00000 E-0.33496 F2400.00000
G1 X154.10506 Y129.99463 Z98.00000 E-0.42504 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1117
G0 X151.39600 Y129.94901 Z98.40000 F20000.00000
G0 X107.79000 Y129.21100 Z98.40000 F20000.00000
G0 X107.79000 Y129.21100 Z98.20000 F20000.00000
G0 X107.79000 Y129.21100 Z98.00000 F20000.00000
; Layers: 1118
G0 X107.79000 Y129.21100 Z98.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.89500 Y182.09000 Z98.00000 E1.74526 F2400.00000
G1 X87.99700 Y181.77000 Z98.00000 E0.62372 F2400.00000
G1 X88.89200 Y128.89101 Z98.00000 E1.74526 F2400.00000
G1 X105.78200 Y129.17700 Z98.00000 E0.55745 F2400.00000
G1 X107.79000 Y129.21100 Z98.00000 E0.06627 F2400.00000
G1 X107.74415 Y131.92006 Z98.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1119
G0 X107.79000 Y129.21100 Z98.40000 F20000.00000
G0 X151.49699 Y129.95000 Z98.40000 F20000.00000
G0 X151.49699 Y129.95000 Z98.20000 F20000.00000
; Layers: 1120
G0 X151.49699 Y129.95000 Z98.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.61600 Y129.96899 Z98.20000 E0.03693 F2400.00000
G1 X168.35300 Y130.23599 Z98.20000 E0.51940 F2400.00000
G1 X167.45799 Y183.11501 Z98.20000 E1.74526 F2400.00000
G1 X150.60201 Y182.83000 Z98.20000 E0.55633 F2400.00000
G1 X151.49699 Y129.95000 Z98.20000 E1.74529 F2400.00000
G1 X152.61600 Y129.96899 Z98.20000 E-0.31393 F2400.00000
G1 X154.20605 Y129.99597 Z98.20000 E-0.44607 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1121
G0 X151.49699 Y129.95000 Z98.60000 F20000.00000
G0 X107.68800 Y129.20900 Z98.60000 F20000.00000
G0 X107.68800 Y129.20900 Z98.40000 F20000.00000
G0 X107.68800 Y129.20900 Z98.20000 F20000.00000
; Layers: 1122
G0 X107.68800 Y129.20900 Z98.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.79300 Y182.08800 Z98.20000 E1.74526 F2400.00000
G1 X87.89100 Y181.76900 Z98.20000 E0.62385 F2400.00000
G1 X88.78600 Y128.88901 Z98.20000 E1.74529 F2400.00000
G1 X105.80100 Y129.17700 Z98.20000 E0.56158 F2400.00000
G1 X107.68800 Y129.20900 Z98.20000 E0.06228 F2400.00000
G1 X107.64215 Y131.91806 Z98.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1123
G0 X107.68800 Y129.20900 Z98.60000 F20000.00000
G0 X151.59900 Y129.95200 Z98.60000 F20000.00000
G0 X151.59900 Y129.95200 Z98.40000 F20000.00000
; Layers: 1124
G0 X151.59900 Y129.95200 Z98.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.64200 Y129.97000 Z98.40000 E0.03442 F2400.00000
G1 X168.45799 Y130.23700 Z98.40000 E0.52200 F2400.00000
G1 X167.56300 Y183.11700 Z98.40000 E1.74529 F2400.00000
G1 X150.70399 Y182.83200 Z98.40000 E0.55643 F2400.00000
G1 X151.59900 Y129.95200 Z98.40000 E1.74529 F2400.00000
G1 X152.64200 Y129.97000 Z98.40000 E-0.29260 F2400.00000
G1 X154.30805 Y129.99813 Z98.40000 E-0.46740 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1125
G0 X151.59900 Y129.95200 Z98.80000 F20000.00000
G0 X107.58600 Y129.20700 Z98.80000 F20000.00000
G0 X107.58600 Y129.20700 Z98.60000 F20000.00000
G0 X107.58600 Y129.20700 Z98.40000 F20000.00000
; Layers: 1126
G0 X107.58600 Y129.20700 Z98.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.69100 Y182.08701 Z98.40000 E1.74529 F2400.00000
G1 X87.78500 Y181.76700 Z98.40000 E0.62399 F2400.00000
G1 X88.68000 Y128.88699 Z98.40000 E1.74529 F2400.00000
G1 X105.82000 Y129.17700 Z98.40000 E0.56570 F2400.00000
G1 X107.58600 Y129.20700 Z98.40000 E0.05829 F2400.00000
G1 X107.54015 Y131.91606 Z98.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1127
G0 X107.58600 Y129.20700 Z98.80000 F20000.00000
G0 X151.70100 Y129.95399 Z98.80000 F20000.00000
G0 X151.70100 Y129.95399 Z98.60000 F20000.00000
; Layers: 1128
G0 X151.70100 Y129.95399 Z98.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.66800 Y129.97000 Z98.60000 E0.03192 F2400.00000
G1 X168.56300 Y130.23900 Z98.60000 E0.52461 F2400.00000
G1 X167.66800 Y183.11900 Z98.60000 E1.74529 F2400.00000
G1 X150.80600 Y182.83299 Z98.60000 E0.55653 F2400.00000
G1 X151.70100 Y129.95399 Z98.60000 E1.74526 F2400.00000
G1 X152.66800 Y129.97000 Z98.60000 E-0.27128 F2400.00000
G1 X154.41007 Y129.99948 Z98.60000 E-0.48872 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1129
G0 X151.70100 Y129.95399 Z99.00000 F20000.00000
G0 X107.48400 Y129.20500 Z99.00000 F20000.00000
G0 X107.48400 Y129.20500 Z98.80000 F20000.00000
G0 X107.48400 Y129.20500 Z98.60000 F20000.00000
; Layers: 1130
G0 X107.48400 Y129.20500 Z98.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.58900 Y182.08501 Z98.60000 E1.74529 F2400.00000
G1 X87.67900 Y181.76500 Z98.60000 E0.62412 F2400.00000
G1 X88.57400 Y128.88499 Z98.60000 E1.74529 F2400.00000
G1 X105.83900 Y129.17799 Z98.60000 E0.56983 F2400.00000
G1 X107.48400 Y129.20500 Z98.60000 E0.05429 F2400.00000
G1 X107.43815 Y131.91406 Z98.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1131
G0 X107.48400 Y129.20500 Z99.00000 F20000.00000
G0 X151.80299 Y129.95500 Z99.00000 F20000.00000
G0 X151.80299 Y129.95500 Z98.80000 F20000.00000
; Layers: 1132
G0 X151.80299 Y129.95500 Z98.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.69400 Y129.97099 Z98.80000 E0.02941 F2400.00000
G1 X168.66701 Y130.24100 Z98.80000 E0.52718 F2400.00000
G1 X167.77200 Y183.12000 Z98.80000 E1.74526 F2400.00000
G1 X150.90800 Y182.83501 Z98.80000 E0.55659 F2400.00000
G1 X151.80299 Y129.95500 Z98.80000 E1.74529 F2400.00000
G1 X152.69400 Y129.97099 Z98.80000 E-0.24997 F2400.00000
G1 X154.51204 Y130.00172 Z98.80000 E-0.51003 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1133
G0 X151.80299 Y129.95500 Z99.20000 F20000.00000
G0 X107.38200 Y129.20399 Z99.20000 F20000.00000
G0 X107.38200 Y129.20399 Z99.00000 F20000.00000
G0 X107.38200 Y129.20399 Z98.80000 F20000.00000
; Layers: 1134
G0 X107.38200 Y129.20399 Z98.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.48700 Y182.08299 Z98.80000 E1.74526 F2400.00000
G1 X87.57400 Y181.76300 Z98.80000 E0.62422 F2400.00000
G1 X88.46900 Y128.88400 Z98.80000 E1.74526 F2400.00000
G1 X105.85800 Y129.17799 Z98.80000 E0.57392 F2400.00000
G1 X107.38200 Y129.20399 Z98.80000 E0.05030 F2400.00000
G1 X107.33615 Y131.91305 Z98.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1135
G0 X107.38200 Y129.20399 Z99.20000 F20000.00000
G0 X151.90500 Y129.95700 Z99.20000 F20000.00000
G0 X151.90500 Y129.95700 Z99.00000 F20000.00000
; Layers: 1136
G0 X151.90500 Y129.95700 Z99.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.71899 Y129.97099 Z99.00000 E0.02687 F2400.00000
G1 X168.77200 Y130.24300 Z99.00000 E0.52983 F2400.00000
G1 X167.87700 Y183.12199 Z99.00000 E1.74526 F2400.00000
G1 X151.00999 Y182.83701 Z99.00000 E0.55669 F2400.00000
G1 X151.90500 Y129.95700 Z99.00000 E1.74529 F2400.00000
G1 X152.71899 Y129.97099 Z99.00000 E-0.22836 F2400.00000
G1 X154.61405 Y130.00310 Z99.00000 E-0.53164 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1137
G0 X151.90500 Y129.95700 Z99.40000 F20000.00000
G0 X107.28000 Y129.20200 Z99.40000 F20000.00000
G0 X107.28000 Y129.20200 Z99.20000 F20000.00000
G0 X107.28000 Y129.20200 Z99.00000 F20000.00000
; Layers: 1138
G0 X107.28000 Y129.20200 Z99.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.38500 Y182.08200 Z99.00000 E1.74529 F2400.00000
G1 X87.46800 Y181.76100 Z99.00000 E0.62435 F2400.00000
G1 X88.36300 Y128.88200 Z99.00000 E1.74526 F2400.00000
G1 X105.87700 Y129.17799 Z99.00000 E0.57804 F2400.00000
G1 X107.28000 Y129.20200 Z99.00000 E0.04631 F2400.00000
G1 X107.23415 Y131.91106 Z99.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1139
G0 X107.28000 Y129.20200 Z99.40000 F20000.00000
G0 X152.00600 Y129.95900 Z99.40000 F20000.00000
G0 X152.00600 Y129.95900 Z99.20000 F20000.00000
; Layers: 1140
G0 X152.00600 Y129.95900 Z99.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.74500 Y129.97099 Z99.20000 E0.02439 F2400.00000
G1 X168.87601 Y130.24400 Z99.20000 E0.53240 F2400.00000
G1 X167.98199 Y183.12399 Z99.20000 E1.74529 F2400.00000
G1 X151.11099 Y182.83800 Z99.20000 E0.55682 F2400.00000
G1 X152.00600 Y129.95900 Z99.20000 E1.74526 F2400.00000
G1 X152.74500 Y129.97099 Z99.20000 E-0.20732 F2400.00000
G1 X154.71506 Y130.00434 Z99.20000 E-0.55268 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1141
G0 X152.00600 Y129.95900 Z99.60000 F20000.00000
G0 X107.17800 Y129.20000 Z99.60000 F20000.00000
G0 X107.17800 Y129.20000 Z99.40000 F20000.00000
G0 X107.17800 Y129.20000 Z99.20000 F20000.00000
; Layers: 1142
G0 X107.17800 Y129.20000 Z99.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.28300 Y182.08000 Z99.20000 E1.74529 F2400.00000
G1 X87.36200 Y181.75999 Z99.20000 E0.62448 F2400.00000
G1 X88.25700 Y128.88000 Z99.20000 E1.74529 F2400.00000
G1 X105.89500 Y129.17900 Z99.20000 E0.58214 F2400.00000
G1 X107.17800 Y129.20000 Z99.20000 E0.04234 F2400.00000
G1 X107.13215 Y131.90906 Z99.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1143
G0 X107.17800 Y129.20000 Z99.60000 F20000.00000
G0 X152.10800 Y129.96100 Z99.60000 F20000.00000
G0 X152.10800 Y129.96100 Z99.40000 F20000.00000
; Layers: 1144
G0 X152.10800 Y129.96100 Z99.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.77100 Y129.97200 Z99.40000 E0.02188 F2400.00000
G1 X168.98100 Y130.24600 Z99.40000 E0.53501 F2400.00000
G1 X168.08600 Y183.12601 Z99.40000 E1.74529 F2400.00000
G1 X151.21300 Y182.84000 Z99.40000 E0.55689 F2400.00000
G1 X152.10800 Y129.96100 Z99.40000 E1.74526 F2400.00000
G1 X152.77100 Y129.97200 Z99.40000 E-0.18600 F2400.00000
G1 X154.81707 Y130.00659 Z99.40000 E-0.57400 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1145
G0 X152.10800 Y129.96100 Z99.80000 F20000.00000
G0 X107.07600 Y129.19901 Z99.80000 F20000.00000
G0 X107.07600 Y129.19901 Z99.60000 F20000.00000
G0 X107.07600 Y129.19901 Z99.40000 F20000.00000
; Layers: 1146
G0 X107.07600 Y129.19901 Z99.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.18100 Y182.07800 Z99.40000 E1.74526 F2400.00000
G1 X87.25600 Y181.75800 Z99.40000 E0.62461 F2400.00000
G1 X88.15100 Y128.87801 Z99.40000 E1.74529 F2400.00000
G1 X105.91400 Y129.17900 Z99.40000 E0.58626 F2400.00000
G1 X107.07600 Y129.19901 Z99.40000 E0.03835 F2400.00000
G1 X107.03014 Y131.90806 Z99.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1147
G0 X107.07600 Y129.19901 Z99.80000 F20000.00000
G0 X152.21001 Y129.96201 Z99.80000 F20000.00000
G0 X152.21001 Y129.96201 Z99.60000 F20000.00000
; Layers: 1148
G0 X152.21001 Y129.96201 Z99.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.79700 Y129.97200 Z99.60000 E0.01937 F2400.00000
G1 X169.08600 Y130.24800 Z99.60000 E0.53761 F2400.00000
G1 X168.19099 Y183.12801 Z99.60000 E1.74529 F2400.00000
G1 X151.31500 Y182.84200 Z99.60000 E0.55699 F2400.00000
G1 X152.21001 Y129.96201 Z99.60000 E1.74529 F2400.00000
G1 X152.79700 Y129.97200 Z99.60000 E-0.16467 F2400.00000
G1 X154.91906 Y130.00796 Z99.60000 E-0.59533 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1149
G0 X152.21001 Y129.96201 Z100.00000 F20000.00000
G0 X106.97400 Y129.19701 Z100.00000 F20000.00000
G0 X106.97400 Y129.19701 Z99.80000 F20000.00000
G0 X106.97400 Y129.19701 Z99.60000 F20000.00000
; Layers: 1150
G0 X106.97400 Y129.19701 Z99.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.07900 Y182.07600 Z99.60000 E1.74526 F2400.00000
G1 X87.15000 Y181.75600 Z99.60000 E0.62475 F2400.00000
G1 X88.04500 Y128.87601 Z99.60000 E1.74529 F2400.00000
G1 X105.93300 Y129.17900 Z99.60000 E0.59039 F2400.00000
G1 X106.97400 Y129.19701 Z99.60000 E0.03436 F2400.00000
G1 X106.92815 Y131.90607 Z99.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1151
G0 X106.97400 Y129.19701 Z100.00000 F20000.00000
G0 X152.31200 Y129.96400 Z100.00000 F20000.00000
G0 X152.31200 Y129.96400 Z99.80000 F20000.00000
; Layers: 1152
G0 X152.31200 Y129.96400 Z99.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.82300 Y129.97301 Z99.80000 E0.01687 F2400.00000
G1 X169.19000 Y130.25000 Z99.80000 E0.54019 F2400.00000
G1 X168.29500 Y183.12900 Z99.80000 E1.74526 F2400.00000
G1 X151.41701 Y182.84399 Z99.80000 E0.55705 F2400.00000
G1 X152.31200 Y129.96400 Z99.80000 E1.74529 F2400.00000
G1 X152.82300 Y129.97301 Z99.80000 E-0.14336 F2400.00000
G1 X155.02105 Y130.01021 Z99.80000 E-0.61664 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1153
G0 X152.31200 Y129.96400 Z100.20000 F20000.00000
G0 X106.87200 Y129.19501 Z100.20000 F20000.00000
G0 X106.87200 Y129.19501 Z100.00000 F20000.00000
G0 X106.87200 Y129.19501 Z99.80000 F20000.00000
; Layers: 1154
G0 X106.87200 Y129.19501 Z99.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.97700 Y182.07500 Z99.80000 E1.74529 F2400.00000
G1 X87.04400 Y181.75400 Z99.80000 E0.62488 F2400.00000
G1 X87.93900 Y128.87500 Z99.80000 E1.74526 F2400.00000
G1 X105.95200 Y129.17999 Z99.80000 E0.59451 F2400.00000
G1 X106.87200 Y129.19501 Z99.80000 E0.03036 F2400.00000
G1 X106.82615 Y131.90407 Z99.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1155
G0 X106.87200 Y129.19501 Z100.20000 F20000.00000
G0 X152.41299 Y129.96600 Z100.20000 F20000.00000
G0 X152.41299 Y129.96600 Z100.00000 F20000.00000
; Layers: 1156
G0 X152.41299 Y129.96600 Z100.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.84900 Y129.97301 Z100.00000 E0.01439 F2400.00000
G1 X169.29500 Y130.25101 Z100.00000 E0.54280 F2400.00000
G1 X168.39999 Y183.13100 Z100.00000 E1.74529 F2400.00000
G1 X151.51801 Y182.84500 Z100.00000 E0.55719 F2400.00000
G1 X152.41299 Y129.96600 Z100.00000 E1.74526 F2400.00000
G1 X152.84900 Y129.97301 Z100.00000 E-0.12232 F2400.00000
G1 X155.12206 Y130.01143 Z100.00000 E-0.63768 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1157
G0 X152.41299 Y129.96600 Z100.40000 F20000.00000
G0 X106.76900 Y129.19299 Z100.40000 F20000.00000
G0 X106.76900 Y129.19299 Z100.20000 F20000.00000
G0 X106.76900 Y129.19299 Z100.00000 F20000.00000
; Layers: 1158
G0 X106.76900 Y129.19299 Z100.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.87500 Y182.07300 Z100.00000 E1.74529 F2400.00000
G1 X86.93900 Y181.75200 Z100.00000 E0.62498 F2400.00000
G1 X87.83400 Y128.87300 Z100.00000 E1.74526 F2400.00000
G1 X105.97100 Y129.17999 Z100.00000 E0.59861 F2400.00000
G1 X106.76900 Y129.19299 Z100.00000 E0.02634 F2400.00000
G1 X106.72320 Y131.90205 Z100.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1159
G0 X106.76900 Y129.19299 Z100.40000 F20000.00000
G0 X152.51500 Y129.96800 Z100.40000 F20000.00000
G0 X152.51500 Y129.96800 Z100.20000 F20000.00000
; Layers: 1160
G0 X152.51500 Y129.96800 Z100.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.87399 Y129.97400 Z100.20000 E0.01185 F2400.00000
G1 X169.39900 Y130.25301 Z100.20000 E0.54540 F2400.00000
G1 X168.50500 Y183.13300 Z100.20000 E1.74529 F2400.00000
G1 X151.62000 Y182.84700 Z100.20000 E0.55729 F2400.00000
G1 X152.51500 Y129.96800 Z100.20000 E1.74526 F2400.00000
G1 X152.87399 Y129.97400 Z100.20000 E-0.10071 F2400.00000
G1 X155.22406 Y130.01368 Z100.20000 E-0.65929 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1161
G0 X152.51500 Y129.96800 Z100.60000 F20000.00000
G0 X106.66700 Y129.19200 Z100.60000 F20000.00000
G0 X106.66700 Y129.19200 Z100.40000 F20000.00000
G0 X106.66700 Y129.19200 Z100.20000 F20000.00000
; Layers: 1162
G0 X106.66700 Y129.19200 Z100.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.77300 Y182.07100 Z100.20000 E1.74526 F2400.00000
G1 X86.83300 Y181.75101 Z100.20000 E0.62511 F2400.00000
G1 X87.72800 Y128.87100 Z100.20000 E1.74529 F2400.00000
G1 X105.99000 Y129.17999 Z100.20000 E0.60273 F2400.00000
G1 X106.66700 Y129.19200 Z100.20000 E0.02234 F2400.00000
G1 X106.62120 Y131.90106 Z100.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1163
G0 X106.66700 Y129.19200 Z100.60000 F20000.00000
G0 X152.61700 Y129.96899 Z100.60000 F20000.00000
G0 X152.61700 Y129.96899 Z100.40000 F20000.00000
; Layers: 1164
G0 X152.61700 Y129.96899 Z100.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.89999 Y129.97400 Z100.40000 E0.00934 F2400.00000
G1 X169.50400 Y130.25500 Z100.40000 E0.54801 F2400.00000
G1 X168.60899 Y183.13499 Z100.40000 E1.74529 F2400.00000
G1 X151.72200 Y182.84900 Z100.40000 E0.55735 F2400.00000
G1 X152.61700 Y129.96899 Z100.40000 E1.74529 F2400.00000
G1 X152.89999 Y129.97400 Z100.40000 E-0.07939 F2400.00000
G1 X155.32606 Y130.01506 Z100.40000 E-0.68061 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1165
G0 X152.61700 Y129.96899 Z100.80000 F20000.00000
G0 X106.56500 Y129.19000 Z100.80000 F20000.00000
G0 X106.56500 Y129.19000 Z100.60000 F20000.00000
G0 X106.56500 Y129.19000 Z100.40000 F20000.00000
; Layers: 1166
G0 X106.56500 Y129.19000 Z100.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.67000 Y182.06900 Z100.40000 E1.74526 F2400.00000
G1 X86.72700 Y181.74899 Z100.40000 E0.62521 F2400.00000
G1 X87.62200 Y128.86900 Z100.40000 E1.74529 F2400.00000
G1 X106.00900 Y129.17999 Z100.40000 E0.60686 F2400.00000
G1 X106.56500 Y129.19000 Z100.40000 E0.01835 F2400.00000
G1 X106.51915 Y131.89906 Z100.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1167
G0 X106.56500 Y129.19000 Z100.80000 F20000.00000
G0 X152.71899 Y129.97099 Z100.80000 F20000.00000
G0 X152.71899 Y129.97099 Z100.60000 F20000.00000
; Layers: 1168
G0 X152.71899 Y129.97099 Z100.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.92599 Y129.97400 Z100.60000 E0.00683 F2400.00000
G1 X169.60899 Y130.25700 Z100.60000 E0.55062 F2400.00000
G1 X168.71400 Y183.13600 Z100.60000 E1.74526 F2400.00000
G1 X151.82401 Y182.85100 Z100.60000 E0.55745 F2400.00000
G1 X152.71899 Y129.97099 Z100.60000 E1.74529 F2400.00000
G1 X152.92599 Y129.97400 Z100.60000 E-0.05807 F2400.00000
G1 X155.42806 Y130.01644 Z100.60000 E-0.70193 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1169
G0 X152.71899 Y129.97099 Z101.00000 F20000.00000
G0 X106.46300 Y129.18800 Z101.00000 F20000.00000
G0 X106.46300 Y129.18800 Z100.80000 F20000.00000
G0 X106.46300 Y129.18800 Z100.60000 F20000.00000
; Layers: 1170
G0 X106.46300 Y129.18800 Z100.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.56800 Y182.06799 Z100.60000 E1.74529 F2400.00000
G1 X86.62100 Y181.74699 Z100.60000 E0.62534 F2400.00000
G1 X87.51600 Y128.86800 Z100.60000 E1.74526 F2400.00000
G1 X106.02800 Y129.18100 Z100.60000 E0.61098 F2400.00000
G1 X106.46300 Y129.18800 Z100.60000 E0.01436 F2400.00000
G1 X106.41715 Y131.89706 Z100.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1171
G0 X106.46300 Y129.18800 Z101.00000 F20000.00000
G0 X152.82001 Y129.97301 Z101.00000 F20000.00000
G0 X152.82001 Y129.97301 Z100.80000 F20000.00000
; Layers: 1172
G0 X152.82001 Y129.97301 Z100.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.95200 Y129.97501 Z100.80000 E0.00436 F2400.00000
G1 X169.71300 Y130.25900 Z100.80000 E0.55319 F2400.00000
G1 X168.81799 Y183.13800 Z100.80000 E1.74526 F2400.00000
G1 X151.92599 Y182.85201 Z100.80000 E0.55752 F2400.00000
G1 X152.82001 Y129.97301 Z100.80000 E1.74526 F2400.00000
G1 X152.95200 Y129.97501 Z100.80000 E-0.03703 F2400.00000
G1 X155.52907 Y130.01867 Z100.80000 E-0.72297 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1173
G0 X152.82001 Y129.97301 Z101.20000 F20000.00000
G0 X106.36100 Y129.18600 Z101.20000 F20000.00000
G0 X106.36100 Y129.18600 Z101.00000 F20000.00000
G0 X106.36100 Y129.18600 Z100.80000 F20000.00000
; Layers: 1174
G0 X106.36100 Y129.18600 Z100.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.46600 Y182.06599 Z100.80000 E1.74529 F2400.00000
G1 X86.51500 Y181.74500 Z100.80000 E0.62547 F2400.00000
G1 X87.41000 Y128.86600 Z100.80000 E1.74526 F2400.00000
G1 X106.04600 Y129.18100 Z100.80000 E0.61508 F2400.00000
G1 X106.36100 Y129.18600 Z100.80000 E0.01040 F2400.00000
G1 X106.31515 Y131.89506 Z100.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1175
G0 X106.36100 Y129.18600 Z101.20000 F20000.00000
G0 X152.92200 Y129.97400 Z101.20000 F20000.00000
G0 X152.92200 Y129.97400 Z101.00000 F20000.00000
; Layers: 1176
G0 X152.92200 Y129.97400 Z101.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.97800 Y129.97501 Z101.00000 E0.00185 F2400.00000
G1 X169.81799 Y130.25999 Z101.00000 E0.55580 F2400.00000
G1 X168.92300 Y183.14000 Z101.00000 E1.74529 F2400.00000
G1 X152.02699 Y182.85400 Z101.00000 E0.55765 F2400.00000
G1 X152.92200 Y129.97400 Z101.00000 E1.74529 F2400.00000
G1 X152.97800 Y129.97501 Z101.00000 E-0.01571 F2400.00000
G1 X155.63106 Y130.01990 Z101.00000 E-0.74429 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1177
G0 X152.92200 Y129.97400 Z101.40000 F20000.00000
G0 X106.25900 Y129.18500 Z101.40000 F20000.00000
G0 X106.25900 Y129.18500 Z101.20000 F20000.00000
G0 X106.25900 Y129.18500 Z101.00000 F20000.00000
; Layers: 1178
G0 X106.25900 Y129.18500 Z101.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.36400 Y182.06400 Z101.00000 E1.74526 F2400.00000
G1 X86.40900 Y181.74400 Z101.00000 E0.62560 F2400.00000
G1 X87.30400 Y128.86400 Z101.00000 E1.74529 F2400.00000
G1 X106.06500 Y129.18100 Z101.00000 E0.61920 F2400.00000
G1 X106.25900 Y129.18500 Z101.00000 E0.00640 F2400.00000
G1 X106.21315 Y131.89406 Z101.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1179
G0 X106.25900 Y129.18500 Z101.40000 F20000.00000
G0 X153.02400 Y129.97600 Z101.40000 F20000.00000
G0 X153.02400 Y129.97600 Z101.20000 F20000.00000
; Layers: 1180
G0 X153.02400 Y129.97600 Z101.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.92300 Y130.26199 Z101.20000 E0.55775 F2400.00000
G1 X169.02800 Y183.14200 Z101.20000 E1.74529 F2400.00000
G1 X152.12900 Y182.85600 Z101.20000 E0.55775 F2400.00000
G1 X153.02400 Y129.97600 Z101.20000 E1.74529 F2400.00000
G1 X155.73306 Y130.02185 Z101.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1181
G0 X153.02400 Y129.97600 Z101.60000 F20000.00000
G0 X106.15700 Y129.18300 Z101.60000 F20000.00000
G0 X106.15700 Y129.18300 Z101.40000 F20000.00000
G0 X106.15700 Y129.18300 Z101.20000 F20000.00000
; Layers: 1182
G0 X106.15700 Y129.18300 Z101.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.26200 Y182.06300 Z101.20000 E1.74529 F2400.00000
G1 X86.30400 Y181.74200 Z101.20000 E0.62570 F2400.00000
G1 X87.19800 Y128.86200 Z101.20000 E1.74529 F2400.00000
G1 X106.08400 Y129.18201 Z101.20000 E0.62333 F2400.00000
G1 X106.15700 Y129.18300 Z101.20000 E0.00241 F2400.00000
G1 X106.11115 Y131.89206 Z101.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1183
G0 X106.15700 Y129.18300 Z101.60000 F20000.00000
G0 X153.12601 Y129.97800 Z101.60000 F20000.00000
G0 X153.12601 Y129.97800 Z101.40000 F20000.00000
; Layers: 1184
G0 X153.12601 Y129.97800 Z101.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.02699 Y130.26401 Z101.40000 E0.55781 F2400.00000
G1 X169.13200 Y183.14301 Z101.40000 E1.74526 F2400.00000
G1 X152.23100 Y182.85699 Z101.40000 E0.55781 F2400.00000
G1 X153.12601 Y129.97800 Z101.40000 E1.74526 F2400.00000
G1 X155.83507 Y130.02384 Z101.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1185
G0 X153.12601 Y129.97800 Z101.80000 F20000.00000
G0 X106.05500 Y129.18100 Z101.80000 F20000.00000
G0 X106.05500 Y129.18100 Z101.60000 F20000.00000
G0 X106.05500 Y129.18100 Z101.40000 F20000.00000
; Layers: 1186
G0 X106.05500 Y129.18100 Z101.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.16000 Y182.06100 Z101.40000 E1.74529 F2400.00000
G1 X86.19800 Y181.74001 Z101.40000 E0.62584 F2400.00000
G1 X87.09300 Y128.86000 Z101.40000 E1.74529 F2400.00000
G1 X106.05500 Y129.18100 Z101.40000 E0.62584 F2400.00000
G1 X106.00915 Y131.89006 Z101.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1187
G0 X106.05500 Y129.18100 Z101.80000 F20000.00000
G0 X153.22800 Y129.98000 Z101.80000 F20000.00000
G0 X153.22800 Y129.98000 Z101.60000 F20000.00000
; Layers: 1188
G0 X153.22800 Y129.98000 Z101.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.13200 Y130.26601 Z101.60000 E0.55791 F2400.00000
G1 X169.23700 Y183.14500 Z101.60000 E1.74526 F2400.00000
G1 X152.33299 Y182.85899 Z101.60000 E0.55791 F2400.00000
G1 X153.22800 Y129.98000 Z101.60000 E1.74526 F2400.00000
G1 X155.93706 Y130.02583 Z101.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1189
G0 X153.22800 Y129.98000 Z102.00000 F20000.00000
G0 X105.95300 Y129.17999 Z102.00000 F20000.00000
G0 X105.95300 Y129.17999 Z101.80000 F20000.00000
G0 X105.95300 Y129.17999 Z101.60000 F20000.00000
; Layers: 1190
G0 X105.95300 Y129.17999 Z101.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.05800 Y182.05901 Z101.60000 E1.74526 F2400.00000
G1 X86.09200 Y181.73801 Z101.60000 E0.62597 F2400.00000
G1 X86.98700 Y128.85899 Z101.60000 E1.74526 F2400.00000
G1 X105.95300 Y129.17999 Z101.60000 E0.62597 F2400.00000
G1 X105.90715 Y131.88905 Z101.60000 E-0.76000 F2400.00000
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
