; Pipeline: multi-wall with local infill, no helical, no reordering
; Source input: StarVessel(GenBambu).gcode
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

M73 P0 R202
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
M73 P0 R201
G1 E50 F2400
M400
M104 S220
G92 E0
M73 P2 R197
G1 E50 F2400
M400
M106 P1 S255
G92 E0
G1 E5 F2400
M109 S200 
G92 E0
G1 E-0.5 F2400

M73 P2 R196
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
    G29 A X98.7567 Y138.554 I66.3915 J63.5979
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
G1 X111.643 Y137.664
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X112.183 Y137.318 E.0239
G1 X112.769 Y137.055 E.0239
G1 X113.391 Y136.881 E.02405
G1 X113.712 Y136.828 E.01214
G1 X114.471 Y136.783 E.02829
G1 X115.108 Y136.846 E.02386
G1 X115.729 Y137.003 E.02387
G1 X116.39 Y137.284 E.02673
G1 X131.842 Y145.408 E.65021
G1 X132.054 Y145.408 E.00792
G1 X147.507 Y137.284 E.65024
G1 X148.103 Y137.025 E.02422
G1 X148.719 Y136.859 E.02373
G1 X149.727 Y136.785 E.03765
G1 X150.363 Y136.846 E.02381
G1 X150.986 Y137 E.0239
G1 X151.579 Y137.245 E.0239
G1 X152.13 Y137.574 E.0239
G1 X152.626 Y137.981 E.0239
G1 X153.057 Y138.457 E.0239
G1 X153.414 Y138.994 E.02401
M73 P3 R196
G1 X153.612 Y139.386 E.01636
G1 X153.842 Y139.991 E.0241
G1 X153.979 Y140.618 E.0239
G1 X154.022 Y141.257 E.02387
G1 X153.958 Y141.972 E.02672
G1 X151.007 Y159.178 E.65021
G1 X151.073 Y159.38 E.00792
G1 X163.574 Y171.566 E.65024
G1 X164.005 Y172.053 E.02422
G1 X164.353 Y172.588 E.02377
G1 X164.707 Y173.432 E.0341
G1 X164.874 Y174.148 E.02737
G1 X164.919 Y174.787 E.02386
G1 X164.87 Y175.427 E.0239
G1 X164.726 Y176.053 E.0239
G1 X164.493 Y176.65 E.0239
G1 X164.173 Y177.207 E.0239
G1 X163.773 Y177.713 E.02405
M73 P3 R195
G1 X163.543 Y177.945 E.01214
G1 X162.957 Y178.427 E.02829
G1 X162.404 Y178.751 E.02386
G1 X161.809 Y178.989 E.02387
G1 X161.109 Y179.15 E.02674
G1 X143.834 Y181.66 E.65021
G1 X143.662 Y181.785 E.00792
G1 X135.935 Y197.441 E.65024
G1 X135.605 Y198.001 E.02422
G1 X135.204 Y198.497 E.02377
G1 X134.51 Y199.095 E.03412
G1 X133.881 Y199.474 E.02737
G1 X133.287 Y199.715 E.02386
G1 X132.663 Y199.866 E.0239
G1 X132.024 Y199.923 E.0239
G1 X131.383 Y199.885 E.0239
G1 X130.755 Y199.753 E.02391
G1 X130.15 Y199.529 E.02405
G1 X129.859 Y199.382 E.01213
G1 X129.219 Y198.973 E.02829
G1 X128.74 Y198.547 E.02386
G1 X128.33 Y198.056 E.02387
G1 X127.96 Y197.44 E.02674
G1 X120.235 Y181.785 E.65021
G1 X120.062 Y181.66 E.00792
G1 X102.786 Y179.15 E.65024
G1 X102.151 Y179.009 E.02422
G1 X101.555 Y178.781 E.02377
G1 X100.772 Y178.306 E.03411
G1 X100.217 Y177.825 E.02737
G1 X99.805 Y177.334 E.02386
G1 X99.469 Y176.788 E.0239
G1 X99.217 Y176.197 E.0239
G1 X99.055 Y175.576 E.0239
G1 X98.986 Y174.938 E.0239
G1 X99.012 Y174.293 E.02406
G1 X99.062 Y173.971 E.01214
G1 X99.253 Y173.236 E.02829
G1 X99.51 Y172.649 E.02386
G1 X99.851 Y172.106 E.02387
G1 X100.322 Y171.565 E.02673
G1 X112.823 Y159.38 E.65021
G1 X112.889 Y159.178 E.00792
G1 X109.938 Y141.971 E.65024
G1 X109.875 Y141.324 E.02422
G1 X109.909 Y140.686 E.02377
G1 X110.118 Y139.795 E.03412
G1 X110.404 Y139.118 E.02737
G1 X110.743 Y138.574 E.02386
G1 X111.159 Y138.086 E.0239
G1 X111.598 Y137.703 E.02167
G1 X111.899 Y138.047 F20000
G1 F2400
G1 X111.91 Y138.037 E.00055
G1 X112.411 Y137.717 E.02213
G1 X112.935 Y137.483 E.02138
G1 X113.482 Y137.33 E.02117
G1 X113.756 Y137.284 E.01034
G1 X114.473 Y137.243 E.02673
G1 X115.019 Y137.297 E.02046
G1 X115.573 Y137.435 E.02126
G1 X116.199 Y137.7 E.02531
G1 X131.614 Y145.805 E.64868
G1 X131.858 Y145.865 E.00937
G1 X132.038 Y145.865 E.00668
G1 X132.282 Y145.805 E.00937
G1 X147.7 Y137.699 E.6488
G1 X148.245 Y137.461 E.02214
G1 X148.808 Y137.311 E.02171
G1 X149.71 Y137.245 E.03368
G1 X150.276 Y137.297 E.02116
G1 X150.833 Y137.433 E.02137
G1 X151.364 Y137.651 E.02137
G1 X151.874 Y137.956 E.02213
G1 X152.317 Y138.321 E.02138
G1 X152.688 Y138.731 E.02062
G1 X153.022 Y139.231 E.0224
G1 X153.195 Y139.577 E.0144
G1 X153.404 Y140.131 E.02207
G1 X153.525 Y140.692 E.02138
G1 X153.562 Y141.263 E.0213
G1 X153.504 Y141.918 E.0245
G1 X150.56 Y159.084 E.64869
G1 X150.578 Y159.335 E.00936
G1 X150.633 Y159.505 E.00668
G1 X150.766 Y159.719 E.00936
G1 X163.24 Y171.878 E.6488
G1 X163.634 Y172.323 E.02214
G1 X163.941 Y172.792 E.0209
G1 X164.274 Y173.585 E.03201
G1 X164.418 Y174.206 E.02375
G1 X164.46 Y174.796 E.02203
G1 X164.414 Y175.368 E.02137
G1 X164.291 Y175.908 E.02062
G1 X164.074 Y176.461 E.02212
G1 X163.787 Y176.958 E.02138
G1 X163.435 Y177.404 E.02116
G1 X163.23 Y177.611 E.01087
G1 X162.685 Y178.057 E.02621
G1 X162.193 Y178.343 E.02121
G1 X161.682 Y178.548 E.02051
G1 X161.02 Y178.701 E.02531
G1 X143.784 Y181.206 E.64869
G1 X143.551 Y181.3 E.00937
G1 X143.406 Y181.406 E.00668
G1 X143.244 Y181.598 E.00937
G1 X135.53 Y197.228 E.64918
G1 X135.234 Y197.731 E.02176
G1 X134.882 Y198.168 E.0209
G1 X134.25 Y198.716 E.03116
G1 X133.685 Y199.059 E.02461
G1 X133.137 Y199.281 E.02203
G1 X132.578 Y199.414 E.02138
G1 X132.007 Y199.464 E.02137
G1 X131.434 Y199.429 E.02137
G1 X130.873 Y199.309 E.02138
G1 X130.34 Y199.112 E.02117
G1 X130.092 Y198.988 E.01033
G1 X129.505 Y198.614 E.02593
G1 X129.077 Y198.235 E.02127
G1 X128.71 Y197.798 E.02125
G1 X128.36 Y197.216 E.02532
G1 X120.652 Y181.598 E.64869
G1 X120.49 Y181.406 E.00937
G1 X120.345 Y181.3 E.00668
G1 X120.112 Y181.206 E.00937
G1 X102.873 Y178.701 E.64881
G1 X102.293 Y178.573 E.02213
G1 X101.747 Y178.362 E.02181
G1 X101.052 Y177.941 E.03025
G1 X100.552 Y177.51 E.0246
G1 X100.183 Y177.074 E.02128
G1 X99.881 Y176.586 E.02137
G1 X99.648 Y176.039 E.02213
G1 X99.504 Y175.484 E.02137
G1 X99.445 Y174.933 E.02063
G1 X99.467 Y174.345 E.02192
G1 X99.509 Y174.07 E.01035
G1 X99.69 Y173.376 E.02673
G1 X99.92 Y172.855 E.02121
G1 X100.226 Y172.372 E.02129
G1 X100.659 Y171.876 E.02452
G1 X113.13 Y159.719 E.64869
G1 X113.263 Y159.505 E.00936
G1 X113.318 Y159.335 E.00668
G1 X113.337 Y159.084 E.00936
G1 X110.392 Y141.915 E.64881
G1 X110.335 Y141.324 E.02213
G1 X110.362 Y140.763 E.0209
G1 X110.552 Y139.948 E.03116
G1 X110.817 Y139.32 E.0254
G1 X111.12 Y138.837 E.02123
G1 X111.479 Y138.416 E.02062
G1 X111.854 Y138.087 E.01859
G1 X112.155 Y138.432 F20000
G1 F2400
G1 X112.195 Y138.398 E.00194
G1 X112.619 Y138.126 E.01879
G1 X113.081 Y137.919 E.01886
G1 X113.574 Y137.779 E.01909
G1 X113.8 Y137.741 E.00851
G1 X114.474 Y137.702 E.02515
G1 X114.951 Y137.751 E.01784
G1 X115.417 Y137.867 E.01791
G1 X116.008 Y138.116 E.02388
G1 X131.39 Y146.203 E.64726
G1 X131.744 Y146.307 E.01375
G1 X131.863 Y146.321 E.00448
G1 X132.157 Y146.306 E.01096
G1 X132.507 Y146.203 E.01358
G1 X147.894 Y138.113 E.64748
G1 X148.387 Y137.898 E.02003
G1 X148.898 Y137.763 E.01969
G1 X149.695 Y137.704 E.02977
G1 X150.19 Y137.748 E.01852
G1 X150.681 Y137.867 E.01884
G1 X151.15 Y138.057 E.01882
G1 X151.618 Y138.337 E.02032
G1 X151.993 Y138.646 E.01809
G1 X152.32 Y139.006 E.01812
G1 X152.63 Y139.469 E.02077
G1 X152.779 Y139.767 E.0124
G1 X152.967 Y140.271 E.02003
G1 X153.072 Y140.766 E.01885
G1 X153.103 Y141.268 E.01873
G1 X153.049 Y141.865 E.02232
G1 X150.111 Y158.993 E.64729
G1 X150.122 Y159.358 E.01358
G1 X150.196 Y159.637 E.01076
G1 X150.375 Y159.956 E.01361
G1 X150.453 Y160.052 E.00461
G1 X162.905 Y172.19 E.64768
G1 X163.263 Y172.593 E.02009
G1 X163.529 Y172.997 E.01801
G1 X163.84 Y173.737 E.0299
G1 X163.962 Y174.264 E.02013
G1 X164.001 Y174.804 E.02018
G1 X163.962 Y175.288 E.01809
G1 X163.855 Y175.763 E.01811
G1 X163.656 Y176.271 E.02033
G1 X163.402 Y176.708 E.01884
G1 X163.097 Y177.094 E.01831
G1 X162.916 Y177.277 E.00958
G1 X162.414 Y177.685 E.0241
G1 X162 Y177.926 E.01784
G1 X161.554 Y178.107 E.01793
G1 X160.929 Y178.253 E.02389
G1 X143.732 Y180.751 E.64726
G1 X143.389 Y180.874 E.01358
G1 X143.142 Y181.034 E.01096
G1 X143.054 Y181.116 E.00447
G1 X142.828 Y181.408 E.01375
G1 X135.125 Y197.015 E.64823
G1 X134.862 Y197.462 E.01933
G1 X134.559 Y197.84 E.01804
G1 X133.988 Y198.338 E.02821
G1 X133.488 Y198.643 E.02182
G1 X132.987 Y198.847 E.02017
G1 X132.495 Y198.963 E.01882
G1 X131.991 Y199.005 E.01885
G1 X131.486 Y198.972 E.01885
G1 X130.991 Y198.866 E.01887
G1 X130.529 Y198.695 E.01835
G1 X130.324 Y198.593 E.00853
G1 X129.79 Y198.253 E.02357
G1 X129.399 Y197.908 E.01944
G1 X129.078 Y197.523 E.01867
G1 X128.759 Y196.991 E.02308
G1 X121.068 Y181.408 E.64726
G1 X120.845 Y181.119 E.01358
G1 X120.617 Y180.934 E.01096
G1 X120.512 Y180.875 E.00448
G1 X120.164 Y180.751 E.01375
G1 X102.961 Y178.252 E.64749
G1 X102.435 Y178.136 E.02003
G1 X101.938 Y177.944 E.01985
G1 X101.332 Y177.576 E.02643
G1 X100.886 Y177.194 E.02186
G1 X100.56 Y176.812 E.01869
G1 X100.293 Y176.383 E.01882
G1 X100.079 Y175.882 E.02032
G1 X99.958 Y175.411 E.01809
G1 X99.904 Y174.927 E.01815
G1 X99.923 Y174.396 E.01981
G1 X99.956 Y174.17 E.0085
G1 X100.128 Y173.517 E.02514
G1 X100.33 Y173.062 E.01855
G1 X100.6 Y172.638 E.01873
G1 X100.995 Y172.186 E.02234
G1 X113.443 Y160.052 E.64748
G1 X113.521 Y159.956 E.00461
G1 X113.7 Y159.637 E.01361
G1 X113.774 Y159.358 E.01076
G1 X113.785 Y158.993 E.01358
G1 X110.846 Y141.86 E.64748
G1 X110.793 Y141.303 E.02082
G1 X110.82 Y140.815 E.01821
G1 X110.992 Y140.079 E.02815
G1 X111.23 Y139.523 E.02253
G1 X111.496 Y139.101 E.01859
G1 X111.813 Y138.731 E.01814
G1 X112.11 Y138.472 E.01469
G1 X112.41 Y138.818 F20000
G1 F2400
G1 X112.478 Y138.759 E.00334
G1 X112.829 Y138.535 E.01552
G1 X113.229 Y138.353 E.01636
G1 X113.668 Y138.227 E.01701
G1 X113.844 Y138.197 E.00663
G1 X114.475 Y138.162 E.02354
G1 X114.881 Y138.205 E.01523
G1 X115.262 Y138.3 E.01462
G1 X115.818 Y138.533 E.02244
G1 X131.166 Y146.602 E.64587
G1 X131.605 Y146.742 E.01718
G1 X131.897 Y146.777 E.01093
G1 X132.297 Y146.74 E.01496
G1 X132.73 Y146.602 E.01693
G1 X148.087 Y138.528 E.64623
G1 X148.528 Y138.335 E.01791
G1 X148.986 Y138.215 E.01766
G1 X149.68 Y138.163 E.02592
G1 X150.105 Y138.199 E.01589
G1 X150.531 Y138.301 E.0163
G1 X150.935 Y138.463 E.01623
G1 X151.362 Y138.718 E.0185
G1 X151.683 Y138.985 E.01557
G1 X151.952 Y139.281 E.01489
G1 X152.238 Y139.707 E.01911
G1 X152.361 Y139.956 E.01037
G1 X152.529 Y140.409 E.01799
G1 X152.619 Y140.838 E.01631
G1 X152.644 Y141.272 E.01618
G1 X152.595 Y141.811 E.02017
G1 X149.663 Y158.904 E.64596
G1 X149.665 Y159.359 E.01694
G1 X149.753 Y159.749 E.01489
G1 X149.972 Y160.17 E.01768
G1 X150.14 Y160.386 E.01019
G1 X162.57 Y172.502 E.64653
G1 X162.892 Y172.865 E.01806
G1 X163.117 Y173.203 E.01511
G1 X163.406 Y173.89 E.02777
G1 X163.509 Y174.343 E.0173
G1 X163.542 Y174.813 E.01754
G1 X163.507 Y175.229 E.01557
G1 X163.419 Y175.618 E.01486
G1 X163.238 Y176.081 E.01851
G1 X163.017 Y176.458 E.01628
G1 X162.759 Y176.785 E.0155
G1 X162.603 Y176.943 E.00827
G1 X162.144 Y177.314 E.02197
G1 X161.79 Y177.518 E.01525
G1 X161.425 Y177.666 E.01464
G1 X160.839 Y177.804 E.02245
G1 X143.678 Y180.297 E.64588
G1 X143.241 Y180.441 E.01714
G1 X142.825 Y180.705 E.01835
G1 X142.688 Y180.842 E.00724
G1 X142.413 Y181.216 E.01728
G1 X134.72 Y196.801 E.64735
G1 X134.49 Y197.193 E.01693
G1 X134.236 Y197.513 E.0152
G1 X133.726 Y197.96 E.02527
G1 X133.292 Y198.228 E.019
G1 X132.837 Y198.413 E.01826
G1 X132.413 Y198.511 E.01622
G1 X131.976 Y198.546 E.01632
G1 X131.539 Y198.516 E.01632
G1 X131.11 Y198.422 E.01637
G1 X130.717 Y198.277 E.0156
G1 X130.555 Y198.197 E.00672
G1 X130.074 Y197.893 E.02119
G1 X129.735 Y197.595 E.0168
G1 X129.446 Y197.248 E.01684
G1 X129.158 Y196.767 E.02088
G1 X121.483 Y181.216 E.6459
G1 X121.214 Y180.85 E.01693
G1 X120.912 Y180.585 E.01496
G1 X120.656 Y180.442 E.01093
G1 X120.218 Y180.297 E.01717
G1 X103.048 Y177.802 E.64625
G1 X102.578 Y177.699 E.01791
G1 X102.13 Y177.526 E.01788
G1 X101.61 Y177.21 E.02266
G1 X101.219 Y176.878 E.01914
G1 X100.937 Y176.55 E.0161
G1 X100.705 Y176.181 E.01622
G1 X100.51 Y175.724 E.0185
G1 X100.407 Y175.319 E.01557
G1 X100.363 Y174.92 E.01495
G1 X100.378 Y174.445 E.01771
G1 X100.403 Y174.269 E.00661
G1 X100.565 Y173.659 E.0235
G1 X100.739 Y173.27 E.01587
G1 X100.974 Y172.905 E.01618
G1 X101.331 Y172.497 E.02019
G1 X113.756 Y160.386 E.64625
G1 X113.925 Y160.17 E.01019
G1 X114.143 Y159.749 E.01768
G1 X114.231 Y159.359 E.01489
G1 X114.233 Y158.904 E.01694
G1 X111.3 Y141.804 E.6462
G1 X111.252 Y141.284 E.01949
G1 X111.277 Y140.868 E.0155
G1 X111.433 Y140.211 E.02515
G1 X111.642 Y139.726 E.01967
G1 X111.871 Y139.365 E.01594
G1 X112.146 Y139.047 E.01566
G1 X112.365 Y138.857 E.01078
G1 X112.664 Y139.203 F20000
G1 F2400
G1 X112.745 Y139.133 E.00398
G1 X113.039 Y138.943 E.01306
G1 X113.378 Y138.788 E.01389
G1 X113.791 Y138.67 E.01599
G1 X114.474 Y138.621 E.0255
G1 X114.792 Y138.655 E.0119
G1 X115.107 Y138.732 E.0121
G1 X115.628 Y138.949 E.021
G1 X130.944 Y147.001 E.6445
G1 X131.454 Y147.174 E.02007
G1 X131.95 Y147.231 E.0186
G1 X132.448 Y147.172 E.01866
G1 X132.952 Y147.001 E.01983
G1 X148.281 Y138.942 E.64504
G1 X148.669 Y138.773 E.01577
G1 X149.075 Y138.666 E.01562
G1 X149.667 Y138.623 E.02213
G1 X150.022 Y138.651 E.01328
G1 X150.382 Y138.735 E.01376
G1 X150.722 Y138.87 E.0136
G1 X151.105 Y139.099 E.01664
G1 X151.359 Y139.31 E.01232
G1 X151.585 Y139.556 E.01241
G1 X151.845 Y139.944 E.01744
G1 X151.943 Y140.144 E.00829
G1 X152.091 Y140.546 E.01594
G1 X152.165 Y140.908 E.01377
G1 X152.184 Y141.274 E.01365
G1 X152.14 Y141.757 E.01806
G1 X149.214 Y158.816 E.64468
G1 X149.208 Y159.349 E.01983
G1 X149.306 Y159.843 E.01877
G1 X149.351 Y159.967 E.00491
G1 X149.56 Y160.37 E.01691
G1 X149.828 Y160.72 E.01643
G1 X162.236 Y172.814 E.64536
G1 X162.523 Y173.137 E.01608
G1 X162.705 Y173.409 E.0122
G1 X162.972 Y174.042 E.0256
G1 X163.057 Y174.421 E.01444
G1 X163.082 Y174.82 E.01489
G1 X163.055 Y175.15 E.01235
G1 X162.983 Y175.474 E.01235
G1 X162.82 Y175.89 E.01666
G1 X162.63 Y176.211 E.01389
G1 X162.29 Y176.608 E.01946
G1 X161.875 Y176.941 E.0198
G1 X161.58 Y177.11 E.01268
G1 X161.276 Y177.231 E.01218
G1 X160.747 Y177.355 E.02023
G1 X143.623 Y179.844 E.64451
G1 X143.105 Y180.005 E.02021
G1 X142.592 Y180.311 E.02224
G1 X142.313 Y180.581 E.01447
G1 X141.999 Y181.024 E.02024
G1 X134.315 Y196.588 E.6465
G1 X134.117 Y196.926 E.01458
G1 X133.911 Y197.187 E.01238
G1 X133.462 Y197.584 E.02233
G1 X133.094 Y197.813 E.01614
G1 X132.688 Y197.978 E.01631
G1 X132.333 Y198.059 E.01358
G1 X131.963 Y198.087 E.01379
G1 X131.594 Y198.06 E.01379
G1 X131.226 Y197.978 E.01403
G1 X130.772 Y197.794 E.01824
G1 X130.358 Y197.531 E.01827
G1 X130.057 Y197.267 E.01494
G1 X129.814 Y196.973 E.01418
G1 X129.557 Y196.543 E.01868
G1 X121.898 Y181.024 E.64459
G1 X121.59 Y180.589 E.01983
G1 X121.222 Y180.25 E.01865
G1 X120.787 Y180.004 E.0186
G1 X120.273 Y179.844 E.02006
G1 X103.134 Y177.353 E.64505
G1 X102.721 Y177.263 E.01578
G1 X102.323 Y177.108 E.0159
G1 X101.888 Y176.844 E.01895
G1 X101.55 Y176.56 E.01644
G1 X101.313 Y176.285 E.01351
G1 X101.117 Y175.977 E.01359
G1 X100.942 Y175.567 E.01663
G1 X100.86 Y175.246 E.01233
G1 X100.822 Y174.912 E.01253
G1 X100.854 Y174.352 E.02088
G1 X101.002 Y173.802 E.02122
G1 X101.148 Y173.48 E.01317
G1 X101.347 Y173.172 E.01365
G1 X101.667 Y172.808 E.01807
G1 X114.068 Y160.72 E.645
G1 X114.336 Y160.37 E.01643
G1 X114.545 Y159.967 E.01691
G1 X114.591 Y159.841 E.00497
G1 X114.675 Y159.467 E.01429
G1 X114.682 Y158.816 E.02425
G1 X111.755 Y141.75 E.64494
G1 X111.711 Y141.265 E.01812
G1 X111.733 Y140.923 E.01277
G1 X111.873 Y140.345 E.02218
G1 X112.053 Y139.931 E.01679
G1 X112.246 Y139.631 E.01329
G1 X112.478 Y139.364 E.01317
G1 X112.618 Y139.242 E.00694
G1 X112.96 Y139.57 F20000
G1 F2400
G1 X113.021 Y139.506 E.00328
G1 X113.21 Y139.38 E.00844
G1 X113.492 Y139.247 E.01165
G1 X113.982 Y139.114 E.01888
G1 X114.191 Y139.087 E.00785
G1 X114.723 Y139.121 E.01986
G1 X114.844 Y139.145 E.00462
G1 X115.361 Y139.325 E.02039
G1 X131.884 Y148.012 E.69528
G1 X132.012 Y148.012 E.00475
G1 X148.542 Y139.322 E.69558
G1 X148.963 Y139.163 E.01675
G1 X149.325 Y139.091 E.01377
G1 X149.852 Y139.094 E.01961
G1 X150.347 Y139.213 E.01896
G1 X150.584 Y139.319 E.00967
G1 X150.777 Y139.433 E.00837
G1 X151.082 Y139.691 E.01486
G1 X151.377 Y140.076 E.01807
G1 X151.599 Y140.541 E.01921
G1 X151.701 Y140.969 E.01637
G1 X151.715 Y141.403 E.01617
G1 X148.543 Y160.023 E.70351
G1 X148.583 Y160.144 E.00475
G1 X161.955 Y173.179 E.69551
G1 X162.304 Y173.641 E.0216
G1 X162.365 Y173.749 E.00461
G1 X162.554 Y174.24 E.01959
G1 X162.602 Y174.519 E.01056
G1 X162.615 Y174.827 E.01147
G1 X162.588 Y175.126 E.01118
G1 X162.54 Y175.343 E.00827
G1 X162.321 Y175.828 E.01981
G1 X162.256 Y175.928 E.00444
G1 X161.947 Y176.291 E.01776
G1 X161.647 Y176.533 E.01435
G1 X161.367 Y176.691 E.01197
G1 X160.74 Y176.894 E.02455
G1 X142.268 Y179.579 E.69523
G1 X142.165 Y179.653 E.00475
G1 X133.827 Y196.529 E.70109
G1 X133.629 Y196.809 E.01277
G1 X133.376 Y197.072 E.0136
G1 X133.129 Y197.262 E.01162
G1 X132.802 Y197.439 E.01384
G1 X132.447 Y197.562 E.01398
G1 X132.141 Y197.61 E.01157
G1 X131.741 Y197.608 E.0149
G1 X131.354 Y197.533 E.01467
G1 X130.907 Y197.342 E.01812
G1 X130.56 Y197.103 E.01567
G1 X130.306 Y196.844 E.01354
G1 X129.992 Y196.393 E.02046
G1 X121.731 Y179.653 E.69528
G1 X121.628 Y179.578 E.00475
G1 X102.963 Y176.85 E.70257
G1 X102.606 Y176.732 E.01402
G1 X102.239 Y176.534 E.01554
G1 X101.818 Y176.164 E.02087
G1 X101.565 Y175.822 E.01583
G1 X101.369 Y175.38 E.01802
G1 X101.293 Y174.994 E.01464
G1 X101.296 Y174.575 E.0156
G1 X101.393 Y174.093 E.01833
G1 X101.619 Y173.604 E.02005
G1 X101.946 Y173.174 E.02012
G1 X115.313 Y160.144 E.69527
G1 X115.353 Y160.023 E.00475
G1 X112.196 Y141.618 E.69551
G1 X112.185 Y141.039 E.0216
G1 X112.2 Y140.916 E.00461
G1 X112.335 Y140.407 E.0196
G1 X112.461 Y140.153 E.01059
G1 X112.584 Y139.962 E.00844
G1 X112.918 Y139.613 E.01801
G1 X113.24 Y139.924 F20000
G1 F2400
G1 X113.282 Y139.88 E.00226
G1 X113.395 Y139.798 E.00521
G1 X113.698 Y139.655 E.01247
G1 X114.098 Y139.556 E.01534
G1 X114.246 Y139.541 E.00555
G1 X114.693 Y139.577 E.0167
G1 X115.14 Y139.725 E.01752
G1 X131.884 Y148.528 E.70461
G1 X132.012 Y148.528 E.00475
G1 X148.762 Y139.722 E.70485
G1 X149.128 Y139.589 E.01449
G1 X149.415 Y139.539 E.01084
G1 X149.846 Y139.551 E.01608
G1 X150.159 Y139.63 E.01202
G1 X150.345 Y139.709 E.00753
G1 X150.555 Y139.833 E.00909
G1 X150.786 Y140.039 E.01153
G1 X151.014 Y140.353 E.01445
G1 X151.187 Y140.739 E.01573
G1 X151.243 Y140.97 E.00888
G1 X151.258 Y141.432 E.0172
G1 X148.052 Y160.183 E.70853
G1 X148.092 Y160.304 E.00475
G1 X161.643 Y173.513 E.70485
G1 X161.94 Y173.918 E.01868
G1 X162.103 Y174.312 E.01591
G1 X162.145 Y174.538 E.00857
G1 X162.159 Y174.79 E.0094
G1 X162.144 Y175.018 E.00849
G1 X162.091 Y175.257 E.00913
G1 X161.907 Y175.632 E.01556
G1 X161.657 Y175.938 E.01472
G1 X161.433 Y176.129 E.01097
G1 X161.131 Y176.299 E.01291
G1 X160.686 Y176.44 E.01738
G1 X141.965 Y179.161 E.70461
G1 X141.862 Y179.236 E.00475
G1 X133.454 Y196.265 E.70739
G1 X133.3 Y196.492 E.01019
G1 X133.094 Y196.712 E.01122
G1 X132.911 Y196.86 E.00879
G1 X132.649 Y197.008 E.01119
G1 X132.374 Y197.111 E.01094
G1 X132.143 Y197.153 E.00875
G1 X131.818 Y197.158 E.01211
G1 X131.535 Y197.114 E.01067
G1 X131.166 Y196.966 E.01483
G1 X130.886 Y196.783 E.01244
G1 X130.683 Y196.585 E.01055
G1 X130.407 Y196.2 E.01766
G1 X122.034 Y179.236 E.70461
G1 X121.931 Y179.161 E.00475
G1 X103.118 Y176.42 E.70812
G1 X102.738 Y176.294 E.01492
G1 X102.458 Y176.132 E.01204
G1 X102.119 Y175.82 E.01716
G1 X101.935 Y175.554 E.01206
G1 X101.787 Y175.195 E.01446
G1 X101.742 Y174.914 E.01059
G1 X101.753 Y174.58 E.01245
G1 X101.84 Y174.186 E.01501
G1 X101.981 Y173.884 E.0124
G1 X102.258 Y173.509 E.01739
G1 X115.804 Y160.304 E.7046
G1 X115.844 Y160.183 E.00475
G1 X112.645 Y141.531 E.70485
G1 X112.642 Y141.029 E.01868
G1 X112.742 Y140.614 E.01591
G1 X112.841 Y140.406 E.00856
G1 X112.975 Y140.198 E.00922
G1 X113.198 Y139.967 E.01197
G1 X113.513 Y140.293 F20000
G1 F2400
G1 X113.605 Y140.204 E.00476
G1 X113.795 Y140.102 E.00803
G1 X114.218 Y139.997 E.01621
G1 X114.551 Y140.011 E.01241
G1 X114.917 Y140.125 E.01429
G1 X131.884 Y149.045 E.71398
G1 X132.012 Y149.045 E.00475
G1 X148.983 Y140.122 E.71414
G1 X149.286 Y140.018 E.01192
G1 X149.408 Y139.996 E.00463
G1 X149.736 Y139.994 E.01223
G1 X149.969 Y140.046 E.00888
G1 X150.173 Y140.133 E.00826
G1 X150.321 Y140.226 E.00651
G1 X150.477 Y140.375 E.00803
G1 X150.643 Y140.619 E.01098
G1 X150.769 Y140.922 E.01224
G1 X150.797 Y141.065 E.00543
G1 X150.802 Y141.449 E.01429
G1 X147.561 Y160.342 E.71397
G1 X147.601 Y160.464 E.00475
G1 X161.331 Y173.847 E.71415
G1 X161.52 Y174.099 E.01174
G1 X161.654 Y174.399 E.01224
G1 X161.688 Y174.555 E.00597
G1 X161.703 Y174.825 E.01005
G1 X161.689 Y174.982 E.00587
G1 X161.646 Y175.152 E.00652
G1 X161.552 Y175.345 E.00802
G1 X161.369 Y175.582 E.01117
G1 X161.125 Y175.79 E.01192
G1 X160.995 Y175.863 E.00558
G1 X160.631 Y175.986 E.01429
G1 X141.661 Y178.743 E.71397
G1 X141.558 Y178.818 E.00475
G1 X133.069 Y196.018 E.71441
G1 X132.972 Y196.173 E.00679
G1 X132.753 Y196.408 E.01198
G1 X132.632 Y196.498 E.00561
G1 X132.425 Y196.61 E.00879
G1 X132.216 Y196.683 E.00822
G1 X132.076 Y196.702 E.00527
G1 X131.81 Y196.701 E.0099
G1 X131.607 Y196.663 E.00769
G1 X131.344 Y196.545 E.01074
G1 X131.14 Y196.403 E.00929
G1 X131.055 Y196.319 E.00444
G1 X130.822 Y196.008 E.0145
G1 X122.338 Y178.818 E.71397
G1 X122.235 Y178.743 E.00475
G1 X103.26 Y175.986 E.71415
G1 X102.953 Y175.892 E.01199
G1 X102.768 Y175.797 E.00774
G1 X102.489 Y175.553 E.01379
G1 X102.356 Y175.377 E.00822
G1 X102.235 Y175.106 E.01105
G1 X102.199 Y174.941 E.00627
G1 X102.21 Y174.581 E.01342
G1 X102.285 Y174.291 E.01118
G1 X102.347 Y174.157 E.00548
G1 X102.569 Y173.844 E.01429
G1 X116.295 Y160.463 E.71397
G1 X116.335 Y160.342 E.00475
G1 X113.094 Y141.444 E.71415
G1 X113.088 Y141.129 E.01174
G1 X113.156 Y140.808 E.01224
G1 X113.221 Y140.661 E.00597
G1 X113.367 Y140.434 E.01005
G1 X113.47 Y140.334 E.00536
G1 X113.757 Y140.673 F20000
G1 F2400
G1 X113.91 Y140.545 E.00743
G1 X114.22 Y140.454 E.01203
G1 X114.423 Y140.449 E.00757
G1 X114.693 Y140.523 E.01044
G1 X131.884 Y149.561 E.72339
G1 X132.012 Y149.561 E.00475
G1 X149.205 Y140.522 E.72349
G1 X149.428 Y140.452 E.00871
G1 X149.64 Y140.441 E.00791
G1 X149.806 Y140.472 E.00627
G1 X149.922 Y140.515 E.0046
G1 X150.091 Y140.621 E.00743
G1 X150.273 Y140.888 E.01203
G1 X150.34 Y141.079 E.00757
G1 X150.353 Y141.359 E.01044
G1 X147.07 Y160.502 E.72339
G1 X147.11 Y160.623 E.00475
G1 X161.019 Y174.182 E.72348
G1 X161.155 Y174.372 E.00872
G1 X161.231 Y174.57 E.00791
G1 X161.248 Y174.861 E.01083
G1 X161.199 Y175.054 E.00744
G1 X161.002 Y175.31 E.01203
G1 X160.84 Y175.433 E.00757
G1 X160.578 Y175.532 E.01044
G1 X141.358 Y178.325 E.72339
G1 X141.255 Y178.4 E.00475
G1 X132.656 Y195.822 E.72363
G1 X132.586 Y195.928 E.00475
G1 X132.424 Y196.091 E.00856
G1 X132.198 Y196.214 E.00957
G1 X132.087 Y196.245 E.00427
G1 X131.8 Y196.244 E.01072
G1 X131.731 Y196.224 E.00264
G1 X131.532 Y196.129 E.00822
G1 X131.415 Y196.038 E.00554
G1 X131.237 Y195.817 E.01058
G1 X122.641 Y178.4 E.72339
G1 X122.538 Y178.325 E.00475
G1 X103.316 Y175.532 E.72349
G1 X103.091 Y175.456 E.00884
G1 X102.987 Y175.396 E.00446
G1 X102.798 Y175.216 E.00972
G1 X102.732 Y175.117 E.00446
G1 X102.655 Y174.927 E.00764
G1 X102.649 Y174.803 E.00461
G1 X102.666 Y174.613 E.00712
G1 X102.725 Y174.414 E.00771
G1 X102.879 Y174.18 E.01044
G1 X116.786 Y160.623 E.72339
G1 X116.826 Y160.502 E.00475
G1 X113.542 Y141.357 E.72349
G1 X113.545 Y141.123 E.00871
G1 X113.599 Y140.918 E.00791
G1 X113.724 Y140.723 E.0086
M73 P3 R194
G1 X114.079 Y141.003 F20000
G1 F2400
G1 X114.124 Y140.945 E.00275
G1 X114.333 Y140.896 E.00798
G1 X114.467 Y140.921 E.00509
G1 X131.948 Y150.111 E.73559
G1 X149.429 Y140.921 E.73558
G1 X149.54 Y140.895 E.00426
G1 X149.637 Y140.897 E.00361
G1 X149.777 Y140.948 E.00555
G1 X149.887 Y141.132 E.00798
G1 X149.905 Y141.267 E.00509
G1 X146.567 Y160.732 E.73558
G1 X160.709 Y174.518 E.73558
G1 X160.768 Y174.615 E.00426
G1 X160.796 Y174.708 E.00361
G1 X160.79 Y174.857 E.00555
G1 X160.65 Y175.019 E.00798
G1 X160.527 Y175.078 E.00509
G1 X140.983 Y177.918 E.73558
G1 X132.243 Y195.628 E.73558
G1 X132.168 Y195.714 E.00426
G1 X132.089 Y195.769 E.00361
G1 X131.945 Y195.81 E.00555
G1 X131.848 Y195.782 E.00378
G1 X131.748 Y195.726 E.00425
G1 X131.653 Y195.628 E.00509
G1 X122.913 Y177.918 E.73558
G1 X103.369 Y175.078 E.73558
G1 X103.264 Y175.034 E.00426
G1 X103.187 Y174.975 E.00361
G1 X103.104 Y174.851 E.00555
G1 X103.122 Y174.638 E.00798
G1 X103.187 Y174.518 E.00509
G1 X117.329 Y160.732 E.73558
G1 X113.991 Y141.267 E.73559
G1 X114 Y141.153 E.00426
G1 X114.032 Y141.062 E.00361
G1 X114.041 Y141.05 E.00057
G1 X114.124 Y140.945 E-.05087
G1 X114.333 Y140.896 E-.0814
G1 X114.467 Y140.921 E-.05191
G1 X115.809 Y141.626 E-.57583
G1 E-.04 F2400
G1 X122.182 Y145.826 Z.6 F20000
G1 X145.307 Y161.065 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X145.293 Y161.146 E.00306
G1 X158.107 Y173.634 E.66641
G1 X158.691 Y174.171 E.02956
G1 X157.902 Y174.263 E.02956
G1 X140.196 Y176.834 E.66642
G1 X132.279 Y192.88 E.66642
G1 X131.948 Y193.601 E.02956
G1 X131.617 Y192.88 E.02956
G1 X123.7 Y176.834 E.66642
G1 X105.994 Y174.263 E.66642
G1 X105.206 Y174.171 E.02956
G1 X105.789 Y173.634 E.02956
G1 X118.603 Y161.146 E.66642
G1 X115.576 Y143.512 E.66642
G1 X115.42 Y142.734 E.02956
G1 X116.112 Y143.123 E.02955
G1 X131.948 Y151.451 E.66642
G1 X147.784 Y143.123 E.66642
G1 X148.474 Y142.735 E.02946
G1 X148.316 Y143.53 E.03018
G1 X145.317 Y161.006 E.66044
G1 X145.784 Y160.987 F20000
G1 F2400
G1 X158.421 Y173.302 E.65723
G1 X158.797 Y173.648 E.019
G1 X159.2 Y173.972 E.0193
G1 X159.607 Y174.251 E.01838
G1 X159.942 Y174.578 E.01741
G1 X159.479 Y174.646 E.01741
G1 X158.986 Y174.632 E.01838
G1 X158.468 Y174.658 E.0193
G1 X157.962 Y174.717 E.019
G1 X140.499 Y177.252 E.65723
G1 X132.692 Y193.076 E.65723
G1 X132.479 Y193.54 E.019
G1 X132.295 Y194.024 E.0193
G1 X132.155 Y194.498 E.01838
G1 X131.948 Y194.917 E.0174
G1 X131.741 Y194.498 E.0174
G1 X131.601 Y194.024 E.01838
G1 X131.417 Y193.54 E.0193
G1 X131.204 Y193.076 E.019
G1 X123.397 Y177.252 E.65723
G1 X105.934 Y174.717 E.65723
G1 X105.428 Y174.658 E.019
G1 X104.91 Y174.632 E.0193
G1 X104.417 Y174.646 E.01838
G1 X103.954 Y174.578 E.01741
G1 X104.289 Y174.252 E.01741
G1 X104.696 Y173.972 E.01838
G1 X105.1 Y173.648 E.0193
G1 X105.475 Y173.302 E.019
G1 X118.112 Y160.987 E.65723
G1 X115.127 Y143.595 E.65723
G1 X115.027 Y143.095 E.019
G1 X114.891 Y142.595 E.0193
G1 X114.726 Y142.13 E.01838
G1 X114.65 Y141.671 E.01733
G1 X115.061 Y141.887 E.01727
G1 X115.452 Y142.187 E.01838
G1 X115.886 Y142.471 E.0193
G1 X116.33 Y142.721 E.019
G1 X131.948 Y150.934 E.65723
G1 X147.566 Y142.721 E.65723
G1 X148.01 Y142.471 E.019
G1 X148.444 Y142.187 E.0193
G1 X148.835 Y141.887 E.01838
G1 X149.246 Y141.671 E.01729
G1 X149.167 Y142.148 E.01802
G1 X148.999 Y142.612 E.01839
G1 X148.865 Y143.113 E.01932
G1 X148.766 Y143.613 E.01897
G1 X145.794 Y160.928 E.65433
G1 X147.223 Y162.327 E-.76
G1 E-.04 F2400
G1 X147.389 Y154.697 Z.6 F20000
G1 X147.634 Y143.408 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X147.898 Y143.671 E.014
G1 X147.802 Y144.228 E.02122
G1 X147.359 Y143.785 E.02354
G1 X146.932 Y144.01 E.01814
G1 X147.707 Y144.785 E.04118
G1 X147.611 Y145.341 E.02122
G1 X146.505 Y144.234 E.05881
G1 X146.077 Y144.459 E.01814
G1 X147.516 Y145.898 E.07644
G1 X147.42 Y146.454 E.02122
G1 X145.65 Y144.684 E.09407
G1 X145.222 Y144.909 E.01814
G1 X147.325 Y147.011 E.11171
G1 X147.229 Y147.567 E.02122
G1 X144.795 Y145.133 E.12934
G1 X144.368 Y145.358 E.01814
G1 X147.134 Y148.124 E.14697
G1 X147.038 Y148.681 E.02122
G1 X143.94 Y145.583 E.1646
G1 X143.513 Y145.808 E.01814
G1 X146.943 Y149.237 E.18224
G1 X146.847 Y149.794 E.02122
G1 X143.086 Y146.032 E.19987
G1 X142.658 Y146.257 E.01814
G1 X146.752 Y150.35 E.2175
G1 X146.656 Y150.907 E.02122
G1 X142.231 Y146.482 E.23514
G1 X141.804 Y146.707 E.01814
G1 X146.561 Y151.463 E.25277
G1 X146.465 Y152.02 E.02122
G1 X141.376 Y146.931 E.2704
G1 X140.949 Y147.156 E.01814
G1 X146.369 Y152.577 E.28803
G1 X146.274 Y153.133 E.02122
G1 X140.522 Y147.381 E.30567
G1 X140.094 Y147.606 E.01814
G1 X146.178 Y153.69 E.3233
G1 X146.083 Y154.246 E.02122
G1 X139.667 Y147.83 E.34093
G1 X139.24 Y148.055 E.01814
G1 X145.987 Y154.803 E.35856
G1 X145.892 Y155.359 E.02122
G1 X138.812 Y148.28 E.3762
G1 X138.385 Y148.505 E.01814
G1 X145.796 Y155.916 E.39383
G1 X145.701 Y156.473 E.02122
G1 X137.957 Y148.729 E.41146
G1 X137.53 Y148.954 E.01814
G1 X145.605 Y157.029 E.4291
G1 X145.51 Y157.586 E.02122
G1 X137.103 Y149.179 E.44673
G1 X136.675 Y149.403 E.01814
G1 X145.414 Y158.142 E.46436
G1 X145.319 Y158.699 E.02122
G1 X136.248 Y149.628 E.48199
G1 X135.821 Y149.853 E.01814
G1 X145.223 Y159.255 E.49963
G1 X145.128 Y159.812 E.02122
G1 X135.393 Y150.078 E.51726
G1 X134.966 Y150.302 E.01814
G1 X145.032 Y160.369 E.53489
G1 X144.937 Y160.925 E.02122
G1 X134.539 Y150.527 E.55252
G1 X134.111 Y150.752 E.01814
G1 X157.315 Y173.956 E1.23301
G1 X156.746 Y174.039 E.02162
G1 X133.684 Y150.977 E1.22546
G1 X133.257 Y151.201 E.01814
G1 X156.177 Y174.121 E1.21791
G1 X155.607 Y174.204 E.02162
G1 X132.829 Y151.426 E1.21036
G1 X132.402 Y151.651 E.01814
G1 X155.038 Y174.287 E1.20281
G1 X154.468 Y174.369 E.02162
G1 X131.975 Y151.876 E1.19526
G1 X131.948 Y151.89 E.00113
G1 X130.658 Y151.211 E.05477
G1 X153.899 Y174.452 E1.23496
G1 X153.329 Y174.535 E.02162
G1 X129.283 Y150.488 E1.27779
G1 X127.907 Y149.764 E.05839
G1 X152.76 Y174.617 E1.32062
G1 X152.191 Y174.7 E.02162
G1 X126.532 Y149.041 E1.36345
G1 X125.156 Y148.318 E.05839
G1 X151.621 Y174.783 E1.40628
G1 X151.052 Y174.865 E.02162
G1 X123.781 Y147.595 E1.4491
G1 X122.405 Y146.871 E.05839
G1 X150.482 Y174.948 E1.49193
G1 X149.913 Y175.031 E.02162
G1 X121.03 Y146.148 E1.53476
G1 X119.655 Y145.425 E.05839
G1 X149.343 Y175.113 E1.57759
G1 X148.774 Y175.196 E.02162
G1 X118.279 Y144.701 E1.62042
G1 X116.904 Y143.978 E.05839
G1 X148.205 Y175.279 E1.66324
G1 X147.635 Y175.361 E.02162
G1 X116.009 Y143.735 E1.68054
G1 X116.144 Y144.522 E.03001
G1 X147.066 Y175.444 E1.64311
G1 X146.496 Y175.527 E.02162
G1 X116.279 Y145.31 E1.60567
G1 X116.414 Y146.097 E.03001
G1 X145.927 Y175.609 E1.56823
G1 X145.358 Y175.692 E.02162
G1 X116.549 Y146.884 E1.53079
G1 X116.684 Y147.671 E.03001
G1 X144.788 Y175.775 E1.49336
G1 X144.219 Y175.857 E.02162
G1 X116.82 Y148.458 E1.45592
G1 X116.955 Y149.246 E.03001
G1 X143.649 Y175.94 E1.41848
G1 X143.08 Y176.023 E.02162
G1 X117.09 Y150.033 E1.38104
G1 X117.225 Y150.82 E.03001
G1 X142.51 Y176.105 E1.3436
G1 X141.941 Y176.188 E.02162
G1 X117.36 Y151.607 E1.30617
G1 X117.495 Y152.394 E.03001
G1 X141.372 Y176.271 E1.26873
G1 X140.802 Y176.353 E.02162
G1 X117.63 Y153.182 E1.23129
G1 X117.765 Y153.969 E.03001
G1 X140.233 Y176.436 E1.19385
G1 X139.938 Y176.479 E.0112
G1 X139.834 Y176.689 E.00881
G1 X117.901 Y154.756 E1.16548
G1 X118.036 Y155.543 E.03001
G1 X139.618 Y177.126 E1.14685
G1 X139.403 Y177.563 E.0183
G1 X118.171 Y156.33 E1.12822
G1 X118.306 Y157.118 E.03001
G1 X139.188 Y177.999 E1.1096
G1 X138.972 Y178.436 E.01829
G1 X118.441 Y157.905 E1.09097
G1 X118.576 Y158.692 E.03001
G1 X138.757 Y178.873 E1.07234
G1 X138.541 Y179.309 E.0183
G1 X118.711 Y159.479 E1.05371
G1 X118.846 Y160.267 E.03001
G1 X138.326 Y179.746 E1.03509
G1 X138.11 Y180.183 E.0183
G1 X118.981 Y161.054 E1.01646
G1 X119.021 Y161.282 E.0087
G1 X118.786 Y161.51 E.01231
G1 X137.895 Y180.619 E1.01539
G1 X137.679 Y181.056 E.0183
G1 X118.456 Y161.832 E1.0215
G1 X118.126 Y162.154 E.01733
G1 X137.464 Y181.493 E1.0276
G1 X137.249 Y181.929 E.0183
G1 X117.795 Y162.476 E1.0337
G1 X117.465 Y162.798 E.01733
G1 X137.033 Y182.366 E1.0398
M73 P4 R194
G1 X136.818 Y182.803 E.01829
G1 X117.135 Y163.12 E1.0459
G1 X116.805 Y163.441 E.01733
G1 X136.602 Y183.239 E1.052
G1 X136.387 Y183.676 E.0183
G1 X116.474 Y163.763 E1.0581
G1 X116.144 Y164.085 E.01733
G1 X136.171 Y184.113 E1.0642
G1 X135.956 Y184.549 E.0183
G1 X115.814 Y164.407 E1.0703
G1 X115.484 Y164.729 E.01733
G1 X135.741 Y184.986 E1.07641
G1 X135.525 Y185.423 E.0183
G1 X115.153 Y165.051 E1.08251
G1 X114.823 Y165.373 E.01733
G1 X135.31 Y185.859 E1.08861
G1 X135.094 Y186.296 E.01829
G1 X114.493 Y165.694 E1.09471
G1 X114.163 Y166.016 E.01733
G1 X134.879 Y186.732 E1.10081
G1 X134.663 Y187.169 E.0183
G1 X113.832 Y166.338 E1.10691
G1 X113.502 Y166.66 E.01733
G1 X123.213 Y176.371 E.51601
G1 X123.958 Y176.479 E.02831
G1 X124.579 Y177.737 E.05271
G1 X134.448 Y187.606 E.5244
G1 X134.232 Y188.042 E.01829
G1 X125.214 Y179.024 E.47921
G1 X125.849 Y180.311 E.05393
G1 X134.017 Y188.479 E.43402
G1 X133.802 Y188.916 E.0183
G1 X126.484 Y181.598 E.38882
M73 P4 R193
G1 X127.119 Y182.886 E.05393
G1 X133.586 Y189.352 E.34363
G1 X133.371 Y189.789 E.01829
G1 X127.754 Y184.173 E.29844
G1 X128.389 Y185.46 E.05393
G1 X133.155 Y190.226 E.25325
G1 X132.94 Y190.662 E.0183
G1 X129.024 Y186.747 E.20806
G1 X129.659 Y188.034 E.05393
G1 X132.724 Y191.099 E.16286
G1 X132.509 Y191.536 E.0183
G1 X130.295 Y189.321 E.11767
G1 X130.93 Y190.608 E.05393
G1 X132.294 Y191.972 E.07248
G1 X132.078 Y192.409 E.01829
G1 X131.112 Y191.443 E.05134
G1 X132.078 Y192.409 E-.51926
G1 X132.294 Y191.972 E-.18502
G1 X132.19 Y191.869 E-.05572
G1 E-.04 F2400
G1 X128.177 Y185.376 Z.6 F20000
G1 X122.693 Y176.503 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X113.172 Y166.982 E.50594
G1 X112.841 Y167.304 E.01733
G1 X121.687 Y176.149 E.47004
G1 X120.924 Y176.038 E.02896
G1 X112.511 Y167.625 E.44705
G1 X112.181 Y167.947 E.01733
G1 X120.161 Y175.928 E.42406
G1 X119.399 Y175.817 E.02896
G1 X111.851 Y168.269 E.40108
G1 X111.52 Y168.591 E.01733
G1 X118.636 Y175.706 E.37809
G1 X117.873 Y175.595 E.02896
G1 X111.19 Y168.913 E.3551
G1 X110.86 Y169.235 E.01733
G1 X117.11 Y175.485 E.33212
G1 X116.347 Y175.374 E.02896
G1 X110.53 Y169.556 E.30913
G1 X110.199 Y169.878 E.01733
G1 X115.584 Y175.263 E.28614
G1 X114.822 Y175.152 E.02896
G1 X109.869 Y170.2 E.26316
G1 X109.539 Y170.522 E.01733
G1 X114.059 Y175.042 E.24017
G1 X113.296 Y174.931 E.02896
G1 X109.209 Y170.844 E.21718
G1 X108.878 Y171.166 E.01733
G1 X112.533 Y174.82 E.1942
G1 X111.77 Y174.709 E.02896
G1 X108.548 Y171.487 E.17121
G1 X108.218 Y171.809 E.01733
G1 X111.007 Y174.599 E.14822
G1 X110.245 Y174.488 E.02896
G1 X107.888 Y172.131 E.12524
G1 X107.557 Y172.453 E.01733
G1 X109.482 Y174.377 E.10225
G1 X108.719 Y174.266 E.02896
G1 X107.227 Y172.775 E.07926
G1 X106.897 Y173.097 E.01733
G1 X107.956 Y174.156 E.05628
G1 X107.193 Y174.045 E.02896
G1 X106.567 Y173.418 E.03329
G1 X106.236 Y173.74 E.01733
G1 X106.673 Y174.177 E.02322
G1 X106.236 Y173.74 E-.23486
G1 X106.567 Y173.418 E-.17523
G1 X107.193 Y174.045 E-.33668
G1 X107.228 Y174.05 E-.01323
G1 E-.04 F2400
G1 X104.774 Y174.379 Z.6 F20000
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X104.633 Y174.357 E.00084
G1 X104.734 Y174.257 E.00084
G1 X104.633 Y174.357 E-.37985
G1 X104.774 Y174.379 E-.38015
G1 E-.04 F2400
G1 X107.116 Y167.115 Z.6 F20000
G1 X115.089 Y142.387 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X115.067 Y142.247 E.00084
G1 X115.193 Y142.312 E.00084
G1 X115.067 Y142.247 E-.38036
G1 X115.089 Y142.387 E-.37964
G1 E-.04 F2400
G1 X122.722 Y142.37 Z.6 F20000
G1 X148.703 Y142.312 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X148.777 Y142.263 E.00047
G1 X148.829 Y142.249 E.00039
G1 X148.83 Y142.3 E.00037
G1 X148.798 Y142.415 E.00065
G1 X148.83 Y142.3 E-.76
G1 E-.04 F2400
G1 X151.178 Y149.562 Z.6 F20000
G1 X159.162 Y174.257 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X159.263 Y174.357 E.00084
G1 X159.122 Y174.379 E.00085
G1 X159.263 Y174.357 E-.38048
G1 X159.162 Y174.257 E-.37952
G1 E-.04 F2400
G1 X152.997 Y178.757 Z.6 F20000
G1 X132.012 Y194.076 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X131.948 Y194.203 E.00084
G1 X131.884 Y194.076 E.00084
; CHANGE_LAYER
G1 F2400
G1 X131.948 Y194.203 E-.38
G1 X132.012 Y194.076 E-.38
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
G1 X145.632 Y160.679
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X145.567 Y161.057 E.01273
G1 X159.186 Y174.332 E.63088
G1 X140.365 Y177.067 E.63088
G1 X131.948 Y194.122 E.63088
G1 X123.531 Y177.067 E.63088
G1 X104.71 Y174.332 E.63088
G1 X118.329 Y161.057 E.63088
G1 X115.114 Y142.312 E.63088
G1 X131.948 Y151.162 E.63088
G1 X148.782 Y142.312 E.63088
G1 X145.642 Y160.62 E.61616
G1 X145.988 Y160.92 F20000
G1 F2400
G1 X160.028 Y174.606 E.60246
G1 X140.625 Y177.426 E.60246
G1 X131.948 Y195.008 E.60246
G1 X123.271 Y177.426 E.60246
G1 X103.868 Y174.606 E.60246
G1 X117.908 Y160.92 E.60246
G1 X114.593 Y141.596 E.60246
G1 X131.948 Y150.72 E.60246
G1 X149.303 Y141.596 E.60246
G1 X145.998 Y160.861 E.60062
G1 X147.427 Y162.261 E-.76
G1 E-.04 F2400
G1 X152.442 Y168.014 Z.8 F20000
G1 X157.961 Y174.345 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X158.336 Y173.97 E.01632
G1 X158.066 Y173.706 E.0116
G1 X157.537 Y174.235 E.02299
G1 X156.913 Y174.326 E.01939
G1 X157.796 Y173.443 E.03838
G1 X157.526 Y173.18 E.0116
G1 X156.289 Y174.417 E.05377
G1 X155.665 Y174.507 E.01939
G1 X157.256 Y172.916 E.06916
G1 X156.986 Y172.653 E.0116
G1 X155.041 Y174.598 E.08455
G1 X154.416 Y174.689 E.01939
G1 X156.715 Y172.39 E.09994
G1 X156.445 Y172.126 E.0116
G1 X153.792 Y174.779 E.11534
G1 X153.168 Y174.87 E.01939
G1 X156.175 Y171.863 E.13073
G1 X155.905 Y171.6 E.0116
G1 X152.544 Y174.961 E.14612
G1 X151.92 Y175.051 E.01939
G1 X155.635 Y171.336 E.16151
G1 X155.365 Y171.073 E.0116
G1 X151.295 Y175.142 E.1769
G1 X150.671 Y175.233 E.01939
G1 X155.095 Y170.81 E.19229
G1 X154.824 Y170.546 E.0116
G1 X150.047 Y175.324 E.20768
G1 X149.423 Y175.414 E.01939
G1 X154.554 Y170.283 E.22307
G1 X154.284 Y170.02 E.0116
G1 X148.799 Y175.505 E.23846
G1 X148.175 Y175.596 E.01939
G1 X154.014 Y169.756 E.25385
G1 X153.744 Y169.493 E.0116
G1 X147.55 Y175.686 E.26924
G1 X146.926 Y175.777 E.01939
G1 X153.474 Y169.23 E.28463
G1 X153.203 Y168.966 E.0116
G1 X146.302 Y175.868 E.30002
G1 X145.678 Y175.958 E.01939
G1 X152.933 Y168.703 E.31541
G1 X152.663 Y168.44 E.0116
G1 X145.054 Y176.049 E.3308
G1 X144.429 Y176.14 E.01939
G1 X152.393 Y168.176 E.34619
G1 X152.123 Y167.913 E.0116
G1 X143.805 Y176.231 E.36158
G1 X143.181 Y176.321 E.01939
G1 X151.853 Y167.65 E.37697
G1 X151.583 Y167.386 E.0116
G1 X142.557 Y176.412 E.39237
G1 X141.933 Y176.503 E.01939
G1 X151.312 Y167.123 E.40776
G1 X151.042 Y166.86 E.0116
G1 X141.308 Y176.593 E.42315
G1 X140.684 Y176.684 E.01939
G1 X150.772 Y166.596 E.43854
G1 X150.502 Y166.333 E.0116
G1 X129.145 Y187.69 E.92842
G1 X129.322 Y188.047 E.01224
G1 X139.693 Y177.675 E.45089
G1 X139.174 Y178.728 E.03611
G1 X129.498 Y188.404 E.42063
G1 X129.674 Y188.761 E.01224
G1 X138.654 Y179.782 E.39037
G1 X138.134 Y180.835 E.03611
G1 X129.85 Y189.118 E.3601
G1 X130.027 Y189.476 E.01224
G1 X137.614 Y181.888 E.32984
G1 X137.094 Y182.942 E.03611
G1 X130.203 Y189.833 E.29958
G1 X130.379 Y190.19 E.01224
G1 X136.574 Y183.995 E.26932
G1 X136.055 Y185.048 E.03611
G1 X130.556 Y190.547 E.23905
G1 X130.732 Y190.904 E.01224
G1 X135.535 Y186.102 E.20879
G1 X135.015 Y187.155 E.03611
G1 X130.908 Y191.262 E.17853
G1 X131.084 Y191.619 E.01224
G1 X134.495 Y188.208 E.14827
G1 X133.975 Y189.262 E.03611
G1 X131.261 Y191.976 E.118
G1 X131.437 Y192.333 E.01224
G1 X133.455 Y190.315 E.08774
G1 X132.935 Y191.368 E.03611
G1 X131.613 Y192.69 E.05748
G1 X131.79 Y193.048 E.01224
G1 X132.789 Y192.048 E.04346
G1 X128.842 Y187.459 F20000
G1 F2400
G1 X150.232 Y166.07 E.92985
G1 X149.962 Y165.806 E.0116
G1 X128.793 Y186.975 E.92026
G1 X128.616 Y186.618 E.01224
G1 X149.691 Y165.543 E.91618
G1 X149.421 Y165.28 E.0116
G1 X128.44 Y186.261 E.9121
G1 X128.264 Y185.904 E.01224
G1 X149.151 Y165.016 E.90802
G1 X148.881 Y164.753 E.0116
G1 X128.087 Y185.547 E.90394
G1 X127.911 Y185.189 E.01224
G1 X148.611 Y164.49 E.89986
G1 X148.341 Y164.226 E.0116
G1 X127.735 Y184.832 E.89578
G1 X127.559 Y184.475 E.01224
G1 X148.071 Y163.963 E.8917
G1 X147.8 Y163.7 E.0116
G1 X127.382 Y184.118 E.88762
G1 X127.206 Y183.761 E.01224
G1 X147.53 Y163.436 E.88354
G1 X147.26 Y163.173 E.0116
G1 X127.03 Y183.403 E.87946
G1 X126.853 Y183.046 E.01224
G1 X146.99 Y162.91 E.87538
G1 X146.72 Y162.646 E.0116
G1 X126.677 Y182.689 E.8713
G1 X126.501 Y182.332 E.01224
G1 X146.45 Y162.383 E.86721
G1 X146.18 Y162.12 E.0116
G1 X126.325 Y181.975 E.86313
G1 X126.148 Y181.617 E.01224
G1 X145.909 Y161.856 E.85905
G1 X145.639 Y161.593 E.0116
G1 X125.972 Y181.26 E.85497
G1 X125.796 Y180.903 E.01224
G1 X145.369 Y161.33 E.85089
G1 X145.209 Y161.174 E.00687
G1 X145.254 Y160.911 E.00818
G1 X125.619 Y180.546 E.85355
G1 X125.443 Y180.189 E.01224
G1 X145.364 Y160.267 E.86601
G1 X145.475 Y159.624 E.02008
G1 X125.267 Y179.831 E.87848
G1 X125.091 Y179.474 E.01224
G1 X145.585 Y158.98 E.89094
G1 X145.696 Y158.336 E.02008
G1 X124.914 Y179.117 E.90341
G1 X124.738 Y178.76 E.01224
G1 X145.806 Y157.692 E.91587
G1 X145.917 Y157.048 E.02008
G1 X124.562 Y178.403 E.92834
G1 X124.385 Y178.045 E.01224
G1 X146.027 Y156.404 E.9408
G1 X146.137 Y155.76 E.02008
G1 X124.209 Y177.688 E.95327
G1 X124.033 Y177.331 E.01224
G1 X146.248 Y155.116 E.96573
G1 X146.358 Y154.472 E.02008
G1 X123.857 Y176.974 E.9782
G1 X123.752 Y176.763 E.00724
G1 X123.562 Y176.735 E.00592
G1 X146.469 Y153.828 E.99581
G1 X146.579 Y153.184 E.02008
G1 X123.096 Y176.667 E1.02086
G1 X122.63 Y176.6 E.01447
G1 X146.69 Y152.54 E1.04591
G1 X146.8 Y151.896 E.02008
G1 X122.165 Y176.532 E1.07096
G1 X121.699 Y176.464 E.01447
G1 X146.911 Y151.252 E1.09601
G1 X147.021 Y150.609 E.02008
G1 X121.233 Y176.397 E1.12106
G1 X120.767 Y176.329 E.01447
G1 X147.131 Y149.965 E1.14611
G1 X147.242 Y149.321 E.02008
G1 X120.301 Y176.261 E1.17116
G1 X119.836 Y176.193 E.01447
G1 X147.352 Y148.677 E1.19621
G1 X147.463 Y148.033 E.02008
G1 X119.37 Y176.126 E1.22126
G1 X118.904 Y176.058 E.01447
G1 X147.573 Y147.389 E1.24631
G1 X147.684 Y146.745 E.02008
G1 X118.438 Y175.99 E1.27136
G1 X117.972 Y175.923 E.01447
G1 X147.794 Y146.101 E1.29641
G1 X147.905 Y145.457 E.02008
G1 X117.507 Y175.855 E1.32146
G1 X117.041 Y175.787 E.01447
G1 X148.015 Y144.813 E1.34651
G1 X148.125 Y144.169 E.02008
G1 X116.575 Y175.72 E1.37157
G1 X116.109 Y175.652 E.01447
G1 X148.236 Y143.525 E1.39662
G1 X148.339 Y142.922 E.01883
G1 X148.269 Y142.958 E.00243
G1 X115.643 Y175.584 E1.41832
M73 P4 R192
G1 X115.178 Y175.517 E.01447
G1 X147.144 Y143.55 E1.38967
G1 X146.02 Y144.141 E.03906
G1 X114.712 Y175.449 E1.36102
G1 X114.246 Y175.381 E.01447
G1 X144.895 Y144.732 E1.33237
G1 X143.77 Y145.324 E.03906
G1 X113.78 Y175.314 E1.30372
G1 X113.314 Y175.246 E.01447
G1 X142.645 Y145.915 E1.27507
G1 X141.52 Y146.507 E.03906
G1 X112.849 Y175.178 E1.24642
G1 X112.383 Y175.111 E.01447
G1 X140.395 Y147.098 E1.21777
G1 X139.27 Y147.689 E.03906
G1 X111.917 Y175.043 E1.18912
G1 X111.451 Y174.975 E.01447
G1 X138.146 Y148.281 E1.16047
G1 X137.021 Y148.872 E.03906
G1 X110.985 Y174.907 E1.13181
G1 X110.52 Y174.84 E.01447
G1 X135.896 Y149.463 E1.10316
G1 X134.771 Y150.055 E.03907
G1 X110.054 Y174.772 E1.07451
G1 X109.588 Y174.704 E.01447
G1 X133.646 Y150.646 E1.04586
G1 X132.521 Y151.238 E.03907
G1 X109.122 Y174.637 E1.01721
G1 X108.656 Y174.569 E.01447
G1 X131.777 Y151.449 E1.00509
G1 X131.427 Y151.265 E.01214
G1 X108.191 Y174.501 E1.01014
G1 X107.725 Y174.434 E.01447
G1 X131.077 Y151.081 E1.01518
G1 X130.728 Y150.897 E.01214
G1 X107.259 Y174.366 E1.02023
G1 X106.793 Y174.298 E.01447
G1 X130.378 Y150.714 E1.02528
G1 X130.028 Y150.53 E.01214
G1 X106.327 Y174.231 E1.03033
G1 X105.862 Y174.163 E.01447
G1 X129.679 Y150.346 E1.03538
G1 X129.329 Y150.162 E.01214
G1 X118.633 Y160.858 E.46497
G1 X118.555 Y160.403 E.0142
G1 X128.979 Y149.978 E.45317
G1 X128.63 Y149.794 E.01214
G1 X118.477 Y159.947 E.44136
G1 X118.399 Y159.492 E.0142
G1 X128.28 Y149.611 E.42956
G1 X127.93 Y149.427 E.01214
G1 X118.321 Y159.036 E.41775
G1 X118.243 Y158.581 E.0142
G1 X127.581 Y149.243 E.40595
G1 X127.231 Y149.059 E.01214
G1 X118.164 Y158.126 E.39414
G1 X118.086 Y157.67 E.0142
G1 X126.881 Y148.875 E.38234
G1 X126.532 Y148.691 E.01214
G1 X118.008 Y157.215 E.37053
G1 X117.93 Y156.76 E.0142
G1 X126.182 Y148.508 E.35873
G1 X125.832 Y148.324 E.01214
G1 X117.852 Y156.304 E.34692
G1 X117.774 Y155.849 E.0142
G1 X125.483 Y148.14 E.33512
G1 X125.133 Y147.956 E.01214
G1 X117.696 Y155.393 E.32331
G1 X117.618 Y154.938 E.0142
G1 X124.783 Y147.772 E.31151
G1 X124.434 Y147.588 E.01214
G1 X117.54 Y154.483 E.2997
G1 X117.462 Y154.027 E.0142
G1 X124.084 Y147.405 E.2879
G1 X123.734 Y147.221 E.01214
G1 X117.383 Y153.572 E.27609
G1 X117.305 Y153.117 E.0142
G1 X123.385 Y147.037 E.26429
G1 X123.035 Y146.853 E.01214
G1 X117.227 Y152.661 E.25248
G1 X117.149 Y152.206 E.0142
G1 X122.686 Y146.669 E.24068
G1 X122.336 Y146.486 E.01214
G1 X117.071 Y151.75 E.22887
G1 X116.993 Y151.295 E.0142
G1 X121.986 Y146.302 E.21707
G1 X121.637 Y146.118 E.01214
G1 X116.915 Y150.84 E.20526
G1 X116.837 Y150.384 E.0142
G1 X121.287 Y145.934 E.19346
G1 X120.937 Y145.75 E.01214
G1 X116.759 Y149.929 E.18165
G1 X116.68 Y149.473 E.0142
G1 X120.588 Y145.566 E.16985
G1 X120.238 Y145.383 E.01214
G1 X116.602 Y149.018 E.15804
G1 X116.524 Y148.563 E.0142
G1 X119.888 Y145.199 E.14624
G1 X119.539 Y145.015 E.01214
G1 X116.446 Y148.107 E.13443
G1 X116.368 Y147.652 E.0142
G1 X119.189 Y144.831 E.12263
G1 X118.839 Y144.647 E.01214
G1 X116.29 Y147.197 E.11082
G1 X116.212 Y146.741 E.0142
G1 X118.49 Y144.463 E.09902
G1 X118.14 Y144.28 E.01214
G1 X116.134 Y146.286 E.08721
G1 X116.056 Y145.83 E.0142
G1 X117.79 Y144.096 E.07541
G1 X117.441 Y143.912 E.01214
G1 X115.978 Y145.375 E.0636
G1 X115.899 Y144.92 E.0142
G1 X117.091 Y143.728 E.0518
G1 X116.741 Y143.544 E.01214
G1 X115.821 Y144.464 E.03999
G1 X115.743 Y144.009 E.0142
G1 X116.392 Y143.36 E.02819
G1 X116.042 Y143.177 E.01214
G1 X115.665 Y143.554 E.01638
M73 P5 R192
G1 X115.587 Y143.098 E.0142
G1 X115.818 Y142.867 E.01004
; CHANGE_LAYER
G1 F2400
G1 X115.587 Y143.098 E-.12413
G1 X115.665 Y143.554 E-.17557
G1 X116.042 Y143.177 E-.20254
G1 X116.392 Y143.36 E-.15011
G1 X116.191 Y143.561 E-.10765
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
G1 X145.632 Y160.679
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X145.567 Y161.057 E.01273
G1 X159.186 Y174.332 E.63088
G1 X140.365 Y177.067 E.63088
G1 X131.948 Y194.122 E.63088
G1 X123.531 Y177.067 E.63088
G1 X104.71 Y174.332 E.63088
G1 X118.329 Y161.057 E.63088
G1 X115.114 Y142.312 E.63088
G1 X131.948 Y151.162 E.63088
G1 X148.782 Y142.312 E.63088
G1 X145.642 Y160.62 E.61616
G1 X145.988 Y160.92 F20000
G1 F2400
G1 X160.028 Y174.606 E.60246
G1 X140.625 Y177.426 E.60246
G1 X131.948 Y195.008 E.60246
G1 X123.271 Y177.426 E.60246
G1 X103.868 Y174.606 E.60246
G1 X117.908 Y160.92 E.60246
G1 X114.593 Y141.596 E.60246
G1 X131.948 Y150.72 E.60246
G1 X149.303 Y141.596 E.60246
G1 X145.998 Y160.861 E.60062
G1 X147.427 Y162.261 E-.76
G1 E-.04 F2400
G1 X147.84 Y154.64 Z1 F20000
G1 X148.456 Y143.244 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X148.205 Y142.992 E.01093
G1 X147.855 Y143.176 E.01214
G1 X148.231 Y143.552 E.01635
G1 X148.153 Y144.008 E.0142
G1 X147.506 Y143.36 E.02815
G1 X147.156 Y143.544 E.01214
G1 X148.075 Y144.463 E.03996
G1 X147.997 Y144.918 E.0142
G1 X146.806 Y143.728 E.05176
G1 X146.457 Y143.911 E.01214
G1 X147.919 Y145.374 E.06357
G1 X147.841 Y145.829 E.0142
G1 X146.107 Y144.095 E.07537
G1 X145.757 Y144.279 E.01214
G1 X147.763 Y146.284 E.08718
G1 X147.684 Y146.74 E.0142
G1 X145.408 Y144.463 E.09898
G1 X145.058 Y144.647 E.01214
G1 X147.606 Y147.195 E.11079
G1 X147.528 Y147.651 E.0142
G1 X144.708 Y144.831 E.12259
G1 X144.359 Y145.014 E.01214
G1 X147.45 Y148.106 E.1344
G1 X147.372 Y148.561 E.0142
G1 X144.009 Y145.198 E.1462
G1 X143.659 Y145.382 E.01214
G1 X147.294 Y149.017 E.15801
G1 X147.216 Y149.472 E.0142
G1 X143.31 Y145.566 E.16981
G1 X142.96 Y145.75 E.01214
G1 X147.138 Y149.927 E.18162
G1 X147.06 Y150.383 E.0142
G1 X142.61 Y145.933 E.19342
G1 X142.261 Y146.117 E.01214
G1 X146.982 Y150.838 E.20523
G1 X146.903 Y151.294 E.0142
G1 X141.911 Y146.301 E.21703
G1 X141.561 Y146.485 E.01214
G1 X146.825 Y151.749 E.22884
G1 X146.747 Y152.204 E.0142
M73 P5 R191
G1 X141.212 Y146.669 E.24064
G1 X140.862 Y146.853 E.01214
G1 X146.669 Y152.66 E.25245
G1 X146.591 Y153.115 E.0142
G1 X140.512 Y147.036 E.26425
G1 X140.163 Y147.22 E.01214
G1 X146.513 Y153.57 E.27606
G1 X146.435 Y154.026 E.0142
G1 X139.813 Y147.404 E.28786
G1 X139.463 Y147.588 E.01214
G1 X146.357 Y154.481 E.29967
G1 X146.279 Y154.937 E.0142
G1 X139.114 Y147.772 E.31147
G1 X138.764 Y147.956 E.01214
G1 X146.201 Y155.392 E.32328
G1 X146.122 Y155.847 E.0142
G1 X138.414 Y148.139 E.33508
G1 X138.065 Y148.323 E.01214
G1 X146.044 Y156.303 E.34689
G1 X145.966 Y156.758 E.0142
G1 X137.715 Y148.507 E.35869
G1 X137.365 Y148.691 E.01214
G1 X145.888 Y157.214 E.3705
G1 X145.81 Y157.669 E.0142
G1 X137.016 Y148.875 E.3823
G1 X136.666 Y149.059 E.01214
G1 X145.732 Y158.124 E.39411
G1 X145.654 Y158.58 E.0142
G1 X136.316 Y149.242 E.40591
G1 X135.967 Y149.426 E.01214
G1 X145.576 Y159.035 E.41772
G1 X145.498 Y159.49 E.0142
G1 X135.617 Y149.61 E.42952
G1 X135.268 Y149.794 E.01214
G1 X145.419 Y159.946 E.44133
G1 X145.341 Y160.401 E.0142
G1 X134.918 Y149.978 E.45313
G1 X134.568 Y150.161 E.01214
G1 X145.263 Y160.857 E.46494
G1 X145.209 Y161.174 E.00989
G1 X158.47 Y174.1 E.56925
G1 X158.036 Y174.163 E.01348
G1 X134.219 Y150.345 E1.03539
G1 X133.869 Y150.529 E.01214
G1 X157.57 Y174.23 E1.03035
G1 X157.104 Y174.298 E.01447
G1 X133.519 Y150.713 E1.0253
G1 X133.17 Y150.897 E.01214
G1 X156.639 Y174.366 E1.02025
G1 X156.173 Y174.433 E.01447
G1 X132.82 Y151.081 E1.0152
G1 X132.47 Y151.264 E.01214
G1 X155.707 Y174.501 E1.01015
G1 X155.241 Y174.569 E.01447
G1 X132.121 Y151.448 E1.0051
G1 X131.948 Y151.539 E.00599
G1 X131.378 Y151.239 E.01979
G1 X154.775 Y174.637 E1.01712
G1 X154.31 Y174.704 E.01447
G1 X130.253 Y150.648 E1.04577
G1 X129.129 Y150.057 E.03906
G1 X153.844 Y174.772 E1.07442
G1 X153.378 Y174.84 E.01447
G1 X128.004 Y149.465 E1.10308
G1 X126.879 Y148.874 E.03906
G1 X152.912 Y174.907 E1.13173
G1 X152.446 Y174.975 E.01447
G1 X125.754 Y148.283 E1.16038
G1 X124.629 Y147.691 E.03906
G1 X151.981 Y175.043 E1.18903
G1 X151.515 Y175.11 E.01447
G1 X123.504 Y147.1 E1.21768
G1 X122.379 Y146.508 E.03906
G1 X151.049 Y175.178 E1.24633
G1 X150.583 Y175.246 E.01447
G1 X121.255 Y145.917 E1.27498
G1 X120.13 Y145.326 E.03906
G1 X150.117 Y175.313 E1.30363
G1 X149.652 Y175.381 E.01447
G1 X119.005 Y144.734 E1.33228
G1 X117.88 Y144.143 E.03907
G1 X149.186 Y175.449 E1.36093
G1 X148.72 Y175.516 E.01447
G1 X116.755 Y143.552 E1.38958
G1 X115.63 Y142.96 E.03907
G1 X148.254 Y175.584 E1.41823
G1 X147.788 Y175.652 E.01447
G1 X115.66 Y143.523 E1.39669
G1 X115.77 Y144.167 E.02008
G1 X147.323 Y175.719 E1.37164
G1 X146.857 Y175.787 E.01447
G1 X115.881 Y144.811 E1.34659
G1 X115.991 Y145.455 E.02008
G1 X146.391 Y175.855 E1.32154
G1 X145.925 Y175.923 E.01447
G1 X116.102 Y146.099 E1.29649
G1 X116.212 Y146.743 E.02008
G1 X145.459 Y175.99 E1.27144
G1 X144.994 Y176.058 E.01447
G1 X116.323 Y147.387 E1.24639
G1 X116.433 Y148.031 E.02008
G1 X144.528 Y176.126 E1.22134
G1 X144.062 Y176.193 E.01447
G1 X116.543 Y148.675 E1.19629
G1 X116.654 Y149.319 E.02008
G1 X143.596 Y176.261 E1.17124
G1 X143.13 Y176.329 E.01447
G1 X116.764 Y149.963 E1.14619
G1 X116.875 Y150.607 E.02008
G1 X142.665 Y176.396 E1.12114
G1 X142.199 Y176.464 E.01447
G1 X116.985 Y151.25 E1.09609
G1 X117.096 Y151.894 E.02008
G1 X141.733 Y176.532 E1.07104
G1 X141.267 Y176.599 E.01447
G1 X117.206 Y152.538 E1.04599
G1 X117.317 Y153.182 E.02008
G1 X140.801 Y176.667 E1.02094
G1 X140.336 Y176.735 E.01447
G1 X117.427 Y153.826 E.99589
G1 X117.537 Y154.47 E.02008
G1 X140.04 Y176.973 E.97824
G1 X139.864 Y177.33 E.01224
G1 X117.648 Y155.114 E.96577
G1 X117.758 Y155.758 E.02008
G1 X139.687 Y177.687 E.95331
G1 X139.511 Y178.044 E.01224
G1 X117.869 Y156.402 E.94084
G1 X117.979 Y157.046 E.02008
G1 X139.335 Y178.401 E.92838
G1 X139.159 Y178.759 E.01224
G1 X118.09 Y157.69 E.91591
G1 X118.2 Y158.334 E.02008
G1 X138.982 Y179.116 E.90345
G1 X138.806 Y179.473 E.01224
G1 X118.311 Y158.978 E.89098
G1 X118.421 Y159.622 E.02008
G1 X138.63 Y179.83 E.87852
G1 X138.453 Y180.187 E.01224
G1 X118.531 Y160.265 E.86605
G1 X118.642 Y160.909 E.02008
G1 X138.277 Y180.545 E.85359
G1 X138.101 Y180.902 E.01224
G1 X118.528 Y161.329 E.85088
G1 X118.258 Y161.592 E.0116
G1 X137.925 Y181.259 E.85496
G1 X137.748 Y181.616 E.01224
G1 X117.988 Y161.856 E.85904
G1 X117.717 Y162.119 E.0116
G1 X137.572 Y181.973 E.86312
G1 X137.396 Y182.331 E.01224
G1 X117.447 Y162.382 E.8672
G1 X117.177 Y162.646 E.0116
G1 X137.219 Y182.688 E.87128
G1 X137.043 Y183.045 E.01224
G1 X116.907 Y162.909 E.87536
G1 X116.637 Y163.172 E.0116
G1 X136.867 Y183.402 E.87944
G1 X136.691 Y183.759 E.01224
G1 X116.367 Y163.436 E.88352
G1 X116.097 Y163.699 E.0116
G1 X136.514 Y184.117 E.88761
G1 X136.338 Y184.474 E.01224
G1 X115.826 Y163.962 E.89169
G1 X115.556 Y164.225 E.0116
G1 X136.162 Y184.831 E.89577
G1 X135.985 Y185.188 E.01224
G1 X115.286 Y164.489 E.89985
G1 X115.016 Y164.752 E.0116
G1 X135.809 Y185.545 E.90393
G1 X135.633 Y185.903 E.01224
G1 X114.746 Y165.015 E.90801
G1 X114.476 Y165.279 E.0116
G1 X135.457 Y186.26 E.91209
G1 X135.28 Y186.617 E.01224
G1 X114.205 Y165.542 E.91617
G1 X113.935 Y165.805 E.0116
G1 X135.104 Y186.974 E.92025
G1 X134.928 Y187.331 E.01224
G1 X113.665 Y166.069 E.92433
G1 X113.395 Y166.332 E.0116
G1 X134.751 Y187.689 E.92841
G1 X134.575 Y188.046 E.01224
G1 X124.201 Y177.672 E.45099
G1 X124.721 Y178.725 E.03611
G1 X134.399 Y188.403 E.42072
G1 X134.223 Y188.76 E.01224
G1 X125.241 Y179.778 E.39046
G1 X125.761 Y180.832 E.03611
G1 X134.046 Y189.117 E.3602
G1 X133.87 Y189.475 E.01224
G1 X126.28 Y181.885 E.32993
G1 X126.8 Y182.938 E.03611
G1 X133.694 Y189.832 E.29967
G1 X133.517 Y190.189 E.01224
G1 X127.32 Y183.992 E.26941
G1 X127.84 Y185.045 E.03611
G1 X133.341 Y190.546 E.23915
G1 X133.165 Y190.903 E.01224
G1 X128.36 Y186.098 E.20888
G1 X128.88 Y187.152 E.03611
G1 X132.989 Y191.261 E.17862
M73 P5 R190
G1 X132.812 Y191.618 E.01224
G1 X129.4 Y188.205 E.14836
G1 X129.919 Y189.258 E.03611
G1 X132.636 Y191.975 E.1181
G1 X132.46 Y192.332 E.01224
G1 X130.439 Y190.312 E.08783
G1 X130.959 Y191.365 E.03611
G1 X132.283 Y192.689 E.05757
G1 X132.107 Y193.047 E.01224
G1 X131.105 Y192.045 E.04355
G1 X132.107 Y193.047 E-.53836
G1 X132.283 Y192.689 E-.15137
G1 X132.153 Y192.559 E-.07028
G1 E-.04 F2400
G1 X128.436 Y185.892 Z1 F20000
G1 X123.414 Y176.885 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X113.125 Y166.595 E.44731
G1 X112.855 Y166.859 E.0116
G1 X122.59 Y176.594 E.42319
G1 X121.965 Y176.503 E.01939
G1 X112.585 Y167.122 E.4078
G1 X112.314 Y167.385 E.0116
G1 X121.341 Y176.412 E.39241
G1 X120.717 Y176.322 E.01939
G1 X112.044 Y167.649 E.37702
G1 X111.774 Y167.912 E.0116
G1 X120.093 Y176.231 E.36163
G1 X119.469 Y176.14 E.01939
G1 X111.504 Y168.175 E.34624
G1 X111.234 Y168.439 E.0116
G1 X118.844 Y176.049 E.33085
G1 X118.22 Y175.959 E.01939
G1 X110.964 Y168.702 E.31546
G1 X110.693 Y168.965 E.0116
G1 X117.596 Y175.868 E.30007
G1 X116.972 Y175.777 E.01939
G1 X110.423 Y169.229 E.28468
G1 X110.153 Y169.492 E.0116
G1 X116.348 Y175.687 E.26929
G1 X115.724 Y175.596 E.01939
G1 X109.883 Y169.755 E.2539
G1 X109.613 Y170.019 E.0116
G1 X115.099 Y175.505 E.23851
G1 X114.475 Y175.415 E.01939
G1 X109.343 Y170.282 E.22312
G1 X109.073 Y170.545 E.0116
G1 X113.851 Y175.324 E.20773
G1 X113.227 Y175.233 E.01939
G1 X108.802 Y170.809 E.19234
G1 X108.532 Y171.072 E.0116
G1 X112.603 Y175.142 E.17695
G1 X111.978 Y175.052 E.01939
G1 X108.262 Y171.335 E.16155
G1 X107.992 Y171.599 E.0116
G1 X111.354 Y174.961 E.14616
G1 X110.73 Y174.87 E.01939
G1 X107.722 Y171.862 E.13077
G1 X107.452 Y172.125 E.0116
G1 X110.106 Y174.78 E.11538
G1 X109.482 Y174.689 E.01939
G1 X107.182 Y172.389 E.09999
G1 X106.911 Y172.652 E.0116
G1 X108.858 Y174.598 E.0846
G1 X108.233 Y174.508 E.01939
G1 X106.641 Y172.915 E.06921
G1 X106.371 Y173.179 E.0116
G1 X107.609 Y174.417 E.05382
G1 X106.985 Y174.326 E.01939
G1 X106.101 Y173.442 E.03843
G1 X105.831 Y173.705 E.0116
G1 X106.361 Y174.235 E.02304
G1 X105.737 Y174.145 E.01939
G1 X105.441 Y173.849 E.01287
; CHANGE_LAYER
; LAYER_HEIGHT: 0.200000
; LINE_WIDTH: 0.379500
G1 X145.988007 Y160.919998 Z0.600000 F20000.000000 E-.8
; Layers: 3
M106 S255
M106 P2 S178
M106 P3 S150
G0 X145.988007 Y160.919998 Z0.800000 F2400.000000
G1 E0.80000 F1800.00000
G1 X160.02800 Y174.60600 Z0.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z0.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z0.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z0.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z0.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z0.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z0.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z0.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z0.80000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z0.80000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z0.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z0.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z0.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z0.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z0.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z0.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z0.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z0.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z0.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z0.80000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z0.80000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z0.80000 E0.00707 F2400.00000
; Layers: 4
G0 X145.98801 Y160.92000 Z1.00000 F2400.00000
G1 X160.02800 Y174.60600 Z1.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z1.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z1.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z1.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z1.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z1.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z1.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z1.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z1.00000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z1.00000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z1.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z1.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z1.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z1.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z1.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z1.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z1.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z1.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z1.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z1.00000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z1.00000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z1.00000 E0.00707 F2400.00000
; Layers: 5
G0 X145.98801 Y160.92000 Z1.20000 F2400.00000
G1 X160.02800 Y174.60600 Z1.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z1.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z1.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z1.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z1.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z1.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z1.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z1.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z1.20000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z1.20000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z1.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z1.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z1.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z1.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z1.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z1.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z1.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z1.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z1.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z1.20000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z1.20000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z1.20000 E0.00707 F2400.00000
; Layers: 6
G0 X145.98801 Y160.92000 Z1.40000 F2400.00000
G1 X160.02800 Y174.60600 Z1.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z1.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z1.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z1.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z1.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z1.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z1.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z1.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z1.40000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z1.40000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z1.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z1.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z1.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z1.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z1.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z1.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z1.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z1.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z1.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z1.40000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z1.40000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z1.40000 E0.00707 F2400.00000
; Layers: 7
G0 X145.98801 Y160.92000 Z1.60000 F2400.00000
G1 X160.02800 Y174.60600 Z1.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z1.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z1.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z1.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z1.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z1.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z1.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z1.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z1.60000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z1.60000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z1.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z1.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z1.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z1.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z1.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z1.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z1.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z1.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z1.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z1.60000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z1.60000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z1.60000 E0.00707 F2400.00000
; Layers: 8
G0 X145.98801 Y160.92000 Z1.80000 F2400.00000
G1 X160.02800 Y174.60600 Z1.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z1.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z1.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z1.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z1.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z1.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z1.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z1.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z1.80000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z1.80000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z1.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z1.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z1.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z1.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z1.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z1.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z1.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z1.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z1.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z1.80000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z1.80000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z1.80000 E0.00707 F2400.00000
; Layers: 9
G0 X145.98801 Y160.92000 Z2.00000 F2400.00000
G1 X160.02800 Y174.60600 Z2.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z2.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z2.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z2.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z2.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z2.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z2.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z2.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z2.00000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z2.00000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z2.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z2.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z2.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z2.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z2.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z2.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z2.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z2.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z2.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z2.00000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z2.00000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z2.00000 E0.00707 F2400.00000
; Layers: 10
G0 X145.98801 Y160.92000 Z2.20000 F2400.00000
G1 X160.02800 Y174.60600 Z2.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z2.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z2.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z2.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z2.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z2.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z2.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z2.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z2.20000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z2.20000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z2.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z2.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z2.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z2.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z2.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z2.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z2.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z2.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z2.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z2.20000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z2.20000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z2.20000 E0.00707 F2400.00000
; Layers: 11
G0 X145.98801 Y160.92000 Z2.40000 F2400.00000
G1 X160.02800 Y174.60600 Z2.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z2.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z2.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z2.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z2.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z2.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z2.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z2.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z2.40000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z2.40000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z2.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z2.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z2.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z2.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z2.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z2.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z2.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z2.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z2.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z2.40000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z2.40000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z2.40000 E0.00707 F2400.00000
; Layers: 12
G0 X145.98801 Y160.92000 Z2.60000 F2400.00000
G1 X160.02800 Y174.60600 Z2.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z2.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z2.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z2.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z2.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z2.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z2.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z2.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z2.60000 E0.64704 F2400.00000
G1 X149.28999 Y141.66701 Z2.60000 E0.00238 F2400.00000
G1 X145.98801 Y160.92000 Z2.60000 E0.64463 F2400.00000
G1 X145.58024 Y161.05249 Z2.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z2.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z2.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z2.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z2.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z2.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z2.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z2.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z2.60000 E0.62825 F2400.00000
G1 X148.79807 Y142.29019 Z2.60000 E0.62821 F2400.00000
G1 X145.58024 Y161.05249 Z2.60000 E0.62820 F2400.00000
G1 X145.98801 Y160.92000 Z2.60000 E0.00707 F2400.00000
; Layers: 13
G0 X145.98801 Y160.92000 Z2.80000 F2400.00000
G1 X160.02800 Y174.60600 Z2.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z2.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z2.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z2.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z2.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z2.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z2.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z2.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z2.80000 E0.64704 F2400.00000
G1 X149.28400 Y141.70599 Z2.80000 E0.00368 F2400.00000
G1 X145.98801 Y160.92000 Z2.80000 E0.64332 F2400.00000
G1 X145.58024 Y161.05248 Z2.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z2.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z2.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z2.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z2.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z2.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z2.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z2.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z2.80000 E0.62825 F2400.00000
G1 X148.79881 Y142.28981 Z2.80000 E0.62824 F2400.00000
G1 X145.58024 Y161.05248 Z2.80000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z2.80000 E0.00707 F2400.00000
; Layers: 14
G0 X145.98801 Y160.92000 Z3.00000 F2400.00000
G1 X160.02800 Y174.60600 Z3.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z3.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z3.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z3.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z3.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z3.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z3.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z3.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z3.00000 E0.64704 F2400.00000
G1 X149.27699 Y141.74600 Z3.00000 E0.00502 F2400.00000
G1 X145.98801 Y160.92000 Z3.00000 E0.64198 F2400.00000
G1 X145.58024 Y161.05248 Z3.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z3.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z3.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z3.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z3.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z3.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z3.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z3.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z3.00000 E0.62825 F2400.00000
G1 X148.79866 Y142.28989 Z3.00000 E0.62824 F2400.00000
G1 X145.58024 Y161.05248 Z3.00000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z3.00000 E0.00707 F2400.00000
; Layers: 15
G0 X145.98801 Y160.92000 Z3.20000 F2400.00000
G1 X160.02800 Y174.60600 Z3.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z3.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z3.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z3.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z3.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z3.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z3.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z3.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z3.20000 E0.64704 F2400.00000
G1 X149.27000 Y141.78500 Z3.20000 E0.00633 F2400.00000
G1 X145.98801 Y160.92000 Z3.20000 E0.64068 F2400.00000
G1 X145.58024 Y161.05248 Z3.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z3.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z3.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z3.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z3.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z3.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z3.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z3.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z3.20000 E0.62825 F2400.00000
G1 X148.79834 Y142.29005 Z3.20000 E0.62822 F2400.00000
G1 X145.58024 Y161.05248 Z3.20000 E0.62820 F2400.00000
G1 X145.98801 Y160.92000 Z3.20000 E0.00707 F2400.00000
; Layers: 16
G0 X145.98801 Y160.92000 Z3.40000 F2400.00000
G1 X160.02800 Y174.60600 Z3.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z3.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z3.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z3.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z3.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z3.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z3.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z3.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z3.40000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z3.40000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z3.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z3.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z3.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z3.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z3.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z3.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z3.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z3.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z3.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z3.40000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z3.40000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z3.40000 E0.00707 F2400.00000
; Layers: 17
G0 X145.98801 Y160.92000 Z3.60000 F2400.00000
G1 X160.02800 Y174.60600 Z3.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z3.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z3.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z3.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z3.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z3.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z3.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z3.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z3.60000 E0.64704 F2400.00000
G1 X149.25700 Y141.86301 Z3.60000 E0.00894 F2400.00000
G1 X145.98801 Y160.92000 Z3.60000 E0.63807 F2400.00000
G1 X145.58024 Y161.05248 Z3.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z3.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z3.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z3.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z3.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z3.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z3.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z3.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z3.60000 E0.62825 F2400.00000
G1 X148.79874 Y142.28984 Z3.60000 E0.62824 F2400.00000
G1 X145.58024 Y161.05248 Z3.60000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z3.60000 E0.00707 F2400.00000
; Layers: 18
G0 X145.98801 Y160.92000 Z3.80000 F2400.00000
G1 X160.02800 Y174.60600 Z3.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z3.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z3.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z3.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z3.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z3.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z3.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z3.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z3.80000 E0.64704 F2400.00000
G1 X149.25000 Y141.90300 Z3.80000 E0.01028 F2400.00000
G1 X145.98801 Y160.92000 Z3.80000 E0.63673 F2400.00000
G1 X145.58024 Y161.05248 Z3.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z3.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z3.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z3.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z3.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z3.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z3.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z3.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z3.80000 E0.62825 F2400.00000
G1 X148.79859 Y142.28992 Z3.80000 E0.62823 F2400.00000
G1 X145.58024 Y161.05248 Z3.80000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z3.80000 E0.00707 F2400.00000
; Layers: 19
G0 X145.98801 Y160.92000 Z4.00000 F2400.00000
G1 X160.02800 Y174.60600 Z4.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z4.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z4.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z4.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z4.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z4.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z4.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z4.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z4.00000 E0.64704 F2400.00000
G1 X149.24300 Y141.94200 Z4.00000 E0.01159 F2400.00000
G1 X145.98801 Y160.92000 Z4.00000 E0.63542 F2400.00000
G1 X145.58024 Y161.05249 Z4.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z4.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z4.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z4.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z4.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z4.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z4.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z4.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z4.00000 E0.62825 F2400.00000
G1 X148.79825 Y142.29010 Z4.00000 E0.62822 F2400.00000
G1 X145.58024 Y161.05249 Z4.00000 E0.62820 F2400.00000
G1 X145.98801 Y160.92000 Z4.00000 E0.00707 F2400.00000
; Layers: 20
G0 X145.98801 Y160.92000 Z4.20000 F2400.00000
G1 X160.02800 Y174.60600 Z4.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z4.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z4.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z4.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z4.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z4.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z4.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z4.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z4.20000 E0.64704 F2400.00000
G1 X149.23700 Y141.98100 Z4.20000 E0.01289 F2400.00000
G1 X145.98801 Y160.92000 Z4.20000 E0.63412 F2400.00000
G1 X145.58024 Y161.05248 Z4.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z4.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z4.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z4.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z4.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z4.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z4.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z4.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z4.20000 E0.62825 F2400.00000
G1 X148.79900 Y142.28971 Z4.20000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z4.20000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z4.20000 E0.00707 F2400.00000
; Layers: 21
G0 X145.98801 Y160.92000 Z4.40000 F2400.00000
G1 X160.02800 Y174.60600 Z4.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z4.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z4.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z4.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z4.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z4.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z4.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z4.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z4.40000 E0.64704 F2400.00000
G1 X149.23000 Y142.02100 Z4.40000 E0.01423 F2400.00000
G1 X145.98801 Y160.92000 Z4.40000 E0.63278 F2400.00000
G1 X145.58024 Y161.05248 Z4.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z4.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z4.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z4.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z4.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z4.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z4.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z4.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z4.40000 E0.62825 F2400.00000
G1 X148.79884 Y142.28979 Z4.40000 E0.62824 F2400.00000
G1 X145.58024 Y161.05248 Z4.40000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z4.40000 E0.00707 F2400.00000
; Layers: 22
G0 X145.98801 Y160.92000 Z4.60000 F2400.00000
G1 X160.02800 Y174.60600 Z4.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z4.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z4.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z4.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z4.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z4.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z4.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z4.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z4.60000 E0.64704 F2400.00000
G1 X149.22301 Y142.06000 Z4.60000 E0.01554 F2400.00000
G1 X145.98801 Y160.92000 Z4.60000 E0.63147 F2400.00000
G1 X145.58024 Y161.05248 Z4.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z4.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z4.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z4.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z4.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z4.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z4.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z4.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z4.60000 E0.62825 F2400.00000
G1 X148.79852 Y142.28996 Z4.60000 E0.62823 F2400.00000
G1 X145.58024 Y161.05248 Z4.60000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z4.60000 E0.00707 F2400.00000
; Layers: 23
G0 X145.98801 Y160.92000 Z4.80000 F2400.00000
G1 X160.02800 Y174.60600 Z4.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z4.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z4.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z4.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z4.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z4.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z4.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z4.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z4.80000 E0.64704 F2400.00000
G1 X149.21600 Y142.09900 Z4.80000 E0.01685 F2400.00000
G1 X145.98801 Y160.92000 Z4.80000 E0.63016 F2400.00000
G1 X145.58024 Y161.05249 Z4.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z4.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z4.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z4.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z4.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z4.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z4.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z4.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z4.80000 E0.62825 F2400.00000
G1 X148.79818 Y142.29014 Z4.80000 E0.62822 F2400.00000
G1 X145.58024 Y161.05249 Z4.80000 E0.62820 F2400.00000
G1 X145.98801 Y160.92000 Z4.80000 E0.00707 F2400.00000
; Layers: 24
G0 X145.98801 Y160.92000 Z5.00000 F2400.00000
G1 X160.02800 Y174.60600 Z5.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z5.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z5.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z5.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z5.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z5.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z5.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z5.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z5.00000 E0.64704 F2400.00000
G1 X149.21001 Y142.13800 Z5.00000 E0.01815 F2400.00000
G1 X145.98801 Y160.92000 Z5.00000 E0.62886 F2400.00000
G1 X145.58024 Y161.05248 Z5.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z5.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z5.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z5.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z5.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z5.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z5.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z5.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z5.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z5.00000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z5.00000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z5.00000 E0.00707 F2400.00000
; Layers: 25
G0 X145.98801 Y160.92000 Z5.20000 F2400.00000
G1 X160.02800 Y174.60600 Z5.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z5.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z5.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z5.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z5.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z5.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z5.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z5.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z5.20000 E0.64704 F2400.00000
G1 X149.20300 Y142.17799 Z5.20000 E0.01949 F2400.00000
G1 X145.98801 Y160.92000 Z5.20000 E0.62752 F2400.00000
G1 X145.58024 Y161.05248 Z5.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z5.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z5.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z5.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z5.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z5.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z5.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z5.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z5.20000 E0.62825 F2400.00000
G1 X148.79878 Y142.28982 Z5.20000 E0.62824 F2400.00000
G1 X145.58024 Y161.05248 Z5.20000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z5.20000 E0.00707 F2400.00000
; Layers: 26
G0 X145.98801 Y160.92000 Z5.40000 F2400.00000
G1 X160.02800 Y174.60600 Z5.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z5.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z5.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z5.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z5.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z5.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z5.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z5.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z5.40000 E0.64704 F2400.00000
G1 X149.19600 Y142.21700 Z5.40000 E0.02080 F2400.00000
G1 X145.98801 Y160.92000 Z5.40000 E0.62621 F2400.00000
G1 X145.58024 Y161.05248 Z5.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z5.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z5.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z5.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z5.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z5.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z5.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z5.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z5.40000 E0.62825 F2400.00000
G1 X148.79843 Y142.29000 Z5.40000 E0.62823 F2400.00000
G1 X145.58024 Y161.05248 Z5.40000 E0.62820 F2400.00000
G1 X145.98801 Y160.92000 Z5.40000 E0.00707 F2400.00000
; Layers: 27
G0 X145.98801 Y160.92000 Z5.60000 F2400.00000
G1 X160.02800 Y174.60600 Z5.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z5.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z5.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z5.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z5.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z5.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z5.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z5.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z5.60000 E0.64704 F2400.00000
G1 X149.18900 Y142.25600 Z5.60000 E0.02210 F2400.00000
G1 X145.98801 Y160.92000 Z5.60000 E0.62490 F2400.00000
G1 X145.58024 Y161.05249 Z5.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z5.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z5.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z5.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z5.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z5.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z5.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z5.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z5.60000 E0.62825 F2400.00000
G1 X148.79809 Y142.29018 Z5.60000 E0.62821 F2400.00000
G1 X145.58024 Y161.05249 Z5.60000 E0.62820 F2400.00000
G1 X145.98801 Y160.92000 Z5.60000 E0.00707 F2400.00000
; Layers: 28
G0 X145.98801 Y160.92000 Z5.80000 F2400.00000
G1 X160.02800 Y174.60600 Z5.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z5.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z5.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z5.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z5.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z5.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z5.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z5.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z5.80000 E0.64704 F2400.00000
G1 X149.18300 Y142.29500 Z5.80000 E0.02340 F2400.00000
G1 X145.98801 Y160.92000 Z5.80000 E0.62360 F2400.00000
G1 X145.58024 Y161.05248 Z5.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z5.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z5.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z5.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z5.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z5.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z5.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z5.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z5.80000 E0.62825 F2400.00000
G1 X148.79885 Y142.28979 Z5.80000 E0.62824 F2400.00000
G1 X145.58024 Y161.05248 Z5.80000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z5.80000 E0.00707 F2400.00000
; Layers: 29
G0 X145.98801 Y160.92000 Z6.00000 F2400.00000
G1 X160.02800 Y174.60600 Z6.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z6.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z6.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z6.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z6.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z6.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z6.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z6.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z6.00000 E0.64704 F2400.00000
G1 X149.17599 Y142.33501 Z6.00000 E0.02474 F2400.00000
G1 X145.98801 Y160.92000 Z6.00000 E0.62226 F2400.00000
G1 X145.58024 Y161.05248 Z6.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z6.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z6.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z6.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z6.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z6.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z6.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z6.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z6.00000 E0.62825 F2400.00000
G1 X148.79870 Y142.28987 Z6.00000 E0.62824 F2400.00000
G1 X145.58024 Y161.05248 Z6.00000 E0.62821 F2400.00000
G1 X145.98801 Y160.92000 Z6.00000 E0.00707 F2400.00000
; Layers: 30
G0 X145.98801 Y160.92000 Z6.20000 F2400.00000
G1 X160.02800 Y174.60600 Z6.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z6.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z6.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z6.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z6.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z6.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z6.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z6.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z6.20000 E0.64704 F2400.00000
G1 X149.16901 Y142.37399 Z6.20000 E0.02605 F2400.00000
G1 X145.98801 Y160.92000 Z6.20000 E0.62096 F2400.00000
G1 X145.58024 Y161.05248 Z6.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z6.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z6.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z6.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z6.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z6.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z6.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z6.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z6.20000 E0.62825 F2400.00000
G1 X148.79838 Y142.29003 Z6.20000 E0.62823 F2400.00000
G1 X148.79499 Y142.30971 Z6.20000 E0.00066 F2400.00000
G1 X145.58024 Y161.05248 Z6.20000 E0.62754 F2400.00000
G1 X145.98801 Y160.92000 Z6.20000 E0.00707 F2400.00000
; Layers: 31
G0 X145.98801 Y160.92000 Z6.40000 F2400.00000
G1 X160.02800 Y174.60600 Z6.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z6.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z6.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z6.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z6.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z6.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z6.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z6.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z6.40000 E0.64704 F2400.00000
G1 X149.16200 Y142.41299 Z6.40000 E0.02736 F2400.00000
G1 X145.98801 Y160.92000 Z6.40000 E0.61965 F2400.00000
G1 X145.58024 Y161.05249 Z6.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z6.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z6.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z6.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z6.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z6.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z6.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z6.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z6.40000 E0.62825 F2400.00000
G1 X148.79809 Y142.29019 Z6.40000 E0.62821 F2400.00000
G1 X148.78800 Y142.34865 Z6.40000 E0.00196 F2400.00000
G1 X145.58024 Y161.05249 Z6.40000 E0.62624 F2400.00000
G1 X145.98801 Y160.92000 Z6.40000 E0.00707 F2400.00000
; Layers: 32
G0 X145.98801 Y160.92000 Z6.60000 F2400.00000
G1 X160.02800 Y174.60600 Z6.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z6.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z6.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z6.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z6.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z6.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z6.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z6.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z6.60000 E0.64704 F2400.00000
G1 X149.15601 Y142.45300 Z6.60000 E0.02869 F2400.00000
G1 X145.98801 Y160.92000 Z6.60000 E0.61831 F2400.00000
G1 X145.58024 Y161.05248 Z6.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z6.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z6.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z6.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z6.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z6.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z6.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z6.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z6.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z6.60000 E0.62825 F2400.00000
G1 X148.78197 Y142.38884 Z6.60000 E0.00332 F2400.00000
G1 X145.58024 Y161.05248 Z6.60000 E0.62490 F2400.00000
G1 X145.98801 Y160.92000 Z6.60000 E0.00707 F2400.00000
; Layers: 33
G0 X145.98801 Y160.92000 Z6.80000 F2400.00000
G1 X160.02800 Y174.60600 Z6.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z6.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z6.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z6.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z6.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z6.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z6.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z6.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z6.80000 E0.64704 F2400.00000
G1 X149.14900 Y142.49200 Z6.80000 E0.03000 F2400.00000
G1 X145.98801 Y160.92000 Z6.80000 E0.61701 F2400.00000
G1 X145.58024 Y161.05248 Z6.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z6.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z6.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z6.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z6.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z6.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z6.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z6.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z6.80000 E0.62825 F2400.00000
G1 X148.79868 Y142.28988 Z6.80000 E0.62824 F2400.00000
G1 X148.77498 Y142.42778 Z6.80000 E0.00462 F2400.00000
G1 X145.58024 Y161.05248 Z6.80000 E0.62359 F2400.00000
G1 X145.98801 Y160.92000 Z6.80000 E0.00707 F2400.00000
; Layers: 34
G0 X145.98801 Y160.92000 Z7.00000 F2400.00000
G1 X160.02800 Y174.60600 Z7.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z7.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z7.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z7.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z7.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z7.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z7.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z7.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z7.00000 E0.64704 F2400.00000
G1 X149.14200 Y142.53101 Z7.00000 E0.03131 F2400.00000
G1 X145.98801 Y160.92000 Z7.00000 E0.61570 F2400.00000
G1 X145.58024 Y161.05249 Z7.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z7.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z7.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z7.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z7.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z7.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z7.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z7.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z7.00000 E0.62825 F2400.00000
G1 X148.79841 Y142.29002 Z7.00000 E0.62823 F2400.00000
G1 X148.76798 Y142.46673 Z7.00000 E0.00592 F2400.00000
G1 X145.58024 Y161.05249 Z7.00000 E0.62229 F2400.00000
G1 X145.98801 Y160.92000 Z7.00000 E0.00707 F2400.00000
; Layers: 35
G0 X145.98801 Y160.92000 Z7.20000 F2400.00000
G1 X160.02800 Y174.60600 Z7.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z7.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z7.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z7.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z7.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z7.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z7.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z7.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z7.20000 E0.64704 F2400.00000
G1 X149.13600 Y142.57001 Z7.20000 E0.03261 F2400.00000
G1 X145.98801 Y160.92000 Z7.20000 E0.61440 F2400.00000
G1 X145.58024 Y161.05248 Z7.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z7.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z7.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z7.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z7.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z7.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z7.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z7.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z7.20000 E0.62825 F2400.00000
G1 X148.79902 Y142.28969 Z7.20000 E0.62825 F2400.00000
G1 X148.76196 Y142.50586 Z7.20000 E0.00724 F2400.00000
G1 X145.58024 Y161.05248 Z7.20000 E0.62098 F2400.00000
G1 X145.98801 Y160.92000 Z7.20000 E0.00707 F2400.00000
; Layers: 36
G0 X145.98801 Y160.92000 Z7.40000 F2400.00000
G1 X160.02800 Y174.60600 Z7.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z7.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z7.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z7.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z7.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z7.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z7.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z7.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z7.40000 E0.64704 F2400.00000
G1 X149.12900 Y142.61000 Z7.40000 E0.03395 F2400.00000
G1 X145.98801 Y160.92000 Z7.40000 E0.61306 F2400.00000
G1 X145.58024 Y161.05248 Z7.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z7.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z7.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z7.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z7.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z7.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z7.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z7.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z7.40000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z7.40000 E0.62824 F2400.00000
G1 X148.75496 Y142.54583 Z7.40000 E0.00857 F2400.00000
G1 X145.58024 Y161.05248 Z7.40000 E0.61964 F2400.00000
G1 X145.98801 Y160.92000 Z7.40000 E0.00707 F2400.00000
; Layers: 37
G0 X145.98801 Y160.92000 Z7.60000 F2400.00000
G1 X160.02800 Y174.60600 Z7.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z7.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z7.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z7.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z7.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z7.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z7.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z7.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z7.60000 E0.64704 F2400.00000
G1 X149.12199 Y142.64900 Z7.60000 E0.03526 F2400.00000
G1 X145.98801 Y160.92000 Z7.60000 E0.61175 F2400.00000
G1 X145.58024 Y161.05248 Z7.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z7.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z7.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z7.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z7.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z7.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z7.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z7.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z7.60000 E0.62825 F2400.00000
G1 X148.79866 Y142.28989 Z7.60000 E0.62824 F2400.00000
G1 X148.74797 Y142.58478 Z7.60000 E0.00987 F2400.00000
G1 X145.58024 Y161.05248 Z7.60000 E0.61833 F2400.00000
G1 X145.98801 Y160.92000 Z7.60000 E0.00707 F2400.00000
; Layers: 38
G0 X145.98801 Y160.92000 Z7.80000 F2400.00000
G1 X160.02800 Y174.60600 Z7.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z7.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z7.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z7.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z7.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z7.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z7.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z7.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z7.80000 E0.64704 F2400.00000
G1 X149.11501 Y142.68800 Z7.80000 E0.03657 F2400.00000
G1 X145.98801 Y160.92000 Z7.80000 E0.61044 F2400.00000
G1 X145.58024 Y161.05249 Z7.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z7.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z7.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z7.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z7.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z7.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z7.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z7.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z7.80000 E0.62825 F2400.00000
G1 X148.79844 Y142.29000 Z7.80000 E0.62823 F2400.00000
G1 X148.74099 Y142.62374 Z7.80000 E0.01118 F2400.00000
G1 X145.58024 Y161.05249 Z7.80000 E0.61703 F2400.00000
G1 X145.98801 Y160.92000 Z7.80000 E0.00707 F2400.00000
; Layers: 39
G0 X145.98801 Y160.92000 Z8.00000 F2400.00000
G1 X160.02800 Y174.60600 Z8.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z8.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z8.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z8.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z8.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z8.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z8.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z8.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z8.00000 E0.64704 F2400.00000
G1 X149.10899 Y142.72701 Z8.00000 E0.03787 F2400.00000
G1 X145.98801 Y160.92000 Z8.00000 E0.60914 F2400.00000
G1 X145.58024 Y161.05248 Z8.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z8.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z8.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z8.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z8.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z8.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z8.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z8.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z8.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z8.00000 E0.62825 F2400.00000
G1 X148.73496 Y142.66284 Z8.00000 E0.01249 F2400.00000
G1 X145.58024 Y161.05248 Z8.00000 E0.61572 F2400.00000
G1 X145.98801 Y160.92000 Z8.00000 E0.00707 F2400.00000
; Layers: 40
G0 X145.98801 Y160.92000 Z8.20000 F2400.00000
G1 X160.02800 Y174.60600 Z8.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z8.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z8.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z8.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z8.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z8.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z8.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z8.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z8.20000 E0.64704 F2400.00000
G1 X149.10201 Y142.76700 Z8.20000 E0.03921 F2400.00000
G1 X145.98801 Y160.92000 Z8.20000 E0.60780 F2400.00000
G1 X145.58024 Y161.05248 Z8.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z8.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z8.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z8.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z8.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z8.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z8.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z8.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z8.20000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z8.20000 E0.62824 F2400.00000
G1 X148.72797 Y142.70282 Z8.20000 E0.01383 F2400.00000
G1 X145.58024 Y161.05248 Z8.20000 E0.61438 F2400.00000
G1 X145.98801 Y160.92000 Z8.20000 E0.00707 F2400.00000
; Layers: 41
G0 X145.98801 Y160.92000 Z8.40000 F2400.00000
G1 X160.02800 Y174.60600 Z8.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z8.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z8.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z8.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z8.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z8.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z8.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z8.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z8.40000 E0.64704 F2400.00000
G1 X149.09500 Y142.80600 Z8.40000 E0.04052 F2400.00000
G1 X145.98801 Y160.92000 Z8.40000 E0.60649 F2400.00000
G1 X145.58024 Y161.05248 Z8.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z8.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z8.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z8.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z8.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z8.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z8.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z8.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z8.40000 E0.62825 F2400.00000
G1 X148.79865 Y142.28989 Z8.40000 E0.62824 F2400.00000
G1 X148.72098 Y142.74178 Z8.40000 E0.01513 F2400.00000
G1 X145.58024 Y161.05248 Z8.40000 E0.61308 F2400.00000
G1 X145.98801 Y160.92000 Z8.40000 E0.00707 F2400.00000
; Layers: 42
G0 X145.98801 Y160.92000 Z8.60000 F2400.00000
G1 X160.02800 Y174.60600 Z8.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z8.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z8.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z8.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z8.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z8.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z8.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z8.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z8.60000 E0.64704 F2400.00000
G1 X149.08800 Y142.84500 Z8.60000 E0.04182 F2400.00000
G1 X145.98801 Y160.92000 Z8.60000 E0.60518 F2400.00000
G1 X145.58024 Y161.05249 Z8.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z8.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z8.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z8.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z8.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z8.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z8.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z8.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z8.60000 E0.62825 F2400.00000
G1 X148.79845 Y142.28999 Z8.60000 E0.62823 F2400.00000
G1 X148.71398 Y142.78074 Z8.60000 E0.01643 F2400.00000
G1 X145.58024 Y161.05249 Z8.60000 E0.61177 F2400.00000
G1 X145.98801 Y160.92000 Z8.60000 E0.00707 F2400.00000
; Layers: 43
G0 X145.98801 Y160.92000 Z8.80000 F2400.00000
G1 X160.02800 Y174.60600 Z8.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z8.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z8.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z8.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z8.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z8.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z8.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z8.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z8.80000 E0.64704 F2400.00000
G1 X149.08200 Y142.88499 Z8.80000 E0.04316 F2400.00000
G1 X145.98801 Y160.92000 Z8.80000 E0.60385 F2400.00000
G1 X145.58023 Y161.05248 Z8.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z8.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z8.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z8.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z8.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z8.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z8.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z8.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z8.80000 E0.62825 F2400.00000
G1 X148.79903 Y142.28969 Z8.80000 E0.62825 F2400.00000
G1 X148.70796 Y142.82085 Z8.80000 E0.01778 F2400.00000
G1 X145.58023 Y161.05248 Z8.80000 E0.61043 F2400.00000
G1 X145.98801 Y160.92000 Z8.80000 E0.00707 F2400.00000
; Layers: 44
G0 X145.98801 Y160.92000 Z9.00000 F2400.00000
G1 X160.02800 Y174.60600 Z9.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z9.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z9.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z9.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z9.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z9.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z9.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z9.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z9.00000 E0.64704 F2400.00000
G1 X149.07500 Y142.92400 Z9.00000 E0.04447 F2400.00000
G1 X145.98801 Y160.92000 Z9.00000 E0.60254 F2400.00000
G1 X145.58024 Y161.05248 Z9.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z9.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z9.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z9.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z9.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z9.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z9.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z9.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z9.00000 E0.62825 F2400.00000
G1 X148.79883 Y142.28980 Z9.00000 E0.62824 F2400.00000
G1 X148.70096 Y142.85981 Z9.00000 E0.01909 F2400.00000
G1 X145.58024 Y161.05248 Z9.00000 E0.60913 F2400.00000
G1 X145.98801 Y160.92000 Z9.00000 E0.00707 F2400.00000
; Layers: 45
G0 X145.98801 Y160.92000 Z9.20000 F2400.00000
G1 X160.02800 Y174.60600 Z9.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z9.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z9.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z9.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z9.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z9.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z9.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z9.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z9.20000 E0.64704 F2400.00000
G1 X149.06799 Y142.96300 Z9.20000 E0.04577 F2400.00000
G1 X145.98801 Y160.92000 Z9.20000 E0.60123 F2400.00000
G1 X145.58024 Y161.05248 Z9.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z9.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z9.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z9.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z9.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z9.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z9.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z9.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z9.20000 E0.62825 F2400.00000
G1 X148.79864 Y142.28990 Z9.20000 E0.62823 F2400.00000
G1 X148.69397 Y142.89877 Z9.20000 E0.02039 F2400.00000
G1 X145.58024 Y161.05248 Z9.20000 E0.60782 F2400.00000
G1 X145.98801 Y160.92000 Z9.20000 E0.00707 F2400.00000
; Layers: 46
G0 X145.98801 Y160.92000 Z9.40000 F2400.00000
G1 X160.02800 Y174.60600 Z9.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z9.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z9.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z9.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z9.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z9.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z9.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z9.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z9.40000 E0.64704 F2400.00000
G1 X149.06100 Y143.00200 Z9.40000 E0.04708 F2400.00000
G1 X145.98801 Y160.92000 Z9.40000 E0.59993 F2400.00000
G1 X145.58024 Y161.05249 Z9.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z9.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z9.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z9.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z9.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z9.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z9.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z9.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z9.40000 E0.62825 F2400.00000
G1 X148.79847 Y142.28998 Z9.40000 E0.62823 F2400.00000
G1 X148.68698 Y142.93774 Z9.40000 E0.02169 F2400.00000
G1 X145.58024 Y161.05249 Z9.40000 E0.60651 F2400.00000
G1 X145.98801 Y160.92000 Z9.40000 E0.00707 F2400.00000
; Layers: 47
G0 X145.98801 Y160.92000 Z9.60000 F2400.00000
G1 X160.02800 Y174.60600 Z9.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z9.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z9.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z9.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z9.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z9.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z9.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z9.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z9.60000 E0.64704 F2400.00000
G1 X149.05499 Y143.04201 Z9.60000 E0.04842 F2400.00000
G1 X145.98801 Y160.92000 Z9.60000 E0.59859 F2400.00000
G1 X145.58024 Y161.05248 Z9.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z9.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z9.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z9.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z9.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z9.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z9.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z9.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z9.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z9.60000 E0.62825 F2400.00000
G1 X148.68096 Y142.97785 Z9.60000 E0.02304 F2400.00000
G1 X145.58024 Y161.05248 Z9.60000 E0.60518 F2400.00000
G1 X145.98801 Y160.92000 Z9.60000 E0.00707 F2400.00000
; Layers: 48
G0 X145.98801 Y160.92000 Z9.80000 F2400.00000
G1 X160.02800 Y174.60600 Z9.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z9.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z9.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z9.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z9.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z9.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z9.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z9.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z9.80000 E0.64704 F2400.00000
G1 X149.04800 Y143.08099 Z9.80000 E0.04972 F2400.00000
G1 X145.98801 Y160.92000 Z9.80000 E0.59729 F2400.00000
G1 X145.58024 Y161.05248 Z9.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z9.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z9.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z9.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z9.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z9.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z9.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z9.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z9.80000 E0.62825 F2400.00000
G1 X148.79880 Y142.28981 Z9.80000 E0.62824 F2400.00000
G1 X148.67397 Y143.01680 Z9.80000 E0.02434 F2400.00000
G1 X145.58024 Y161.05248 Z9.80000 E0.60387 F2400.00000
G1 X145.98801 Y160.92000 Z9.80000 E0.00707 F2400.00000
; Layers: 49
G0 X145.98801 Y160.92000 Z10.00000 F2400.00000
G1 X160.02800 Y174.60600 Z10.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z10.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z10.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z10.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z10.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z10.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z10.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z10.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z10.00000 E0.64704 F2400.00000
G1 X149.04100 Y143.12000 Z10.00000 E0.05103 F2400.00000
G1 X145.98801 Y160.92000 Z10.00000 E0.59598 F2400.00000
G1 X145.58024 Y161.05249 Z10.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z10.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z10.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z10.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z10.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z10.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z10.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z10.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z10.00000 E0.62825 F2400.00000
G1 X148.79864 Y142.28990 Z10.00000 E0.62823 F2400.00000
G1 X148.66697 Y143.05577 Z10.00000 E0.02564 F2400.00000
G1 X145.58024 Y161.05249 Z10.00000 E0.60256 F2400.00000
G1 X145.98801 Y160.92000 Z10.00000 E0.00707 F2400.00000
; Layers: 50
G0 X145.98801 Y160.92000 Z10.20000 F2400.00000
G1 X160.02800 Y174.60600 Z10.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z10.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z10.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z10.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z10.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z10.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z10.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z10.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z10.20000 E0.64704 F2400.00000
G1 X149.03500 Y143.15900 Z10.20000 E0.05233 F2400.00000
G1 X145.98801 Y160.92000 Z10.20000 E0.59468 F2400.00000
G1 X145.58023 Y161.05248 Z10.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z10.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z10.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z10.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z10.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z10.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z10.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z10.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z10.20000 E0.62825 F2400.00000
G1 X148.79901 Y142.28970 Z10.20000 E0.62825 F2400.00000
G1 X148.66096 Y143.09485 Z10.20000 E0.02696 F2400.00000
G1 X145.58023 Y161.05248 Z10.20000 E0.60126 F2400.00000
G1 X145.98801 Y160.92000 Z10.20000 E0.00707 F2400.00000
; Layers: 51
G0 X145.98801 Y160.92000 Z10.40000 F2400.00000
G1 X160.02800 Y174.60600 Z10.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z10.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z10.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z10.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z10.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z10.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z10.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z10.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z10.40000 E0.64704 F2400.00000
G1 X149.02800 Y143.19901 Z10.40000 E0.05367 F2400.00000
G1 X145.98801 Y160.92000 Z10.40000 E0.59334 F2400.00000
G1 X145.58024 Y161.05248 Z10.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z10.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z10.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z10.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z10.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z10.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z10.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z10.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z10.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z10.40000 E0.62825 F2400.00000
G1 X148.65396 Y143.13484 Z10.40000 E0.02830 F2400.00000
G1 X145.58024 Y161.05248 Z10.40000 E0.59992 F2400.00000
G1 X145.98801 Y160.92000 Z10.40000 E0.00707 F2400.00000
; Layers: 52
G0 X145.98801 Y160.92000 Z10.60000 F2400.00000
G1 X160.02800 Y174.60600 Z10.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z10.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z10.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z10.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z10.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z10.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z10.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z10.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z10.60000 E0.64704 F2400.00000
G1 X149.02100 Y143.23801 Z10.60000 E0.05498 F2400.00000
G1 X145.98801 Y160.92000 Z10.60000 E0.59203 F2400.00000
G1 X145.58024 Y161.05248 Z10.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z10.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z10.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z10.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z10.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z10.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z10.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z10.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z10.60000 E0.62825 F2400.00000
G1 X148.79878 Y142.28982 Z10.60000 E0.62824 F2400.00000
G1 X148.64697 Y143.17381 Z10.60000 E0.02960 F2400.00000
G1 X145.58024 Y161.05248 Z10.60000 E0.59861 F2400.00000
G1 X145.98801 Y160.92000 Z10.60000 E0.00707 F2400.00000
; Layers: 53
G0 X145.98801 Y160.92000 Z10.80000 F2400.00000
G1 X160.02800 Y174.60600 Z10.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z10.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z10.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z10.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z10.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z10.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z10.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z10.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z10.80000 E0.64704 F2400.00000
G1 X149.01401 Y143.27699 Z10.80000 E0.05629 F2400.00000
G1 X145.98801 Y160.92000 Z10.80000 E0.59072 F2400.00000
G1 X145.58024 Y161.05249 Z10.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z10.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z10.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z10.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z10.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z10.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z10.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z10.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z10.80000 E0.62825 F2400.00000
G1 X148.79864 Y142.28990 Z10.80000 E0.62823 F2400.00000
G1 X148.63998 Y143.21277 Z10.80000 E0.03090 F2400.00000
G1 X145.58024 Y161.05249 Z10.80000 E0.59731 F2400.00000
G1 X145.98801 Y160.92000 Z10.80000 E0.00707 F2400.00000
; Layers: 54
G0 X145.98801 Y160.92000 Z11.00000 F2400.00000
G1 X160.02800 Y174.60600 Z11.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z11.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z11.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z11.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z11.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z11.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z11.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z11.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z11.00000 E0.64704 F2400.00000
G1 X149.00800 Y143.31599 Z11.00000 E0.05759 F2400.00000
G1 X145.98801 Y160.92000 Z11.00000 E0.58942 F2400.00000
G1 X145.58024 Y161.05248 Z11.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z11.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z11.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z11.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z11.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z11.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z11.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z11.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z11.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z11.00000 E0.62825 F2400.00000
G1 X148.63396 Y143.25184 Z11.00000 E0.03221 F2400.00000
G1 X145.58024 Y161.05248 Z11.00000 E0.59600 F2400.00000
G1 X145.98801 Y160.92000 Z11.00000 E0.00707 F2400.00000
; Layers: 55
G0 X145.98801 Y160.92000 Z11.20000 F2400.00000
G1 X160.02800 Y174.60600 Z11.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z11.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z11.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z11.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z11.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z11.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z11.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z11.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z11.20000 E0.64704 F2400.00000
G1 X149.00101 Y143.35600 Z11.20000 E0.05893 F2400.00000
G1 X145.98801 Y160.92000 Z11.20000 E0.58808 F2400.00000
G1 X145.58024 Y161.05248 Z11.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z11.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z11.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z11.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z11.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z11.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z11.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z11.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z11.20000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z11.20000 E0.62825 F2400.00000
G1 X148.62697 Y143.29183 Z11.20000 E0.03355 F2400.00000
G1 X145.58024 Y161.05248 Z11.20000 E0.59466 F2400.00000
G1 X145.98801 Y160.92000 Z11.20000 E0.00707 F2400.00000
; Layers: 56
G0 X145.98801 Y160.92000 Z11.40000 F2400.00000
G1 X160.02800 Y174.60600 Z11.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z11.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z11.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z11.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z11.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z11.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z11.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z11.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z11.40000 E0.64704 F2400.00000
G1 X148.99400 Y143.39500 Z11.40000 E0.06024 F2400.00000
G1 X145.98801 Y160.92000 Z11.40000 E0.58677 F2400.00000
G1 X145.58024 Y161.05248 Z11.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z11.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z11.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z11.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z11.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z11.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z11.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z11.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z11.40000 E0.62825 F2400.00000
G1 X148.79877 Y142.28983 Z11.40000 E0.62824 F2400.00000
G1 X148.61997 Y143.33081 Z11.40000 E0.03486 F2400.00000
G1 X145.58024 Y161.05248 Z11.40000 E0.59336 F2400.00000
G1 X145.98801 Y160.92000 Z11.40000 E0.00707 F2400.00000
; Layers: 57
G0 X145.98801 Y160.92000 Z11.60000 F2400.00000
G1 X160.02800 Y174.60600 Z11.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z11.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z11.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z11.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z11.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z11.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z11.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z11.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z11.60000 E0.64704 F2400.00000
G1 X148.98700 Y143.43401 Z11.60000 E0.06154 F2400.00000
G1 X145.98801 Y160.92000 Z11.60000 E0.58546 F2400.00000
G1 X145.58024 Y161.05249 Z11.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z11.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z11.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z11.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z11.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z11.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z11.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z11.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z11.60000 E0.62825 F2400.00000
G1 X148.79863 Y142.28990 Z11.60000 E0.62823 F2400.00000
G1 X148.61297 Y143.36978 Z11.60000 E0.03616 F2400.00000
G1 X145.58024 Y161.05249 Z11.60000 E0.59205 F2400.00000
G1 X145.98801 Y160.92000 Z11.60000 E0.00707 F2400.00000
; Layers: 58
G0 X145.98801 Y160.92000 Z11.80000 F2400.00000
G1 X160.02800 Y174.60600 Z11.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z11.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z11.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z11.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z11.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z11.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z11.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z11.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z11.80000 E0.64704 F2400.00000
G1 X148.98100 Y143.47400 Z11.80000 E0.06288 F2400.00000
G1 X145.98801 Y160.92000 Z11.80000 E0.58413 F2400.00000
G1 X145.58023 Y161.05248 Z11.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z11.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z11.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z11.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z11.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z11.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z11.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z11.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z11.80000 E0.62825 F2400.00000
G1 X148.79902 Y142.28970 Z11.80000 E0.62825 F2400.00000
G1 X148.60696 Y143.40985 Z11.80000 E0.03750 F2400.00000
G1 X145.58023 Y161.05248 Z11.80000 E0.59071 F2400.00000
G1 X145.98801 Y160.92000 Z11.80000 E0.00707 F2400.00000
; Layers: 59
G0 X145.98801 Y160.92000 Z12.00000 F2400.00000
G1 X160.02800 Y174.60600 Z12.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z12.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z12.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z12.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z12.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z12.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z12.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z12.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z12.00000 E0.64704 F2400.00000
G1 X148.97400 Y143.51300 Z12.00000 E0.06419 F2400.00000
G1 X145.98801 Y160.92000 Z12.00000 E0.58282 F2400.00000
G1 X145.58024 Y161.05248 Z12.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z12.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z12.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z12.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z12.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z12.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z12.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z12.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z12.00000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z12.00000 E0.62824 F2400.00000
G1 X148.59996 Y143.44882 Z12.00000 E0.03881 F2400.00000
G1 X145.58024 Y161.05248 Z12.00000 E0.58941 F2400.00000
G1 X145.98801 Y160.92000 Z12.00000 E0.00707 F2400.00000
; Layers: 60
G0 X145.98801 Y160.92000 Z12.20000 F2400.00000
G1 X160.02800 Y174.60600 Z12.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z12.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z12.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z12.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z12.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z12.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z12.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z12.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z12.20000 E0.64704 F2400.00000
G1 X148.96700 Y143.55200 Z12.20000 E0.06549 F2400.00000
G1 X145.98801 Y160.92000 Z12.20000 E0.58151 F2400.00000
G1 X145.58024 Y161.05248 Z12.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z12.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z12.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z12.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z12.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z12.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z12.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z12.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z12.20000 E0.62825 F2400.00000
G1 X148.79875 Y142.28984 Z12.20000 E0.62824 F2400.00000
G1 X148.59297 Y143.48780 Z12.20000 E0.04011 F2400.00000
G1 X145.58024 Y161.05248 Z12.20000 E0.58810 F2400.00000
G1 X145.98801 Y160.92000 Z12.20000 E0.00707 F2400.00000
; Layers: 61
G0 X145.98801 Y160.92000 Z12.40000 F2400.00000
G1 X160.02800 Y174.60600 Z12.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z12.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z12.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z12.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z12.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z12.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z12.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z12.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z12.40000 E0.64704 F2400.00000
G1 X148.96001 Y143.59100 Z12.40000 E0.06680 F2400.00000
G1 X145.98801 Y160.92000 Z12.40000 E0.58021 F2400.00000
G1 X145.58024 Y161.05249 Z12.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z12.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z12.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z12.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z12.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z12.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z12.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z12.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z12.40000 E0.62825 F2400.00000
G1 X148.79863 Y142.28990 Z12.40000 E0.62823 F2400.00000
G1 X148.58598 Y143.52678 Z12.40000 E0.04142 F2400.00000
G1 X145.58024 Y161.05249 Z12.40000 E0.58679 F2400.00000
G1 X145.98801 Y160.92000 Z12.40000 E0.00707 F2400.00000
; Layers: 62
G0 X145.98801 Y160.92000 Z12.60000 F2400.00000
G1 X160.02800 Y174.60600 Z12.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z12.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z12.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z12.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z12.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z12.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z12.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z12.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z12.60000 E0.64704 F2400.00000
G1 X148.95399 Y143.63100 Z12.60000 E0.06814 F2400.00000
G1 X145.98801 Y160.92000 Z12.60000 E0.57887 F2400.00000
G1 X145.58024 Y161.05248 Z12.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z12.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z12.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z12.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z12.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z12.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z12.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z12.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z12.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z12.60000 E0.62825 F2400.00000
G1 X148.57996 Y143.56684 Z12.60000 E0.04276 F2400.00000
G1 X145.58024 Y161.05248 Z12.60000 E0.58546 F2400.00000
G1 X145.98801 Y160.92000 Z12.60000 E0.00707 F2400.00000
; Layers: 63
G0 X145.98801 Y160.92000 Z12.80000 F2400.00000
G1 X160.02800 Y174.60600 Z12.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z12.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z12.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z12.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z12.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z12.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z12.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z12.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z12.80000 E0.64704 F2400.00000
G1 X148.94701 Y143.67000 Z12.80000 E0.06944 F2400.00000
G1 X145.98801 Y160.92000 Z12.80000 E0.57756 F2400.00000
G1 X145.58024 Y161.05248 Z12.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z12.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z12.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z12.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z12.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z12.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z12.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z12.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z12.80000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z12.80000 E0.62824 F2400.00000
G1 X148.57297 Y143.60582 Z12.80000 E0.04406 F2400.00000
G1 X145.58024 Y161.05248 Z12.80000 E0.58415 F2400.00000
G1 X145.98801 Y160.92000 Z12.80000 E0.00707 F2400.00000
; Layers: 64
G0 X145.98801 Y160.92000 Z13.00000 F2400.00000
G1 X160.02800 Y174.60600 Z13.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z13.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z13.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z13.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z13.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z13.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z13.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z13.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z13.00000 E0.64704 F2400.00000
G1 X148.94000 Y143.70900 Z13.00000 E0.07075 F2400.00000
G1 X145.98801 Y160.92000 Z13.00000 E0.57626 F2400.00000
G1 X145.58024 Y161.05248 Z13.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z13.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z13.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z13.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z13.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z13.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z13.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z13.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z13.00000 E0.62825 F2400.00000
G1 X148.79874 Y142.28984 Z13.00000 E0.62824 F2400.00000
G1 X148.56597 Y143.64480 Z13.00000 E0.04537 F2400.00000
G1 X145.58024 Y161.05248 Z13.00000 E0.58284 F2400.00000
G1 X145.98801 Y160.92000 Z13.00000 E0.00707 F2400.00000
; Layers: 65
G0 X145.98801 Y160.92000 Z13.20000 F2400.00000
G1 X160.02800 Y174.60600 Z13.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z13.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z13.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z13.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z13.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z13.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z13.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z13.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z13.20000 E0.64704 F2400.00000
G1 X148.93300 Y143.74800 Z13.20000 E0.07206 F2400.00000
G1 X145.98801 Y160.92000 Z13.20000 E0.57495 F2400.00000
G1 X145.58024 Y161.05249 Z13.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z13.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z13.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z13.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z13.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z13.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z13.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z13.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z13.20000 E0.62825 F2400.00000
G1 X148.79862 Y142.28991 Z13.20000 E0.62823 F2400.00000
G1 X148.55897 Y143.68378 Z13.20000 E0.04667 F2400.00000
G1 X145.58024 Y161.05249 Z13.20000 E0.58154 F2400.00000
G1 X145.98801 Y160.92000 Z13.20000 E0.00707 F2400.00000
; Layers: 66
G0 X145.98801 Y160.92000 Z13.40000 F2400.00000
G1 X160.02800 Y174.60600 Z13.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z13.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z13.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z13.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z13.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z13.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z13.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z13.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z13.40000 E0.64704 F2400.00000
G1 X148.92700 Y143.78799 Z13.40000 E0.07339 F2400.00000
G1 X145.98801 Y160.92000 Z13.40000 E0.57361 F2400.00000
G1 X145.58024 Y161.05248 Z13.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z13.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z13.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z13.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z13.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z13.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z13.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z13.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z13.40000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z13.40000 E0.62825 F2400.00000
G1 X148.55297 Y143.72383 Z13.40000 E0.04802 F2400.00000
G1 X145.58024 Y161.05248 Z13.40000 E0.58020 F2400.00000
G1 X145.98801 Y160.92000 Z13.40000 E0.00707 F2400.00000
; Layers: 67
G0 X145.98801 Y160.92000 Z13.60000 F2400.00000
G1 X160.02800 Y174.60600 Z13.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z13.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z13.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z13.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z13.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z13.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z13.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z13.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z13.60000 E0.64704 F2400.00000
G1 X148.92000 Y143.82700 Z13.60000 E0.07470 F2400.00000
G1 X145.98801 Y160.92000 Z13.60000 E0.57231 F2400.00000
G1 X145.58024 Y161.05248 Z13.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z13.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z13.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z13.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z13.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z13.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z13.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z13.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z13.60000 E0.62825 F2400.00000
G1 X148.79884 Y142.28979 Z13.60000 E0.62824 F2400.00000
G1 X148.54597 Y143.76281 Z13.60000 E0.04932 F2400.00000
G1 X145.58024 Y161.05248 Z13.60000 E0.57889 F2400.00000
G1 X145.98801 Y160.92000 Z13.60000 E0.00707 F2400.00000
; Layers: 68
G0 X145.98801 Y160.92000 Z13.80000 F2400.00000
G1 X160.02800 Y174.60600 Z13.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z13.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z13.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z13.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z13.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z13.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z13.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z13.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z13.80000 E0.64704 F2400.00000
G1 X148.91299 Y143.86600 Z13.80000 E0.07601 F2400.00000
G1 X145.98801 Y160.92000 Z13.80000 E0.57100 F2400.00000
G1 X145.58024 Y161.05249 Z13.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z13.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z13.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z13.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z13.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z13.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z13.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z13.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z13.80000 E0.62825 F2400.00000
G1 X148.79873 Y142.28985 Z13.80000 E0.62824 F2400.00000
G1 X148.53897 Y143.80179 Z13.80000 E0.05063 F2400.00000
G1 X145.58024 Y161.05249 Z13.80000 E0.57759 F2400.00000
G1 X145.98801 Y160.92000 Z13.80000 E0.00707 F2400.00000
; Layers: 69
G0 X145.98801 Y160.92000 Z14.00000 F2400.00000
G1 X160.02800 Y174.60600 Z14.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z14.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z14.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z14.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z14.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z14.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z14.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z14.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z14.00000 E0.64704 F2400.00000
G1 X148.90700 Y143.90601 Z14.00000 E0.07734 F2400.00000
G1 X145.98801 Y160.92000 Z14.00000 E0.56966 F2400.00000
G1 X145.58023 Y161.05248 Z14.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z14.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z14.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z14.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z14.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z14.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z14.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z14.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z14.00000 E0.62825 F2400.00000
G1 X148.79904 Y142.28968 Z14.00000 E0.62825 F2400.00000
G1 X148.53296 Y143.84186 Z14.00000 E0.05197 F2400.00000
G1 X145.58023 Y161.05248 Z14.00000 E0.57625 F2400.00000
G1 X145.98801 Y160.92000 Z14.00000 E0.00707 F2400.00000
; Layers: 70
G0 X145.98801 Y160.92000 Z14.20000 F2400.00000
G1 X160.02800 Y174.60600 Z14.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z14.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z14.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z14.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z14.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z14.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z14.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z14.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z14.20000 E0.64704 F2400.00000
G1 X148.89999 Y143.94501 Z14.20000 E0.07865 F2400.00000
G1 X145.98801 Y160.92000 Z14.20000 E0.56836 F2400.00000
G1 X145.58024 Y161.05248 Z14.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z14.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z14.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z14.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z14.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z14.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z14.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z14.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z14.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z14.20000 E0.62825 F2400.00000
G1 X148.52596 Y143.88084 Z14.20000 E0.05327 F2400.00000
G1 X145.58024 Y161.05248 Z14.20000 E0.57494 F2400.00000
G1 X145.98801 Y160.92000 Z14.20000 E0.00707 F2400.00000
; Layers: 71
G0 X145.98801 Y160.92000 Z14.40000 F2400.00000
G1 X160.02800 Y174.60600 Z14.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z14.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z14.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z14.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z14.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z14.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z14.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z14.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z14.40000 E0.64704 F2400.00000
G1 X148.89301 Y143.98399 Z14.40000 E0.07996 F2400.00000
G1 X145.98801 Y160.92000 Z14.40000 E0.56705 F2400.00000
G1 X145.58024 Y161.05248 Z14.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z14.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z14.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z14.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z14.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z14.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z14.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z14.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z14.40000 E0.62825 F2400.00000
G1 X148.79882 Y142.28980 Z14.40000 E0.62824 F2400.00000
G1 X148.51897 Y143.91981 Z14.40000 E0.05458 F2400.00000
G1 X145.58024 Y161.05248 Z14.40000 E0.57364 F2400.00000
G1 X145.98801 Y160.92000 Z14.40000 E0.00707 F2400.00000
; Layers: 72
G0 X145.98801 Y160.92000 Z14.60000 F2400.00000
G1 X160.02800 Y174.60600 Z14.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z14.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z14.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z14.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z14.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z14.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z14.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z14.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z14.60000 E0.64704 F2400.00000
G1 X148.88600 Y144.02299 Z14.60000 E0.08126 F2400.00000
G1 X145.98801 Y160.92000 Z14.60000 E0.56574 F2400.00000
G1 X145.58024 Y161.05249 Z14.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z14.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z14.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z14.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z14.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z14.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z14.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z14.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z14.60000 E0.62825 F2400.00000
G1 X148.79872 Y142.28985 Z14.60000 E0.62824 F2400.00000
G1 X148.51197 Y143.95879 Z14.60000 E0.05588 F2400.00000
G1 X145.58024 Y161.05249 Z14.60000 E0.57233 F2400.00000
G1 X145.98801 Y160.92000 Z14.60000 E0.00707 F2400.00000
; Layers: 73
G0 X145.98801 Y160.92000 Z14.80000 F2400.00000
G1 X160.02800 Y174.60600 Z14.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z14.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z14.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z14.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z14.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z14.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z14.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z14.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z14.80000 E0.64704 F2400.00000
G1 X148.88000 Y144.06300 Z14.80000 E0.08260 F2400.00000
G1 X145.98801 Y160.92000 Z14.80000 E0.56441 F2400.00000
G1 X145.58023 Y161.05248 Z14.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z14.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z14.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z14.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z14.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z14.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z14.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z14.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z14.80000 E0.62825 F2400.00000
G1 X148.79901 Y142.28970 Z14.80000 E0.62825 F2400.00000
G1 X148.50597 Y143.99885 Z14.80000 E0.05723 F2400.00000
G1 X145.58023 Y161.05248 Z14.80000 E0.57099 F2400.00000
G1 X145.98801 Y160.92000 Z14.80000 E0.00707 F2400.00000
; Layers: 74
G0 X145.98801 Y160.92000 Z15.00000 F2400.00000
G1 X160.02800 Y174.60600 Z15.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z15.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z15.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z15.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z15.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z15.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z15.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z15.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z15.00000 E0.64704 F2400.00000
G1 X148.87300 Y144.10201 Z15.00000 E0.08391 F2400.00000
G1 X145.98801 Y160.92000 Z15.00000 E0.56310 F2400.00000
G1 X145.58024 Y161.05248 Z15.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z15.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z15.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z15.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z15.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z15.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z15.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z15.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z15.00000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z15.00000 E0.62824 F2400.00000
G1 X148.49897 Y144.03783 Z15.00000 E0.05853 F2400.00000
G1 X145.58024 Y161.05248 Z15.00000 E0.56968 F2400.00000
G1 X145.98801 Y160.92000 Z15.00000 E0.00707 F2400.00000
; Layers: 75
G0 X145.98801 Y160.92000 Z15.20000 F2400.00000
G1 X160.02800 Y174.60600 Z15.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z15.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z15.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z15.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z15.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z15.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z15.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z15.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z15.20000 E0.64704 F2400.00000
G1 X148.86600 Y144.14101 Z15.20000 E0.08521 F2400.00000
G1 X145.98801 Y160.92000 Z15.20000 E0.56179 F2400.00000
G1 X145.58024 Y161.05248 Z15.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z15.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z15.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z15.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z15.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z15.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z15.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z15.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z15.20000 E0.62825 F2400.00000
G1 X148.79881 Y142.28981 Z15.20000 E0.62824 F2400.00000
G1 X148.49197 Y144.07682 Z15.20000 E0.05983 F2400.00000
G1 X145.58024 Y161.05248 Z15.20000 E0.56838 F2400.00000
G1 X145.98801 Y160.92000 Z15.20000 E0.00707 F2400.00000
; Layers: 76
G0 X145.98801 Y160.92000 Z15.40000 F2400.00000
G1 X160.02800 Y174.60600 Z15.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z15.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z15.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z15.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z15.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z15.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z15.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z15.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z15.40000 E0.64704 F2400.00000
G1 X148.85899 Y144.17999 Z15.40000 E0.08652 F2400.00000
G1 X145.98801 Y160.92000 Z15.40000 E0.56049 F2400.00000
G1 X145.58024 Y161.05249 Z15.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z15.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z15.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z15.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z15.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z15.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z15.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z15.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z15.40000 E0.62825 F2400.00000
G1 X148.79871 Y142.28986 Z15.40000 E0.62824 F2400.00000
G1 X148.48496 Y144.11578 Z15.40000 E0.06114 F2400.00000
G1 X145.58024 Y161.05249 Z15.40000 E0.56707 F2400.00000
G1 X145.98801 Y160.92000 Z15.40000 E0.00707 F2400.00000
; Layers: 77
G0 X145.98801 Y160.92000 Z15.60000 F2400.00000
G1 X160.02800 Y174.60600 Z15.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z15.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z15.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z15.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z15.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z15.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z15.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z15.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z15.60000 E0.64704 F2400.00000
G1 X148.85300 Y144.22000 Z15.60000 E0.08786 F2400.00000
G1 X145.98801 Y160.92000 Z15.60000 E0.55915 F2400.00000
G1 X145.58023 Y161.05248 Z15.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z15.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z15.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z15.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z15.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z15.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z15.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z15.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z15.60000 E0.62825 F2400.00000
G1 X148.79899 Y142.28971 Z15.60000 E0.62825 F2400.00000
G1 X148.47896 Y144.15584 Z15.60000 E0.06248 F2400.00000
G1 X145.58023 Y161.05248 Z15.60000 E0.56573 F2400.00000
G1 X145.98801 Y160.92000 Z15.60000 E0.00707 F2400.00000
; Layers: 78
G0 X145.98801 Y160.92000 Z15.80000 F2400.00000
G1 X160.02800 Y174.60600 Z15.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z15.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z15.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z15.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z15.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z15.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z15.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z15.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z15.80000 E0.64704 F2400.00000
G1 X148.84599 Y144.25900 Z15.80000 E0.08916 F2400.00000
G1 X145.98801 Y160.92000 Z15.80000 E0.55784 F2400.00000
G1 X145.58024 Y161.05248 Z15.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z15.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z15.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z15.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z15.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z15.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z15.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z15.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z15.80000 E0.62825 F2400.00000
G1 X148.79889 Y142.28977 Z15.80000 E0.62824 F2400.00000
G1 X148.47196 Y144.19483 Z15.80000 E0.06379 F2400.00000
G1 X145.58024 Y161.05248 Z15.80000 E0.56443 F2400.00000
G1 X145.98801 Y160.92000 Z15.80000 E0.00707 F2400.00000
; Layers: 79
G0 X145.98801 Y160.92000 Z16.00000 F2400.00000
G1 X160.02800 Y174.60600 Z16.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z16.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z16.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z16.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z16.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z16.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z16.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z16.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z16.00000 E0.64704 F2400.00000
G1 X148.83900 Y144.29800 Z16.00000 E0.09047 F2400.00000
G1 X145.98801 Y160.92000 Z16.00000 E0.55654 F2400.00000
G1 X145.58024 Y161.05248 Z16.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z16.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z16.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z16.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z16.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z16.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z16.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z16.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z16.00000 E0.62825 F2400.00000
G1 X148.79880 Y142.28981 Z16.00000 E0.62824 F2400.00000
G1 X148.46497 Y144.23381 Z16.00000 E0.06509 F2400.00000
G1 X145.58024 Y161.05248 Z16.00000 E0.56312 F2400.00000
G1 X145.98801 Y160.92000 Z16.00000 E0.00707 F2400.00000
; Layers: 80
G0 X145.98801 Y160.92000 Z16.20000 F2400.00000
G1 X160.02800 Y174.60600 Z16.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z16.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z16.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z16.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z16.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z16.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z16.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z16.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z16.20000 E0.64704 F2400.00000
G1 X148.83200 Y144.33800 Z16.20000 E0.09181 F2400.00000
G1 X145.98801 Y160.92000 Z16.20000 E0.55520 F2400.00000
G1 X145.58024 Y161.05249 Z16.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z16.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z16.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z16.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z16.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z16.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z16.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z16.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z16.20000 E0.62825 F2400.00000
G1 X148.79875 Y142.28983 Z16.20000 E0.62824 F2400.00000
G1 X148.45797 Y144.27380 Z16.20000 E0.06643 F2400.00000
G1 X145.58024 Y161.05249 Z16.20000 E0.56178 F2400.00000
G1 X145.98801 Y160.92000 Z16.20000 E0.00707 F2400.00000
; Layers: 81
G0 X145.98801 Y160.92000 Z16.40000 F2400.00000
G1 X160.02800 Y174.60600 Z16.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z16.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z16.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z16.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z16.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z16.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z16.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z16.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z16.40000 E0.64704 F2400.00000
G1 X148.82600 Y144.37700 Z16.40000 E0.09311 F2400.00000
G1 X145.98801 Y160.92000 Z16.40000 E0.55389 F2400.00000
G1 X145.58024 Y161.05248 Z16.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z16.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z16.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z16.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z16.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z16.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z16.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z16.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z16.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z16.40000 E0.62825 F2400.00000
G1 X148.45197 Y144.31284 Z16.40000 E0.06774 F2400.00000
G1 X145.58024 Y161.05248 Z16.40000 E0.56048 F2400.00000
G1 X145.98801 Y160.92000 Z16.40000 E0.00707 F2400.00000
; Layers: 82
G0 X145.98801 Y160.92000 Z16.60000 F2400.00000
G1 X160.02800 Y174.60600 Z16.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z16.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z16.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z16.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z16.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z16.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z16.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z16.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z16.60000 E0.64704 F2400.00000
G1 X148.81900 Y144.41600 Z16.60000 E0.09442 F2400.00000
G1 X145.98801 Y160.92000 Z16.60000 E0.55259 F2400.00000
G1 X145.58024 Y161.05248 Z16.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z16.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z16.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z16.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z16.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z16.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z16.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z16.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z16.60000 E0.62825 F2400.00000
G1 X148.79887 Y142.28977 Z16.60000 E0.62824 F2400.00000
G1 X148.44497 Y144.35182 Z16.60000 E0.06904 F2400.00000
G1 X145.58024 Y161.05248 Z16.60000 E0.55917 F2400.00000
G1 X145.98801 Y160.92000 Z16.60000 E0.00707 F2400.00000
; Layers: 83
G0 X145.98801 Y160.92000 Z16.80000 F2400.00000
G1 X160.02800 Y174.60600 Z16.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z16.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z16.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z16.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z16.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z16.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z16.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z16.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z16.80000 E0.64704 F2400.00000
G1 X148.81200 Y144.45500 Z16.80000 E0.09573 F2400.00000
G1 X145.98801 Y160.92000 Z16.80000 E0.55128 F2400.00000
G1 X145.58024 Y161.05249 Z16.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z16.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z16.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z16.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z16.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z16.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z16.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z16.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z16.80000 E0.62825 F2400.00000
G1 X148.79878 Y142.28982 Z16.80000 E0.62824 F2400.00000
G1 X148.43797 Y144.39081 Z16.80000 E0.07035 F2400.00000
G1 X145.58024 Y161.05249 Z16.80000 E0.55786 F2400.00000
G1 X145.98801 Y160.92000 Z16.80000 E0.00707 F2400.00000
; Layers: 84
G0 X145.98801 Y160.92000 Z17.00000 F2400.00000
G1 X160.02800 Y174.60600 Z17.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z17.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z17.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z17.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z17.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z17.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z17.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z17.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z17.00000 E0.64704 F2400.00000
G1 X148.80600 Y144.49500 Z17.00000 E0.09706 F2400.00000
G1 X145.98801 Y160.92000 Z17.00000 E0.54994 F2400.00000
G1 X145.58023 Y161.05248 Z17.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z17.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z17.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z17.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z17.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z17.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z17.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z17.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z17.00000 E0.62825 F2400.00000
G1 X148.79903 Y142.28969 Z17.00000 E0.62825 F2400.00000
G1 X148.43196 Y144.43085 Z17.00000 E0.07169 F2400.00000
G1 X145.58023 Y161.05248 Z17.00000 E0.55653 F2400.00000
G1 X145.98801 Y160.92000 Z17.00000 E0.00707 F2400.00000
; Layers: 85
G0 X145.98801 Y160.92000 Z17.20000 F2400.00000
G1 X160.02800 Y174.60600 Z17.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z17.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z17.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z17.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z17.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z17.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z17.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z17.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z17.20000 E0.64704 F2400.00000
G1 X148.79900 Y144.53400 Z17.20000 E0.09837 F2400.00000
G1 X145.98801 Y160.92000 Z17.20000 E0.54864 F2400.00000
G1 X145.58024 Y161.05248 Z17.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z17.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z17.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z17.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z17.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z17.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z17.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z17.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z17.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z17.20000 E0.62825 F2400.00000
G1 X148.42496 Y144.46983 Z17.20000 E0.07299 F2400.00000
G1 X145.58024 Y161.05248 Z17.20000 E0.55522 F2400.00000
G1 X145.98801 Y160.92000 Z17.20000 E0.00707 F2400.00000
; Layers: 86
G0 X145.98801 Y160.92000 Z17.40000 F2400.00000
G1 X160.02800 Y174.60600 Z17.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z17.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z17.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z17.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z17.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z17.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z17.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z17.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z17.40000 E0.64704 F2400.00000
G1 X148.79201 Y144.57300 Z17.40000 E0.09968 F2400.00000
G1 X145.98801 Y160.92000 Z17.40000 E0.54733 F2400.00000
G1 X145.58024 Y161.05248 Z17.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z17.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z17.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z17.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z17.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z17.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z17.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z17.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z17.40000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z17.40000 E0.62824 F2400.00000
G1 X148.41797 Y144.50882 Z17.40000 E0.07430 F2400.00000
G1 X145.58024 Y161.05248 Z17.40000 E0.55391 F2400.00000
G1 X145.98801 Y160.92000 Z17.40000 E0.00707 F2400.00000
; Layers: 87
G0 X145.98801 Y160.92000 Z17.60000 F2400.00000
G1 X160.02800 Y174.60600 Z17.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z17.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z17.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z17.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z17.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z17.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z17.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z17.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z17.60000 E0.64704 F2400.00000
G1 X148.78500 Y144.61200 Z17.60000 E0.10099 F2400.00000
G1 X145.98801 Y160.92000 Z17.60000 E0.54602 F2400.00000
G1 X145.58024 Y161.05249 Z17.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z17.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z17.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z17.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z17.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z17.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z17.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z17.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z17.60000 E0.62825 F2400.00000
G1 X148.79877 Y142.28982 Z17.60000 E0.62824 F2400.00000
G1 X148.41097 Y144.54780 Z17.60000 E0.07560 F2400.00000
G1 X145.58024 Y161.05249 Z17.60000 E0.55261 F2400.00000
G1 X145.98801 Y160.92000 Z17.60000 E0.00707 F2400.00000
; Layers: 88
G0 X145.98801 Y160.92000 Z17.80000 F2400.00000
G1 X160.02800 Y174.60600 Z17.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z17.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z17.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z17.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z17.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z17.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z17.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z17.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z17.80000 E0.64704 F2400.00000
G1 X148.77901 Y144.65199 Z17.80000 E0.10232 F2400.00000
G1 X145.98801 Y160.92000 Z17.80000 E0.54469 F2400.00000
G1 X145.58023 Y161.05248 Z17.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z17.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z17.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z17.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z17.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z17.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z17.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z17.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z17.80000 E0.62825 F2400.00000
G1 X148.79901 Y142.28970 Z17.80000 E0.62825 F2400.00000
G1 X148.40497 Y144.58784 Z17.80000 E0.07695 F2400.00000
G1 X145.58023 Y161.05248 Z17.80000 E0.55127 F2400.00000
G1 X145.98801 Y160.92000 Z17.80000 E0.00707 F2400.00000
; Layers: 89
G0 X145.98801 Y160.92000 Z18.00000 F2400.00000
G1 X160.02800 Y174.60600 Z18.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z18.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z18.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z18.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z18.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z18.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z18.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z18.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z18.00000 E0.64704 F2400.00000
G1 X148.77200 Y144.69099 Z18.00000 E0.10363 F2400.00000
G1 X145.98801 Y160.92000 Z18.00000 E0.54338 F2400.00000
G1 X145.58024 Y161.05248 Z18.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z18.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z18.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z18.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z18.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z18.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z18.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z18.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z18.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z18.00000 E0.62825 F2400.00000
G1 X148.39797 Y144.62683 Z18.00000 E0.07825 F2400.00000
G1 X145.58024 Y161.05248 Z18.00000 E0.54996 F2400.00000
G1 X145.98801 Y160.92000 Z18.00000 E0.00707 F2400.00000
; Layers: 90
G0 X145.98801 Y160.92000 Z18.20000 F2400.00000
G1 X160.02800 Y174.60600 Z18.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z18.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z18.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z18.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z18.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z18.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z18.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z18.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z18.20000 E0.64704 F2400.00000
G1 X148.76500 Y144.73000 Z18.20000 E0.10493 F2400.00000
G1 X145.98801 Y160.92000 Z18.20000 E0.54207 F2400.00000
G1 X145.58024 Y161.05248 Z18.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z18.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z18.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z18.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z18.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z18.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z18.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z18.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z18.20000 E0.62825 F2400.00000
G1 X148.79884 Y142.28979 Z18.20000 E0.62824 F2400.00000
G1 X148.39097 Y144.66581 Z18.20000 E0.07956 F2400.00000
G1 X145.58024 Y161.05248 Z18.20000 E0.54866 F2400.00000
G1 X145.98801 Y160.92000 Z18.20000 E0.00707 F2400.00000
; Layers: 91
G0 X145.98801 Y160.92000 Z18.40000 F2400.00000
G1 X160.02800 Y174.60600 Z18.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z18.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z18.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z18.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z18.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z18.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z18.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z18.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z18.40000 E0.64704 F2400.00000
G1 X148.75800 Y144.77000 Z18.40000 E0.10628 F2400.00000
G1 X145.98801 Y160.92000 Z18.40000 E0.54073 F2400.00000
G1 X145.58024 Y161.05249 Z18.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z18.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z18.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z18.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z18.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z18.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z18.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z18.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z18.40000 E0.62825 F2400.00000
G1 X148.79881 Y142.28981 Z18.40000 E0.62824 F2400.00000
G1 X148.38396 Y144.70582 Z18.40000 E0.08090 F2400.00000
G1 X145.58024 Y161.05249 Z18.40000 E0.54732 F2400.00000
G1 X145.98801 Y160.92000 Z18.40000 E0.00707 F2400.00000
; Layers: 92
G0 X145.98801 Y160.92000 Z18.60000 F2400.00000
G1 X160.02800 Y174.60600 Z18.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z18.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z18.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z18.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z18.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z18.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z18.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z18.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z18.60000 E0.64704 F2400.00000
G1 X148.75200 Y144.80901 Z18.60000 E0.10758 F2400.00000
G1 X145.98801 Y160.92000 Z18.60000 E0.53943 F2400.00000
G1 X145.58023 Y161.05248 Z18.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z18.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z18.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z18.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z18.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z18.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z18.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z18.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z18.60000 E0.62825 F2400.00000
G1 X148.79899 Y142.28971 Z18.60000 E0.62825 F2400.00000
G1 X148.37796 Y144.74485 Z18.60000 E0.08220 F2400.00000
G1 X145.58023 Y161.05248 Z18.60000 E0.54601 F2400.00000
G1 X145.98801 Y160.92000 Z18.60000 E0.00707 F2400.00000
; Layers: 93
G0 X145.98801 Y160.92000 Z18.80000 F2400.00000
G1 X160.02800 Y174.60600 Z18.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z18.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z18.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z18.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z18.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z18.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z18.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z18.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z18.80000 E0.64704 F2400.00000
G1 X148.74500 Y144.84801 Z18.80000 E0.10888 F2400.00000
G1 X145.98801 Y160.92000 Z18.80000 E0.53812 F2400.00000
G1 X145.58024 Y161.05248 Z18.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z18.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z18.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z18.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z18.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z18.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z18.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z18.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z18.80000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z18.80000 E0.62824 F2400.00000
G1 X148.37096 Y144.78384 Z18.80000 E0.08351 F2400.00000
G1 X145.58024 Y161.05248 Z18.80000 E0.54471 F2400.00000
G1 X145.98801 Y160.92000 Z18.80000 E0.00707 F2400.00000
; Layers: 94
G0 X145.98801 Y160.92000 Z19.00000 F2400.00000
G1 X160.02800 Y174.60600 Z19.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z19.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z19.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z19.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z19.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z19.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z19.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z19.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z19.00000 E0.64704 F2400.00000
G1 X148.73801 Y144.88699 Z19.00000 E0.11019 F2400.00000
G1 X145.98801 Y160.92000 Z19.00000 E0.53682 F2400.00000
G1 X145.58024 Y161.05248 Z19.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z19.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z19.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z19.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z19.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z19.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z19.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z19.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z19.00000 E0.62825 F2400.00000
G1 X148.79883 Y142.28979 Z19.00000 E0.62824 F2400.00000
G1 X148.36397 Y144.82281 Z19.00000 E0.08481 F2400.00000
G1 X145.58024 Y161.05248 Z19.00000 E0.54340 F2400.00000
G1 X145.98801 Y160.92000 Z19.00000 E0.00707 F2400.00000
; Layers: 95
G0 X145.98801 Y160.92000 Z19.20000 F2400.00000
G1 X160.02800 Y174.60600 Z19.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z19.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z19.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z19.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z19.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z19.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z19.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z19.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z19.20000 E0.64704 F2400.00000
G1 X148.73100 Y144.92700 Z19.20000 E0.11153 F2400.00000
G1 X145.98801 Y160.92000 Z19.20000 E0.53548 F2400.00000
G1 X145.58024 Y161.05249 Z19.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z19.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z19.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z19.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z19.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z19.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z19.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z19.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z19.20000 E0.62825 F2400.00000
G1 X148.79880 Y142.28981 Z19.20000 E0.62824 F2400.00000
G1 X148.35697 Y144.86281 Z19.20000 E0.08615 F2400.00000
G1 X145.58024 Y161.05249 Z19.20000 E0.54206 F2400.00000
G1 X145.98801 Y160.92000 Z19.20000 E0.00707 F2400.00000
; Layers: 96
G0 X145.98801 Y160.92000 Z19.40000 F2400.00000
G1 X160.02800 Y174.60600 Z19.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z19.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z19.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z19.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z19.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z19.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z19.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z19.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z19.40000 E0.64704 F2400.00000
G1 X148.72501 Y144.96600 Z19.40000 E0.11283 F2400.00000
G1 X145.98801 Y160.92000 Z19.40000 E0.53417 F2400.00000
G1 X145.58023 Y161.05248 Z19.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z19.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z19.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z19.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z19.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z19.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z19.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z19.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z19.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z19.40000 E0.62825 F2400.00000
G1 X148.35097 Y144.90184 Z19.40000 E0.08746 F2400.00000
G1 X145.58023 Y161.05248 Z19.40000 E0.54076 F2400.00000
G1 X145.98801 Y160.92000 Z19.40000 E0.00707 F2400.00000
; Layers: 97
G0 X145.98801 Y160.92000 Z19.60000 F2400.00000
G1 X160.02800 Y174.60600 Z19.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z19.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z19.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z19.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z19.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z19.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z19.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z19.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z19.60000 E0.64704 F2400.00000
G1 X148.71800 Y145.00500 Z19.60000 E0.11414 F2400.00000
G1 X145.98801 Y160.92000 Z19.60000 E0.53287 F2400.00000
G1 X145.58024 Y161.05248 Z19.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z19.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z19.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z19.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z19.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z19.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z19.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z19.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z19.60000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z19.60000 E0.62824 F2400.00000
G1 X148.34397 Y144.94083 Z19.60000 E0.08876 F2400.00000
G1 X145.58024 Y161.05248 Z19.60000 E0.53945 F2400.00000
G1 X145.98801 Y160.92000 Z19.60000 E0.00707 F2400.00000
; Layers: 98
G0 X145.98801 Y160.92000 Z19.80000 F2400.00000
G1 X160.02800 Y174.60600 Z19.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z19.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z19.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z19.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z19.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z19.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z19.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z19.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z19.80000 E0.64704 F2400.00000
G1 X148.71100 Y145.04401 Z19.80000 E0.11545 F2400.00000
G1 X145.98801 Y160.92000 Z19.80000 E0.53156 F2400.00000
G1 X145.58024 Y161.05249 Z19.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z19.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z19.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z19.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z19.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z19.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z19.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z19.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z19.80000 E0.62825 F2400.00000
G1 X148.79882 Y142.28980 Z19.80000 E0.62824 F2400.00000
G1 X148.33697 Y144.97982 Z19.80000 E0.09007 F2400.00000
G1 X145.58024 Y161.05249 Z19.80000 E0.53814 F2400.00000
G1 X145.98801 Y160.92000 Z19.80000 E0.00707 F2400.00000
; Layers: 99
G0 X145.98801 Y160.92000 Z20.00000 F2400.00000
G1 X160.02800 Y174.60600 Z20.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z20.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z20.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z20.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z20.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z20.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z20.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z20.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z20.00000 E0.64704 F2400.00000
G1 X148.70399 Y145.08400 Z20.00000 E0.11679 F2400.00000
G1 X145.98801 Y160.92000 Z20.00000 E0.53022 F2400.00000
G1 X145.58024 Y161.05249 Z20.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z20.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z20.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z20.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z20.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z20.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z20.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z20.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z20.00000 E0.62825 F2400.00000
G1 X148.79879 Y142.28982 Z20.00000 E0.62824 F2400.00000
G1 X148.32996 Y145.01981 Z20.00000 E0.09141 F2400.00000
G1 X145.58024 Y161.05249 Z20.00000 E0.53680 F2400.00000
G1 X145.98801 Y160.92000 Z20.00000 E0.00707 F2400.00000
; Layers: 100
G0 X145.98801 Y160.92000 Z20.20000 F2400.00000
G1 X160.02800 Y174.60600 Z20.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z20.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z20.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z20.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z20.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z20.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z20.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z20.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z20.20000 E0.64704 F2400.00000
G1 X148.69800 Y145.12300 Z20.20000 E0.11809 F2400.00000
G1 X145.98801 Y160.92000 Z20.20000 E0.52892 F2400.00000
G1 X145.58024 Y161.05248 Z20.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z20.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z20.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z20.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z20.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z20.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z20.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z20.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z20.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z20.20000 E0.62825 F2400.00000
G1 X148.32396 Y145.05884 Z20.20000 E0.09272 F2400.00000
G1 X145.58024 Y161.05248 Z20.20000 E0.53550 F2400.00000
G1 X145.98801 Y160.92000 Z20.20000 E0.00707 F2400.00000
; Layers: 101
G0 X145.98801 Y160.92000 Z20.40000 F2400.00000
G1 X160.02800 Y174.60600 Z20.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z20.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z20.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z20.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z20.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z20.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z20.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z20.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z20.40000 E0.64704 F2400.00000
G1 X148.69099 Y145.16200 Z20.40000 E0.11940 F2400.00000
G1 X145.98801 Y160.92000 Z20.40000 E0.52761 F2400.00000
G1 X145.58024 Y161.05248 Z20.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z20.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z20.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z20.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z20.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z20.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z20.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z20.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z20.40000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z20.40000 E0.62824 F2400.00000
G1 X148.31696 Y145.09783 Z20.40000 E0.09402 F2400.00000
G1 X145.58024 Y161.05248 Z20.40000 E0.53419 F2400.00000
G1 X145.98801 Y160.92000 Z20.40000 E0.00707 F2400.00000
; Layers: 102
G0 X145.98801 Y160.92000 Z20.60000 F2400.00000
G1 X160.02800 Y174.60600 Z20.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z20.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z20.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z20.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z20.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z20.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z20.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z20.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z20.60000 E0.64704 F2400.00000
G1 X148.68401 Y145.20100 Z20.60000 E0.12071 F2400.00000
G1 X145.98801 Y160.92000 Z20.60000 E0.52630 F2400.00000
G1 X145.58024 Y161.05249 Z20.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z20.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z20.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z20.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z20.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z20.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z20.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z20.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z20.60000 E0.62825 F2400.00000
G1 X148.79881 Y142.28981 Z20.60000 E0.62824 F2400.00000
G1 X148.30997 Y145.13682 Z20.60000 E0.09533 F2400.00000
G1 X145.58024 Y161.05249 Z20.60000 E0.53289 F2400.00000
G1 X145.98801 Y160.92000 Z20.60000 E0.00707 F2400.00000
; Layers: 103
G0 X145.98801 Y160.92000 Z20.80000 F2400.00000
G1 X160.02800 Y174.60600 Z20.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z20.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z20.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z20.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z20.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z20.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z20.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z20.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z20.80000 E0.64704 F2400.00000
G1 X148.67799 Y145.24100 Z20.80000 E0.12204 F2400.00000
G1 X145.98801 Y160.92000 Z20.80000 E0.52497 F2400.00000
G1 X145.58023 Y161.05248 Z20.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z20.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z20.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z20.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z20.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z20.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z20.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z20.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z20.80000 E0.62825 F2400.00000
G1 X148.79901 Y142.28970 Z20.80000 E0.62825 F2400.00000
G1 X148.30396 Y145.17684 Z20.80000 E0.09667 F2400.00000
G1 X145.58023 Y161.05248 Z20.80000 E0.53155 F2400.00000
G1 X145.98801 Y160.92000 Z20.80000 E0.00707 F2400.00000
; Layers: 104
G0 X145.98801 Y160.92000 Z21.00000 F2400.00000
G1 X160.02800 Y174.60600 Z21.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z21.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z21.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z21.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z21.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z21.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z21.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z21.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z21.00000 E0.64704 F2400.00000
G1 X148.67101 Y145.28000 Z21.00000 E0.12335 F2400.00000
G1 X145.98801 Y160.92000 Z21.00000 E0.52366 F2400.00000
G1 X145.58024 Y161.05248 Z21.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z21.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z21.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z21.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z21.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z21.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z21.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z21.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z21.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z21.00000 E0.62825 F2400.00000
G1 X148.29697 Y145.21583 Z21.00000 E0.09797 F2400.00000
G1 X145.58024 Y161.05248 Z21.00000 E0.53024 F2400.00000
G1 X145.98801 Y160.92000 Z21.00000 E0.00707 F2400.00000
; Layers: 105
G0 X145.98801 Y160.92000 Z21.20000 F2400.00000
G1 X160.02800 Y174.60600 Z21.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z21.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z21.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z21.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z21.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z21.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z21.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z21.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z21.20000 E0.64704 F2400.00000
G1 X148.66400 Y145.31900 Z21.20000 E0.12466 F2400.00000
G1 X145.98801 Y160.92000 Z21.20000 E0.52235 F2400.00000
G1 X145.58024 Y161.05248 Z21.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z21.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z21.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z21.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z21.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z21.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z21.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z21.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z21.20000 E0.62825 F2400.00000
G1 X148.79887 Y142.28978 Z21.20000 E0.62824 F2400.00000
G1 X148.28997 Y145.25482 Z21.20000 E0.09928 F2400.00000
G1 X145.58024 Y161.05248 Z21.20000 E0.52894 F2400.00000
G1 X145.98801 Y160.92000 Z21.20000 E0.00707 F2400.00000
; Layers: 106
G0 X145.98801 Y160.92000 Z21.40000 F2400.00000
G1 X160.02800 Y174.60600 Z21.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z21.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z21.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z21.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z21.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z21.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z21.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z21.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z21.40000 E0.64704 F2400.00000
G1 X148.65700 Y145.35899 Z21.40000 E0.12600 F2400.00000
G1 X145.98801 Y160.92000 Z21.40000 E0.52101 F2400.00000
G1 X145.58024 Y161.05249 Z21.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z21.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z21.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z21.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z21.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z21.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z21.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z21.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z21.40000 E0.62825 F2400.00000
G1 X148.79884 Y142.28979 Z21.40000 E0.62824 F2400.00000
G1 X148.28296 Y145.29481 Z21.40000 E0.10062 F2400.00000
G1 X145.58024 Y161.05249 Z21.40000 E0.52760 F2400.00000
G1 X145.98801 Y160.92000 Z21.40000 E0.00707 F2400.00000
; Layers: 107
G0 X145.98801 Y160.92000 Z21.60000 F2400.00000
G1 X160.02800 Y174.60600 Z21.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z21.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z21.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z21.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z21.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z21.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z21.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z21.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z21.60000 E0.64704 F2400.00000
G1 X148.65100 Y145.39799 Z21.60000 E0.12730 F2400.00000
G1 X145.98801 Y160.92000 Z21.60000 E0.51971 F2400.00000
G1 X145.58023 Y161.05248 Z21.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z21.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z21.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z21.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z21.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z21.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z21.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z21.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z21.60000 E0.62825 F2400.00000
G1 X148.79899 Y142.28971 Z21.60000 E0.62825 F2400.00000
G1 X148.27696 Y145.33384 Z21.60000 E0.10192 F2400.00000
G1 X145.58023 Y161.05248 Z21.60000 E0.52629 F2400.00000
G1 X145.98801 Y160.92000 Z21.60000 E0.00707 F2400.00000
; Layers: 108
G0 X145.98801 Y160.92000 Z21.80000 F2400.00000
G1 X160.02800 Y174.60600 Z21.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z21.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z21.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z21.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z21.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z21.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z21.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z21.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z21.80000 E0.64704 F2400.00000
G1 X148.64400 Y145.43700 Z21.80000 E0.12861 F2400.00000
G1 X145.98801 Y160.92000 Z21.80000 E0.51840 F2400.00000
G1 X145.58024 Y161.05248 Z21.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z21.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z21.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z21.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z21.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z21.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z21.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z21.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z21.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z21.80000 E0.62825 F2400.00000
G1 X148.26996 Y145.37283 Z21.80000 E0.10323 F2400.00000
G1 X145.58024 Y161.05248 Z21.80000 E0.52499 F2400.00000
G1 X145.98801 Y160.92000 Z21.80000 E0.00707 F2400.00000
; Layers: 109
G0 X145.98801 Y160.92000 Z22.00000 F2400.00000
G1 X160.02800 Y174.60600 Z22.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z22.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z22.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z22.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z22.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z22.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z22.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z22.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z22.00000 E0.64704 F2400.00000
G1 X148.63699 Y145.47600 Z22.00000 E0.12991 F2400.00000
G1 X145.98801 Y160.92000 Z22.00000 E0.51709 F2400.00000
G1 X145.58024 Y161.05248 Z22.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z22.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z22.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z22.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z22.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z22.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z22.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z22.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z22.00000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z22.00000 E0.62824 F2400.00000
G1 X148.26296 Y145.41182 Z22.00000 E0.10453 F2400.00000
G1 X145.58024 Y161.05248 Z22.00000 E0.52368 F2400.00000
G1 X145.98801 Y160.92000 Z22.00000 E0.00707 F2400.00000
; Layers: 110
G0 X145.98801 Y160.92000 Z22.20000 F2400.00000
G1 X160.02800 Y174.60600 Z22.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z22.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z22.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z22.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z22.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z22.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z22.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z22.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z22.20000 E0.64704 F2400.00000
G1 X148.63000 Y145.51601 Z22.20000 E0.13125 F2400.00000
G1 X145.98801 Y160.92000 Z22.20000 E0.51575 F2400.00000
G1 X145.58024 Y161.05249 Z22.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z22.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z22.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z22.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z22.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z22.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z22.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z22.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z22.20000 E0.62825 F2400.00000
G1 X148.79883 Y142.28980 Z22.20000 E0.62824 F2400.00000
G1 X148.25597 Y145.45182 Z22.20000 E0.10587 F2400.00000
G1 X145.58024 Y161.05249 Z22.20000 E0.52234 F2400.00000
G1 X145.98801 Y160.92000 Z22.20000 E0.00707 F2400.00000
; Layers: 111
G0 X145.98801 Y160.92000 Z22.40000 F2400.00000
G1 X160.02800 Y174.60600 Z22.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z22.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z22.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z22.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z22.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z22.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z22.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z22.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z22.40000 E0.64704 F2400.00000
G1 X148.62399 Y145.55499 Z22.40000 E0.13255 F2400.00000
G1 X145.98801 Y160.92000 Z22.40000 E0.51445 F2400.00000
G1 X145.58023 Y161.05248 Z22.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z22.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z22.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z22.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z22.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z22.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z22.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z22.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z22.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z22.40000 E0.62825 F2400.00000
G1 X148.24996 Y145.49083 Z22.40000 E0.10718 F2400.00000
G1 X145.58023 Y161.05248 Z22.40000 E0.52104 F2400.00000
G1 X145.98801 Y160.92000 Z22.40000 E0.00707 F2400.00000
; Layers: 112
G0 X145.98801 Y160.92000 Z22.60000 F2400.00000
G1 X160.02800 Y174.60600 Z22.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z22.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z22.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z22.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z22.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z22.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z22.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z22.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z22.60000 E0.64704 F2400.00000
G1 X148.61700 Y145.59399 Z22.60000 E0.13386 F2400.00000
G1 X145.98801 Y160.92000 Z22.60000 E0.51315 F2400.00000
G1 X145.58024 Y161.05248 Z22.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z22.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z22.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z22.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z22.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z22.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z22.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z22.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z22.60000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z22.60000 E0.62825 F2400.00000
G1 X148.24297 Y145.52982 Z22.60000 E0.10848 F2400.00000
G1 X145.58024 Y161.05248 Z22.60000 E0.51973 F2400.00000
G1 X145.98801 Y160.92000 Z22.60000 E0.00707 F2400.00000
; Layers: 113
G0 X145.98801 Y160.92000 Z22.80000 F2400.00000
G1 X160.02800 Y174.60600 Z22.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z22.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z22.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z22.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z22.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z22.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z22.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z22.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z22.80000 E0.64704 F2400.00000
G1 X148.61000 Y145.63300 Z22.80000 E0.13517 F2400.00000
G1 X145.98801 Y160.92000 Z22.80000 E0.51184 F2400.00000
G1 X145.58024 Y161.05249 Z22.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z22.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z22.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z22.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z22.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z22.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z22.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z22.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z22.80000 E0.62825 F2400.00000
G1 X148.79885 Y142.28979 Z22.80000 E0.62824 F2400.00000
G1 X148.23597 Y145.56882 Z22.80000 E0.10979 F2400.00000
G1 X145.58024 Y161.05249 Z22.80000 E0.51842 F2400.00000
G1 X145.98801 Y160.92000 Z22.80000 E0.00707 F2400.00000
; Layers: 114
G0 X145.98801 Y160.92000 Z23.00000 F2400.00000
G1 X160.02800 Y174.60600 Z23.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z23.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z23.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z23.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z23.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z23.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z23.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z23.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z23.00000 E0.64704 F2400.00000
G1 X148.60300 Y145.67300 Z23.00000 E0.13651 F2400.00000
G1 X145.98801 Y160.92000 Z23.00000 E0.51050 F2400.00000
G1 X145.58024 Y161.05249 Z23.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z23.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z23.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z23.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z23.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z23.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z23.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z23.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z23.00000 E0.62825 F2400.00000
G1 X148.79882 Y142.28980 Z23.00000 E0.62824 F2400.00000
G1 X148.22896 Y145.60882 Z23.00000 E0.11113 F2400.00000
G1 X145.58024 Y161.05249 Z23.00000 E0.51708 F2400.00000
G1 X145.98801 Y160.92000 Z23.00000 E0.00707 F2400.00000
; Layers: 115
G0 X145.98801 Y160.92000 Z23.20000 F2400.00000
G1 X160.02800 Y174.60600 Z23.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z23.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z23.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z23.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z23.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z23.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z23.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z23.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z23.20000 E0.64704 F2400.00000
G1 X148.59700 Y145.71201 Z23.20000 E0.13781 F2400.00000
G1 X145.98801 Y160.92000 Z23.20000 E0.50920 F2400.00000
G1 X145.58023 Y161.05248 Z23.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z23.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z23.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z23.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z23.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z23.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z23.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z23.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z23.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z23.20000 E0.62825 F2400.00000
G1 X148.22296 Y145.64784 Z23.20000 E0.11244 F2400.00000
G1 X145.58023 Y161.05248 Z23.20000 E0.51578 F2400.00000
G1 X145.98801 Y160.92000 Z23.20000 E0.00707 F2400.00000
; Layers: 116
G0 X145.98801 Y160.92000 Z23.40000 F2400.00000
G1 X160.02800 Y174.60600 Z23.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z23.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z23.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z23.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z23.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z23.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z23.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z23.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z23.40000 E0.64704 F2400.00000
G1 X148.59000 Y145.75101 Z23.40000 E0.13912 F2400.00000
G1 X145.98801 Y160.92000 Z23.40000 E0.50789 F2400.00000
G1 X145.58024 Y161.05248 Z23.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z23.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z23.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z23.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z23.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z23.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z23.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z23.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z23.40000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z23.40000 E0.62824 F2400.00000
G1 X148.21596 Y145.68684 Z23.40000 E0.11374 F2400.00000
G1 X145.58024 Y161.05248 Z23.40000 E0.51447 F2400.00000
G1 X145.98801 Y160.92000 Z23.40000 E0.00707 F2400.00000
; Layers: 117
G0 X145.98801 Y160.92000 Z23.60000 F2400.00000
G1 X160.02800 Y174.60600 Z23.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z23.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z23.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z23.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z23.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z23.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z23.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z23.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z23.60000 E0.64704 F2400.00000
G1 X148.58299 Y145.79100 Z23.60000 E0.14046 F2400.00000
G1 X145.98801 Y160.92000 Z23.60000 E0.50655 F2400.00000
G1 X145.58024 Y161.05248 Z23.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z23.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z23.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z23.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z23.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z23.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z23.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z23.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z23.60000 E0.62825 F2400.00000
G1 X148.79887 Y142.28977 Z23.60000 E0.62824 F2400.00000
G1 X148.20896 Y145.72682 Z23.60000 E0.11508 F2400.00000
G1 X145.58024 Y161.05248 Z23.60000 E0.51313 F2400.00000
G1 X145.98801 Y160.92000 Z23.60000 E0.00707 F2400.00000
; Layers: 118
G0 X145.98801 Y160.92000 Z23.80000 F2400.00000
G1 X160.02800 Y174.60600 Z23.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z23.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z23.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z23.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z23.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z23.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z23.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z23.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z23.80000 E0.64704 F2400.00000
G1 X148.57600 Y145.83000 Z23.80000 E0.14177 F2400.00000
G1 X145.98801 Y160.92000 Z23.80000 E0.50524 F2400.00000
G1 X145.58024 Y161.05249 Z23.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z23.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z23.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z23.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z23.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z23.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z23.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z23.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z23.80000 E0.62825 F2400.00000
G1 X148.79881 Y142.28981 Z23.80000 E0.62824 F2400.00000
G1 X148.20197 Y145.76582 Z23.80000 E0.11639 F2400.00000
G1 X145.58024 Y161.05249 Z23.80000 E0.51183 F2400.00000
G1 X145.98801 Y160.92000 Z23.80000 E0.00707 F2400.00000
; Layers: 119
G0 X145.98801 Y160.92000 Z24.00000 F2400.00000
G1 X160.02800 Y174.60600 Z24.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z24.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z24.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z24.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z24.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z24.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z24.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z24.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z24.00000 E0.64704 F2400.00000
G1 X148.57001 Y145.86900 Z24.00000 E0.14307 F2400.00000
G1 X145.98801 Y160.92000 Z24.00000 E0.50394 F2400.00000
G1 X145.58024 Y161.05248 Z24.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z24.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z24.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z24.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z24.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z24.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z24.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z24.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z24.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z24.00000 E0.62825 F2400.00000
G1 X148.19597 Y145.80484 Z24.00000 E0.11769 F2400.00000
G1 X145.58024 Y161.05248 Z24.00000 E0.51052 F2400.00000
G1 X145.98801 Y160.92000 Z24.00000 E0.00707 F2400.00000
; Layers: 120
G0 X145.98801 Y160.92000 Z24.20000 F2400.00000
G1 X160.02800 Y174.60600 Z24.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z24.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z24.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z24.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z24.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z24.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z24.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z24.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z24.20000 E0.64704 F2400.00000
G1 X148.56300 Y145.90800 Z24.20000 E0.14438 F2400.00000
G1 X145.98801 Y160.92000 Z24.20000 E0.50263 F2400.00000
G1 X145.58024 Y161.05248 Z24.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z24.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z24.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z24.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z24.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z24.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z24.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z24.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z24.20000 E0.62825 F2400.00000
G1 X148.79889 Y142.28977 Z24.20000 E0.62824 F2400.00000
G1 X148.18897 Y145.84383 Z24.20000 E0.11900 F2400.00000
G1 X145.58024 Y161.05248 Z24.20000 E0.50922 F2400.00000
G1 X145.98801 Y160.92000 Z24.20000 E0.00707 F2400.00000
; Layers: 121
G0 X145.98801 Y160.92000 Z24.40000 F2400.00000
G1 X160.02800 Y174.60600 Z24.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z24.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z24.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z24.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z24.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z24.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z24.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z24.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z24.40000 E0.64704 F2400.00000
G1 X148.55600 Y145.94800 Z24.40000 E0.14572 F2400.00000
G1 X145.98801 Y160.92000 Z24.40000 E0.50129 F2400.00000
G1 X145.58024 Y161.05248 Z24.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z24.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z24.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z24.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z24.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z24.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z24.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z24.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z24.40000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z24.40000 E0.62824 F2400.00000
G1 X148.18197 Y145.88382 Z24.40000 E0.12034 F2400.00000
G1 X145.58024 Y161.05248 Z24.40000 E0.50788 F2400.00000
G1 X145.98801 Y160.92000 Z24.40000 E0.00707 F2400.00000
; Layers: 122
G0 X145.98801 Y160.92000 Z24.60000 F2400.00000
G1 X160.02800 Y174.60600 Z24.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z24.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z24.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z24.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z24.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z24.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z24.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z24.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z24.60000 E0.64704 F2400.00000
G1 X148.55000 Y145.98700 Z24.60000 E0.14702 F2400.00000
G1 X145.98801 Y160.92000 Z24.60000 E0.49999 F2400.00000
G1 X145.58023 Y161.05248 Z24.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z24.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z24.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z24.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z24.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z24.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z24.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z24.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z24.60000 E0.62825 F2400.00000
G1 X148.79899 Y142.28971 Z24.60000 E0.62825 F2400.00000
G1 X148.17597 Y145.92284 Z24.60000 E0.12164 F2400.00000
G1 X145.58023 Y161.05248 Z24.60000 E0.50657 F2400.00000
G1 X145.98801 Y160.92000 Z24.60000 E0.00707 F2400.00000
; Layers: 123
G0 X145.98801 Y160.92000 Z24.80000 F2400.00000
G1 X160.02800 Y174.60600 Z24.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z24.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z24.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z24.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z24.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z24.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z24.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z24.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z24.80000 E0.64704 F2400.00000
G1 X148.54300 Y146.02600 Z24.80000 E0.14833 F2400.00000
G1 X145.98801 Y160.92000 Z24.80000 E0.49868 F2400.00000
G1 X145.58024 Y161.05248 Z24.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z24.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z24.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z24.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z24.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z24.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z24.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z24.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z24.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z24.80000 E0.62825 F2400.00000
G1 X148.16896 Y145.96183 Z24.80000 E0.12295 F2400.00000
G1 X145.58024 Y161.05248 Z24.80000 E0.50527 F2400.00000
G1 X145.98801 Y160.92000 Z24.80000 E0.00707 F2400.00000
; Layers: 124
G0 X145.98801 Y160.92000 Z25.00000 F2400.00000
G1 X160.02800 Y174.60600 Z25.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z25.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z25.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z25.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z25.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z25.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z25.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z25.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z25.00000 E0.64704 F2400.00000
G1 X148.53600 Y146.06500 Z25.00000 E0.14963 F2400.00000
G1 X145.98801 Y160.92000 Z25.00000 E0.49737 F2400.00000
G1 X145.58024 Y161.05248 Z25.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z25.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z25.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z25.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z25.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z25.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z25.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z25.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z25.00000 E0.62825 F2400.00000
G1 X148.79887 Y142.28977 Z25.00000 E0.62824 F2400.00000
G1 X148.16196 Y146.00083 Z25.00000 E0.12426 F2400.00000
G1 X145.58024 Y161.05248 Z25.00000 E0.50396 F2400.00000
G1 X145.98801 Y160.92000 Z25.00000 E0.00707 F2400.00000
; Layers: 125
G0 X145.98801 Y160.92000 Z25.20000 F2400.00000
G1 X160.02800 Y174.60600 Z25.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z25.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z25.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z25.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z25.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z25.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z25.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z25.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z25.20000 E0.64704 F2400.00000
G1 X148.52901 Y146.10500 Z25.20000 E0.15097 F2400.00000
G1 X145.98801 Y160.92000 Z25.20000 E0.49603 F2400.00000
G1 X145.58024 Y161.05249 Z25.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z25.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z25.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z25.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z25.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z25.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z25.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z25.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z25.20000 E0.62825 F2400.00000
G1 X148.79885 Y142.28978 Z25.20000 E0.62824 F2400.00000
G1 X148.15497 Y146.04082 Z25.20000 E0.12559 F2400.00000
G1 X145.58024 Y161.05249 Z25.20000 E0.50262 F2400.00000
G1 X145.98801 Y160.92000 Z25.20000 E0.00707 F2400.00000
; Layers: 126
G0 X145.98801 Y160.92000 Z25.40000 F2400.00000
G1 X160.02800 Y174.60600 Z25.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z25.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z25.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z25.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z25.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z25.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z25.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z25.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z25.40000 E0.64704 F2400.00000
G1 X148.52299 Y146.14400 Z25.40000 E0.15228 F2400.00000
G1 X145.98801 Y160.92000 Z25.40000 E0.49473 F2400.00000
G1 X145.58023 Y161.05248 Z25.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z25.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z25.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z25.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z25.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z25.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z25.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z25.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z25.40000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z25.40000 E0.62825 F2400.00000
G1 X148.14896 Y146.07984 Z25.40000 E0.12690 F2400.00000
G1 X145.58023 Y161.05248 Z25.40000 E0.50132 F2400.00000
G1 X145.98801 Y160.92000 Z25.40000 E0.00707 F2400.00000
; Layers: 127
G0 X145.98801 Y160.92000 Z25.60000 F2400.00000
G1 X160.02800 Y174.60600 Z25.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z25.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z25.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z25.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z25.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z25.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z25.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z25.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z25.60000 E0.64704 F2400.00000
G1 X148.51601 Y146.18300 Z25.60000 E0.15358 F2400.00000
G1 X145.98801 Y160.92000 Z25.60000 E0.49342 F2400.00000
G1 X145.58024 Y161.05248 Z25.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z25.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z25.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z25.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z25.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z25.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z25.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z25.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z25.60000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z25.60000 E0.62825 F2400.00000
G1 X148.14197 Y146.11883 Z25.60000 E0.12821 F2400.00000
G1 X145.58024 Y161.05248 Z25.60000 E0.50001 F2400.00000
G1 X145.98801 Y160.92000 Z25.60000 E0.00707 F2400.00000
; Layers: 128
G0 X145.98801 Y160.92000 Z25.80000 F2400.00000
G1 X160.02800 Y174.60600 Z25.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z25.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z25.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z25.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z25.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z25.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z25.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z25.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z25.80000 E0.64704 F2400.00000
G1 X148.50900 Y146.22301 Z25.80000 E0.15492 F2400.00000
G1 X145.98801 Y160.92000 Z25.80000 E0.49208 F2400.00000
G1 X145.58024 Y161.05248 Z25.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z25.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z25.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z25.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z25.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z25.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z25.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z25.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z25.80000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z25.80000 E0.62824 F2400.00000
G1 X148.13497 Y146.15884 Z25.80000 E0.12955 F2400.00000
G1 X145.58024 Y161.05248 Z25.80000 E0.49867 F2400.00000
G1 X145.98801 Y160.92000 Z25.80000 E0.00707 F2400.00000
; Layers: 129
G0 X145.98801 Y160.92000 Z26.00000 F2400.00000
G1 X160.02800 Y174.60600 Z26.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z26.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z26.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z26.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z26.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z26.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z26.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z26.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z26.00000 E0.64704 F2400.00000
G1 X148.50200 Y146.26199 Z26.00000 E0.15623 F2400.00000
G1 X145.98801 Y160.92000 Z26.00000 E0.49078 F2400.00000
G1 X145.58024 Y161.05249 Z26.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z26.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z26.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z26.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z26.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z26.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z26.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z26.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z26.00000 E0.62825 F2400.00000
G1 X148.79884 Y142.28979 Z26.00000 E0.62824 F2400.00000
G1 X148.12797 Y146.19781 Z26.00000 E0.13085 F2400.00000
G1 X145.58024 Y161.05249 Z26.00000 E0.49736 F2400.00000
G1 X145.98801 Y160.92000 Z26.00000 E0.00707 F2400.00000
; Layers: 130
G0 X145.98801 Y160.92000 Z26.20000 F2400.00000
G1 X160.02800 Y174.60600 Z26.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z26.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z26.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z26.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z26.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z26.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z26.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z26.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z26.20000 E0.64704 F2400.00000
G1 X148.49600 Y146.30099 Z26.20000 E0.15753 F2400.00000
G1 X145.98801 Y160.92000 Z26.20000 E0.48947 F2400.00000
G1 X145.58023 Y161.05248 Z26.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z26.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z26.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z26.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z26.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z26.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z26.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z26.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z26.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28972 Z26.20000 E0.62825 F2400.00000
G1 X148.12197 Y146.23683 Z26.20000 E0.13216 F2400.00000
G1 X145.58023 Y161.05248 Z26.20000 E0.49606 F2400.00000
G1 X145.98801 Y160.92000 Z26.20000 E0.00707 F2400.00000
; Layers: 131
G0 X145.98801 Y160.92000 Z26.40000 F2400.00000
G1 X160.02800 Y174.60600 Z26.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z26.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z26.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z26.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z26.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z26.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z26.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z26.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z26.40000 E0.64704 F2400.00000
G1 X148.48900 Y146.34000 Z26.40000 E0.15884 F2400.00000
G1 X145.98801 Y160.92000 Z26.40000 E0.48817 F2400.00000
G1 X145.58024 Y161.05248 Z26.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z26.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z26.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z26.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z26.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z26.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z26.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z26.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z26.40000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z26.40000 E0.62824 F2400.00000
G1 X148.11496 Y146.27583 Z26.40000 E0.13346 F2400.00000
G1 X145.58024 Y161.05248 Z26.40000 E0.49475 F2400.00000
G1 X145.98801 Y160.92000 Z26.40000 E0.00707 F2400.00000
; Layers: 132
G0 X145.98801 Y160.92000 Z26.60000 F2400.00000
G1 X160.02800 Y174.60600 Z26.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z26.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z26.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z26.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z26.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z26.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z26.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z26.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z26.60000 E0.64704 F2400.00000
G1 X148.48199 Y146.38000 Z26.60000 E0.16018 F2400.00000
G1 X145.98801 Y160.92000 Z26.60000 E0.48683 F2400.00000
G1 X145.58024 Y161.05248 Z26.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z26.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z26.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z26.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z26.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z26.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z26.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z26.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z26.60000 E0.62825 F2400.00000
G1 X148.79889 Y142.28977 Z26.60000 E0.62824 F2400.00000
G1 X148.10796 Y146.31583 Z26.60000 E0.13480 F2400.00000
G1 X145.58024 Y161.05248 Z26.60000 E0.49341 F2400.00000
G1 X145.98801 Y160.92000 Z26.60000 E0.00707 F2400.00000
; Layers: 133
G0 X145.98801 Y160.92000 Z26.80000 F2400.00000
G1 X160.02800 Y174.60600 Z26.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z26.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z26.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z26.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z26.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z26.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z26.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z26.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z26.80000 E0.64704 F2400.00000
G1 X148.47501 Y146.41901 Z26.80000 E0.16149 F2400.00000
G1 X145.98801 Y160.92000 Z26.80000 E0.48552 F2400.00000
G1 X145.58024 Y161.05249 Z26.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z26.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z26.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z26.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z26.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z26.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z26.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z26.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z26.80000 E0.62825 F2400.00000
G1 X148.79883 Y142.28979 Z26.80000 E0.62824 F2400.00000
G1 X148.10097 Y146.35483 Z26.80000 E0.13611 F2400.00000
G1 X145.58024 Y161.05249 Z26.80000 E0.49210 F2400.00000
G1 X145.98801 Y160.92000 Z26.80000 E0.00707 F2400.00000
; Layers: 134
G0 X145.98801 Y160.92000 Z27.00000 F2400.00000
G1 X160.02800 Y174.60600 Z27.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z27.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z27.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z27.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z27.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z27.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z27.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z27.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z27.00000 E0.64704 F2400.00000
G1 X148.46899 Y146.45799 Z27.00000 E0.16279 F2400.00000
G1 X145.98801 Y160.92000 Z27.00000 E0.48422 F2400.00000
G1 X145.58024 Y161.05248 Z27.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z27.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z27.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z27.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z27.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z27.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z27.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z27.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z27.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z27.00000 E0.62825 F2400.00000
G1 X148.09496 Y146.39383 Z27.00000 E0.13741 F2400.00000
G1 X145.58024 Y161.05248 Z27.00000 E0.49080 F2400.00000
G1 X145.98801 Y160.92000 Z27.00000 E0.00707 F2400.00000
; Layers: 135
G0 X145.98801 Y160.92000 Z27.20000 F2400.00000
G1 X160.02800 Y174.60600 Z27.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z27.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z27.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z27.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z27.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z27.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z27.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z27.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z27.20000 E0.64704 F2400.00000
G1 X148.46201 Y146.49699 Z27.20000 E0.16410 F2400.00000
G1 X145.98801 Y160.92000 Z27.20000 E0.48291 F2400.00000
G1 X145.58024 Y161.05248 Z27.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z27.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z27.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z27.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z27.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z27.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z27.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z27.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z27.20000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z27.20000 E0.62824 F2400.00000
G1 X148.08797 Y146.43282 Z27.20000 E0.13872 F2400.00000
G1 X145.58024 Y161.05248 Z27.20000 E0.48949 F2400.00000
G1 X145.98801 Y160.92000 Z27.20000 E0.00707 F2400.00000
; Layers: 136
G0 X145.98801 Y160.92000 Z27.40000 F2400.00000
G1 X160.02800 Y174.60600 Z27.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z27.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z27.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z27.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z27.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z27.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z27.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z27.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z27.40000 E0.64704 F2400.00000
G1 X148.45500 Y146.53700 Z27.40000 E0.16544 F2400.00000
G1 X145.98801 Y160.92000 Z27.40000 E0.48157 F2400.00000
G1 X145.58024 Y161.05248 Z27.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z27.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z27.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z27.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z27.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z27.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z27.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z27.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z27.40000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z27.40000 E0.62824 F2400.00000
G1 X148.08097 Y146.47283 Z27.40000 E0.14006 F2400.00000
G1 X145.58024 Y161.05248 Z27.40000 E0.48815 F2400.00000
G1 X145.98801 Y160.92000 Z27.40000 E0.00707 F2400.00000
; Layers: 137
G0 X145.98801 Y160.92000 Z27.60000 F2400.00000
G1 X160.02800 Y174.60600 Z27.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z27.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z27.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z27.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z27.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z27.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z27.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z27.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z27.60000 E0.64704 F2400.00000
G1 X148.44901 Y146.57600 Z27.60000 E0.16674 F2400.00000
G1 X145.98801 Y160.92000 Z27.60000 E0.48027 F2400.00000
G1 X145.58023 Y161.05248 Z27.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z27.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z27.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z27.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z27.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z27.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z27.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z27.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z27.60000 E0.62825 F2400.00000
G1 X148.79899 Y142.28971 Z27.60000 E0.62825 F2400.00000
G1 X148.07497 Y146.51185 Z27.60000 E0.14136 F2400.00000
G1 X145.58023 Y161.05248 Z27.60000 E0.48685 F2400.00000
G1 X145.98801 Y160.92000 Z27.60000 E0.00707 F2400.00000
; Layers: 138
G0 X145.98801 Y160.92000 Z27.80000 F2400.00000
G1 X160.02800 Y174.60600 Z27.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z27.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z27.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z27.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z27.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z27.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z27.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z27.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z27.80000 E0.64704 F2400.00000
G1 X148.44200 Y146.61501 Z27.80000 E0.16805 F2400.00000
G1 X145.98801 Y160.92000 Z27.80000 E0.47896 F2400.00000
G1 X145.58024 Y161.05248 Z27.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z27.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z27.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z27.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z27.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z27.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z27.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z27.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z27.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z27.80000 E0.62825 F2400.00000
G1 X148.06797 Y146.55084 Z27.80000 E0.14267 F2400.00000
G1 X145.58024 Y161.05248 Z27.80000 E0.48554 F2400.00000
G1 X145.98801 Y160.92000 Z27.80000 E0.00707 F2400.00000
; Layers: 139
G0 X145.98801 Y160.92000 Z28.00000 F2400.00000
G1 X160.02800 Y174.60600 Z28.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z28.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z28.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z28.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z28.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z28.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z28.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z28.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z28.00000 E0.64704 F2400.00000
G1 X148.43500 Y146.65401 Z28.00000 E0.16935 F2400.00000
G1 X145.98801 Y160.92000 Z28.00000 E0.47765 F2400.00000
G1 X145.58024 Y161.05248 Z28.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z28.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z28.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z28.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z28.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z28.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z28.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z28.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z28.00000 E0.62825 F2400.00000
G1 X148.79889 Y142.28976 Z28.00000 E0.62824 F2400.00000
G1 X148.06096 Y146.58983 Z28.00000 E0.14398 F2400.00000
G1 X145.58024 Y161.05248 Z28.00000 E0.48424 F2400.00000
G1 X145.98801 Y160.92000 Z28.00000 E0.00707 F2400.00000
; Layers: 140
G0 X145.98801 Y160.92000 Z28.20000 F2400.00000
G1 X160.02800 Y174.60600 Z28.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z28.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z28.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z28.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z28.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z28.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z28.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z28.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z28.20000 E0.64704 F2400.00000
G1 X148.42799 Y146.69400 Z28.20000 E0.17069 F2400.00000
G1 X145.98801 Y160.92000 Z28.20000 E0.47631 F2400.00000
G1 X145.58024 Y161.05249 Z28.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z28.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z28.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z28.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z28.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z28.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z28.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z28.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z28.20000 E0.62825 F2400.00000
G1 X148.79887 Y142.28978 Z28.20000 E0.62824 F2400.00000
G1 X148.05396 Y146.62982 Z28.20000 E0.14532 F2400.00000
G1 X145.58024 Y161.05249 Z28.20000 E0.48290 F2400.00000
G1 X145.98801 Y160.92000 Z28.20000 E0.00707 F2400.00000
; Layers: 141
G0 X145.98801 Y160.92000 Z28.40000 F2400.00000
G1 X160.02800 Y174.60600 Z28.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z28.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z28.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z28.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z28.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z28.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z28.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z28.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z28.40000 E0.64704 F2400.00000
G1 X148.42200 Y146.73300 Z28.40000 E0.17200 F2400.00000
G1 X145.98801 Y160.92000 Z28.40000 E0.47501 F2400.00000
G1 X145.58023 Y161.05248 Z28.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z28.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z28.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z28.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z28.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z28.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z28.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z28.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z28.40000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z28.40000 E0.62825 F2400.00000
G1 X148.04796 Y146.66884 Z28.40000 E0.14662 F2400.00000
G1 X145.58023 Y161.05248 Z28.40000 E0.48159 F2400.00000
G1 X145.98801 Y160.92000 Z28.40000 E0.00707 F2400.00000
; Layers: 142
G0 X145.98801 Y160.92000 Z28.60000 F2400.00000
G1 X160.02800 Y174.60600 Z28.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z28.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z28.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z28.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z28.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z28.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z28.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z28.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z28.60000 E0.64704 F2400.00000
G1 X148.41499 Y146.77200 Z28.60000 E0.17330 F2400.00000
G1 X145.98801 Y160.92000 Z28.60000 E0.47370 F2400.00000
G1 X145.58024 Y161.05248 Z28.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z28.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z28.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z28.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z28.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z28.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z28.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z28.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z28.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z28.60000 E0.62825 F2400.00000
G1 X148.04096 Y146.70784 Z28.60000 E0.14793 F2400.00000
G1 X145.58024 Y161.05248 Z28.60000 E0.48029 F2400.00000
G1 X145.98801 Y160.92000 Z28.60000 E0.00707 F2400.00000
; Layers: 143
G0 X145.98801 Y160.92000 Z28.80000 F2400.00000
G1 X160.02800 Y174.60600 Z28.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z28.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z28.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z28.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z28.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z28.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z28.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z28.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z28.80000 E0.64704 F2400.00000
G1 X148.40800 Y146.81200 Z28.80000 E0.17464 F2400.00000
G1 X145.98801 Y160.92000 Z28.80000 E0.47236 F2400.00000
G1 X145.58024 Y161.05248 Z28.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z28.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z28.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z28.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z28.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z28.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z28.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z28.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z28.80000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z28.80000 E0.62824 F2400.00000
G1 X148.03397 Y146.74783 Z28.80000 E0.14927 F2400.00000
G1 X145.58024 Y161.05248 Z28.80000 E0.47895 F2400.00000
G1 X145.98801 Y160.92000 Z28.80000 E0.00707 F2400.00000
; Layers: 144
G0 X145.98801 Y160.92000 Z29.00000 F2400.00000
G1 X160.02800 Y174.60600 Z29.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z29.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z29.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z29.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z29.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z29.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z29.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z29.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z29.00000 E0.64704 F2400.00000
G1 X148.40100 Y146.85100 Z29.00000 E0.17595 F2400.00000
G1 X145.98801 Y160.92000 Z29.00000 E0.47106 F2400.00000
G1 X145.58024 Y161.05249 Z29.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z29.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z29.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z29.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z29.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z29.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z29.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z29.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z29.00000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z29.00000 E0.62824 F2400.00000
G1 X148.02697 Y146.78682 Z29.00000 E0.15057 F2400.00000
G1 X145.58024 Y161.05249 Z29.00000 E0.47764 F2400.00000
G1 X145.98801 Y160.92000 Z29.00000 E0.00707 F2400.00000
; Layers: 145
G0 X145.98801 Y160.92000 Z29.20000 F2400.00000
G1 X160.02800 Y174.60600 Z29.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z29.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z29.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z29.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z29.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z29.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z29.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z29.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z29.20000 E0.64704 F2400.00000
G1 X148.39500 Y146.89000 Z29.20000 E0.17725 F2400.00000
G1 X145.98801 Y160.92000 Z29.20000 E0.46975 F2400.00000
G1 X145.58023 Y161.05248 Z29.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z29.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z29.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z29.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z29.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z29.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z29.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z29.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z29.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z29.20000 E0.62825 F2400.00000
G1 X148.02097 Y146.82584 Z29.20000 E0.15188 F2400.00000
G1 X145.58023 Y161.05248 Z29.20000 E0.47634 F2400.00000
G1 X145.98801 Y160.92000 Z29.20000 E0.00707 F2400.00000
; Layers: 146
G0 X145.98801 Y160.92000 Z29.40000 F2400.00000
G1 X160.02800 Y174.60600 Z29.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z29.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z29.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z29.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z29.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z29.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z29.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z29.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z29.40000 E0.64704 F2400.00000
G1 X148.38800 Y146.92900 Z29.40000 E0.17856 F2400.00000
G1 X145.98801 Y160.92000 Z29.40000 E0.46845 F2400.00000
G1 X145.58024 Y161.05248 Z29.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z29.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z29.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z29.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z29.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z29.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z29.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z29.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z29.40000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z29.40000 E0.62825 F2400.00000
G1 X148.01396 Y146.86483 Z29.40000 E0.15318 F2400.00000
G1 X145.58024 Y161.05248 Z29.40000 E0.47503 F2400.00000
G1 X145.98801 Y160.92000 Z29.40000 E0.00707 F2400.00000
; Layers: 147
G0 X145.98801 Y160.92000 Z29.60000 F2400.00000
G1 X160.02800 Y174.60600 Z29.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z29.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z29.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z29.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z29.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z29.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z29.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z29.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z29.60000 E0.64704 F2400.00000
G1 X148.38100 Y146.96899 Z29.60000 E0.17990 F2400.00000
G1 X145.98801 Y160.92000 Z29.60000 E0.46711 F2400.00000
G1 X145.58024 Y161.05248 Z29.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z29.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z29.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z29.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z29.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z29.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z29.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z29.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z29.60000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z29.60000 E0.62824 F2400.00000
G1 X148.00696 Y146.90482 Z29.60000 E0.15452 F2400.00000
G1 X145.58024 Y161.05248 Z29.60000 E0.47369 F2400.00000
G1 X145.98801 Y160.92000 Z29.60000 E0.00707 F2400.00000
; Layers: 148
G0 X145.98801 Y160.92000 Z29.80000 F2400.00000
G1 X160.02800 Y174.60600 Z29.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z29.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z29.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z29.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z29.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z29.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z29.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z29.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z29.80000 E0.64704 F2400.00000
G1 X148.37399 Y147.00800 Z29.80000 E0.18121 F2400.00000
G1 X145.98801 Y160.92000 Z29.80000 E0.46580 F2400.00000
G1 X145.58024 Y161.05249 Z29.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z29.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z29.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z29.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z29.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z29.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z29.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z29.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z29.80000 E0.62825 F2400.00000
G1 X148.79885 Y142.28978 Z29.80000 E0.62824 F2400.00000
G1 X147.99996 Y146.94382 Z29.80000 E0.15583 F2400.00000
G1 X145.58024 Y161.05249 Z29.80000 E0.47238 F2400.00000
G1 X145.98801 Y160.92000 Z29.80000 E0.00707 F2400.00000
; Layers: 149
G0 X145.98801 Y160.92000 Z30.00000 F2400.00000
G1 X160.02800 Y174.60600 Z30.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z30.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z30.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z30.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z30.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z30.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z30.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z30.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z30.00000 E0.64704 F2400.00000
G1 X148.36800 Y147.04700 Z30.00000 E0.18251 F2400.00000
G1 X145.98801 Y160.92000 Z30.00000 E0.46450 F2400.00000
G1 X145.58023 Y161.05248 Z30.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z30.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z30.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z30.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z30.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z30.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z30.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z30.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z30.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z30.00000 E0.62825 F2400.00000
G1 X147.99396 Y146.98283 Z30.00000 E0.15713 F2400.00000
G1 X145.58023 Y161.05248 Z30.00000 E0.47108 F2400.00000
G1 X145.98801 Y160.92000 Z30.00000 E0.00707 F2400.00000
; Layers: 150
G0 X145.98801 Y160.92000 Z30.20000 F2400.00000
G1 X160.02800 Y174.60600 Z30.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z30.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z30.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z30.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z30.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z30.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z30.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z30.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z30.20000 E0.64704 F2400.00000
G1 X148.36099 Y147.08600 Z30.20000 E0.18382 F2400.00000
G1 X145.98801 Y160.92000 Z30.20000 E0.46319 F2400.00000
G1 X145.58024 Y161.05248 Z30.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z30.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z30.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z30.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z30.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z30.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z30.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z30.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z30.20000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z30.20000 E0.62824 F2400.00000
G1 X147.98696 Y147.02183 Z30.20000 E0.15844 F2400.00000
G1 X145.58024 Y161.05248 Z30.20000 E0.46977 F2400.00000
G1 X145.98801 Y160.92000 Z30.20000 E0.00707 F2400.00000
; Layers: 151
G0 X145.98801 Y160.92000 Z30.40000 F2400.00000
G1 X160.02800 Y174.60600 Z30.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z30.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z30.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z30.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z30.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z30.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z30.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z30.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z30.40000 E0.64704 F2400.00000
G1 X148.35400 Y147.12601 Z30.40000 E0.18516 F2400.00000
G1 X145.98801 Y160.92000 Z30.40000 E0.46185 F2400.00000
G1 X145.58024 Y161.05248 Z30.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z30.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z30.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z30.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z30.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z30.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z30.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z30.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z30.40000 E0.62825 F2400.00000
G1 X148.79889 Y142.28976 Z30.40000 E0.62824 F2400.00000
G1 X147.97997 Y147.06184 Z30.40000 E0.15978 F2400.00000
G1 X145.58024 Y161.05248 Z30.40000 E0.46843 F2400.00000
G1 X145.98801 Y160.92000 Z30.40000 E0.00707 F2400.00000
; Layers: 152
G0 X145.98801 Y160.92000 Z30.60000 F2400.00000
G1 X160.02800 Y174.60600 Z30.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z30.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z30.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z30.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z30.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z30.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z30.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z30.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z30.60000 E0.64704 F2400.00000
G1 X148.34700 Y147.16499 Z30.60000 E0.18647 F2400.00000
G1 X145.98801 Y160.92000 Z30.60000 E0.46054 F2400.00000
G1 X145.58024 Y161.05249 Z30.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z30.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z30.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z30.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z30.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z30.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z30.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z30.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z30.60000 E0.62825 F2400.00000
G1 X148.79884 Y142.28979 Z30.60000 E0.62824 F2400.00000
G1 X147.97297 Y147.10082 Z30.60000 E0.16109 F2400.00000
G1 X145.58024 Y161.05249 Z30.60000 E0.46713 F2400.00000
G1 X145.98801 Y160.92000 Z30.60000 E0.00707 F2400.00000
; Layers: 153
G0 X145.98801 Y160.92000 Z30.80000 F2400.00000
G1 X160.02800 Y174.60600 Z30.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z30.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z30.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z30.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z30.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z30.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z30.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z30.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z30.80000 E0.64704 F2400.00000
G1 X148.34100 Y147.20399 Z30.80000 E0.18777 F2400.00000
G1 X145.98801 Y160.92000 Z30.80000 E0.45924 F2400.00000
G1 X145.58024 Y161.05248 Z30.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z30.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z30.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z30.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z30.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z30.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z30.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z30.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z30.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z30.80000 E0.62825 F2400.00000
G1 X147.96697 Y147.13983 Z30.80000 E0.16239 F2400.00000
G1 X145.58024 Y161.05248 Z30.80000 E0.46582 F2400.00000
G1 X145.98801 Y160.92000 Z30.80000 E0.00707 F2400.00000
; Layers: 154
G0 X145.98801 Y160.92000 Z31.00000 F2400.00000
G1 X160.02800 Y174.60600 Z31.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z31.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z31.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z31.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z31.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z31.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z31.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z31.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z31.00000 E0.64704 F2400.00000
G1 X148.33400 Y147.24400 Z31.00000 E0.18911 F2400.00000
G1 X145.98801 Y160.92000 Z31.00000 E0.45790 F2400.00000
G1 X145.58024 Y161.05248 Z31.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z31.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z31.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z31.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z31.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z31.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z31.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z31.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z31.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z31.00000 E0.62825 F2400.00000
G1 X147.95996 Y147.17984 Z31.00000 E0.16373 F2400.00000
G1 X145.58024 Y161.05248 Z31.00000 E0.46448 F2400.00000
G1 X145.98801 Y160.92000 Z31.00000 E0.00707 F2400.00000
; Layers: 155
G0 X145.98801 Y160.92000 Z31.20000 F2400.00000
G1 X160.02800 Y174.60600 Z31.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z31.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z31.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z31.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z31.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z31.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z31.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z31.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z31.20000 E0.64704 F2400.00000
G1 X148.32700 Y147.28300 Z31.20000 E0.19042 F2400.00000
G1 X145.98801 Y160.92000 Z31.20000 E0.45659 F2400.00000
G1 X145.58024 Y161.05248 Z31.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z31.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z31.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z31.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z31.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z31.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z31.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z31.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z31.20000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z31.20000 E0.62824 F2400.00000
G1 X147.95296 Y147.21883 Z31.20000 E0.16504 F2400.00000
G1 X145.58024 Y161.05248 Z31.20000 E0.46318 F2400.00000
G1 X145.98801 Y160.92000 Z31.20000 E0.00707 F2400.00000
; Layers: 156
G0 X145.98801 Y160.92000 Z31.40000 F2400.00000
G1 X160.02800 Y174.60600 Z31.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z31.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z31.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z31.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z31.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z31.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z31.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z31.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z31.40000 E0.64704 F2400.00000
G1 X148.32100 Y147.32201 Z31.40000 E0.19172 F2400.00000
G1 X145.98801 Y160.92000 Z31.40000 E0.45529 F2400.00000
G1 X145.58023 Y161.05248 Z31.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z31.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z31.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z31.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z31.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z31.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z31.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z31.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z31.40000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z31.40000 E0.62825 F2400.00000
G1 X147.94696 Y147.25785 Z31.40000 E0.16634 F2400.00000
G1 X145.58023 Y161.05248 Z31.40000 E0.46187 F2400.00000
G1 X145.98801 Y160.92000 Z31.40000 E0.00707 F2400.00000
; Layers: 157
G0 X145.98801 Y160.92000 Z31.60000 F2400.00000
G1 X160.02800 Y174.60600 Z31.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z31.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z31.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z31.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z31.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z31.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z31.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z31.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z31.60000 E0.64704 F2400.00000
G1 X148.31400 Y147.36099 Z31.60000 E0.19302 F2400.00000
G1 X145.98801 Y160.92000 Z31.60000 E0.45398 F2400.00000
G1 X145.58024 Y161.05248 Z31.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z31.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z31.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z31.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z31.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z31.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z31.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z31.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z31.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z31.60000 E0.62825 F2400.00000
G1 X147.93996 Y147.29683 Z31.60000 E0.16765 F2400.00000
G1 X145.58024 Y161.05248 Z31.60000 E0.46057 F2400.00000
G1 X145.98801 Y160.92000 Z31.60000 E0.00707 F2400.00000
; Layers: 158
G0 X145.98801 Y160.92000 Z31.80000 F2400.00000
G1 X160.02800 Y174.60600 Z31.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z31.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z31.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z31.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z31.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z31.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z31.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z31.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z31.80000 E0.64704 F2400.00000
G1 X148.30701 Y147.40100 Z31.80000 E0.19436 F2400.00000
G1 X145.98801 Y160.92000 Z31.80000 E0.45264 F2400.00000
G1 X145.58024 Y161.05248 Z31.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z31.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z31.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z31.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z31.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z31.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z31.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z31.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z31.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z31.80000 E0.62825 F2400.00000
G1 X147.93297 Y147.33683 Z31.80000 E0.16899 F2400.00000
G1 X145.58024 Y161.05248 Z31.80000 E0.45923 F2400.00000
G1 X145.98801 Y160.92000 Z31.80000 E0.00707 F2400.00000
; Layers: 159
G0 X145.98801 Y160.92000 Z32.00000 F2400.00000
G1 X160.02800 Y174.60600 Z32.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z32.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z32.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z32.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z32.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z32.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z32.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z32.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z32.00000 E0.64704 F2400.00000
G1 X148.30000 Y147.44000 Z32.00000 E0.19567 F2400.00000
G1 X145.98801 Y160.92000 Z32.00000 E0.45134 F2400.00000
G1 X145.58024 Y161.05249 Z32.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z32.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z32.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z32.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z32.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z32.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z32.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z32.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z32.00000 E0.62825 F2400.00000
G1 X148.79887 Y142.28977 Z32.00000 E0.62824 F2400.00000
G1 X147.92597 Y147.37583 Z32.00000 E0.17029 F2400.00000
G1 X145.58024 Y161.05249 Z32.00000 E0.45792 F2400.00000
G1 X145.98801 Y160.92000 Z32.00000 E0.00707 F2400.00000
; Layers: 160
G0 X145.98801 Y160.92000 Z32.20000 F2400.00000
G1 X160.02800 Y174.60600 Z32.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z32.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z32.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z32.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z32.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z32.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z32.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z32.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z32.20000 E0.64704 F2400.00000
G1 X148.29401 Y147.47900 Z32.20000 E0.19697 F2400.00000
G1 X145.98801 Y160.92000 Z32.20000 E0.45003 F2400.00000
G1 X145.58023 Y161.05248 Z32.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z32.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z32.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z32.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z32.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z32.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z32.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z32.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z32.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z32.20000 E0.62825 F2400.00000
G1 X147.91997 Y147.41484 Z32.20000 E0.17160 F2400.00000
G1 X145.58023 Y161.05248 Z32.20000 E0.45662 F2400.00000
G1 X145.98801 Y160.92000 Z32.20000 E0.00707 F2400.00000
; Layers: 161
G0 X145.98801 Y160.92000 Z32.40000 F2400.00000
G1 X160.02800 Y174.60600 Z32.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z32.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z32.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z32.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z32.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z32.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z32.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z32.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z32.40000 E0.64704 F2400.00000
G1 X148.28700 Y147.51801 Z32.40000 E0.19828 F2400.00000
G1 X145.98801 Y160.92000 Z32.40000 E0.44873 F2400.00000
G1 X145.58024 Y161.05248 Z32.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z32.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z32.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z32.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z32.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z32.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z32.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z32.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z32.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z32.40000 E0.62825 F2400.00000
G1 X147.91297 Y147.45384 Z32.40000 E0.17290 F2400.00000
G1 X145.58024 Y161.05248 Z32.40000 E0.45531 F2400.00000
G1 X145.98801 Y160.92000 Z32.40000 E0.00707 F2400.00000
; Layers: 162
G0 X145.98801 Y160.92000 Z32.60000 F2400.00000
G1 X160.02800 Y174.60600 Z32.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z32.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z32.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z32.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z32.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z32.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z32.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z32.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z32.60000 E0.64704 F2400.00000
G1 X148.28000 Y147.55800 Z32.60000 E0.19962 F2400.00000
G1 X145.98801 Y160.92000 Z32.60000 E0.44739 F2400.00000
G1 X145.58024 Y161.05248 Z32.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z32.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z32.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z32.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z32.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z32.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z32.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z32.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z32.60000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z32.60000 E0.62824 F2400.00000
G1 X147.90596 Y147.49383 Z32.60000 E0.17424 F2400.00000
G1 X145.58024 Y161.05248 Z32.60000 E0.45397 F2400.00000
G1 X145.98801 Y160.92000 Z32.60000 E0.00707 F2400.00000
; Layers: 163
G0 X145.98801 Y160.92000 Z32.80000 F2400.00000
G1 X160.02800 Y174.60600 Z32.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z32.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z32.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z32.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z32.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z32.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z32.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z32.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z32.80000 E0.64704 F2400.00000
G1 X148.27299 Y147.59700 Z32.80000 E0.20093 F2400.00000
G1 X145.98801 Y160.92000 Z32.80000 E0.44608 F2400.00000
G1 X145.58024 Y161.05249 Z32.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z32.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z32.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z32.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z32.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z32.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z32.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z32.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z32.80000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z32.80000 E0.62824 F2400.00000
G1 X147.89896 Y147.53283 Z32.80000 E0.17555 F2400.00000
G1 X145.58024 Y161.05249 Z32.80000 E0.45266 F2400.00000
G1 X145.98801 Y160.92000 Z32.80000 E0.00707 F2400.00000
; Layers: 164
G0 X145.98801 Y160.92000 Z33.00000 F2400.00000
G1 X160.02800 Y174.60600 Z33.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z33.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z33.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z33.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z33.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z33.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z33.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z33.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z33.00000 E0.64704 F2400.00000
G1 X148.26700 Y147.63600 Z33.00000 E0.20223 F2400.00000
G1 X145.98801 Y160.92000 Z33.00000 E0.44478 F2400.00000
G1 X145.58023 Y161.05248 Z33.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z33.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z33.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z33.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z33.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z33.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z33.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z33.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z33.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z33.00000 E0.62825 F2400.00000
G1 X147.89296 Y147.57184 Z33.00000 E0.17686 F2400.00000
G1 X145.58023 Y161.05248 Z33.00000 E0.45136 F2400.00000
G1 X145.98801 Y160.92000 Z33.00000 E0.00707 F2400.00000
; Layers: 165
G0 X145.98801 Y160.92000 Z33.20000 F2400.00000
G1 X160.02800 Y174.60600 Z33.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z33.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z33.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z33.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z33.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z33.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z33.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z33.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z33.20000 E0.64704 F2400.00000
G1 X148.25999 Y147.67599 Z33.20000 E0.20357 F2400.00000
G1 X145.98801 Y160.92000 Z33.20000 E0.44344 F2400.00000
G1 X145.58024 Y161.05248 Z33.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z33.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z33.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z33.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z33.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z33.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z33.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z33.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z33.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z33.20000 E0.62825 F2400.00000
G1 X147.88596 Y147.61183 Z33.20000 E0.17819 F2400.00000
G1 X145.58024 Y161.05248 Z33.20000 E0.45002 F2400.00000
G1 X145.98801 Y160.92000 Z33.20000 E0.00707 F2400.00000
; Layers: 166
G0 X145.98801 Y160.92000 Z33.40000 F2400.00000
G1 X160.02800 Y174.60600 Z33.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z33.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z33.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z33.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z33.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z33.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z33.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z33.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z33.40000 E0.64704 F2400.00000
G1 X148.25301 Y147.71500 Z33.40000 E0.20488 F2400.00000
G1 X145.98801 Y160.92000 Z33.40000 E0.44213 F2400.00000
G1 X145.58024 Y161.05248 Z33.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z33.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z33.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z33.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z33.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z33.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z33.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z33.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z33.40000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z33.40000 E0.62824 F2400.00000
G1 X147.87897 Y147.65083 Z33.40000 E0.17950 F2400.00000
G1 X145.58024 Y161.05248 Z33.40000 E0.44871 F2400.00000
G1 X145.98801 Y160.92000 Z33.40000 E0.00707 F2400.00000
; Layers: 167
G0 X145.98801 Y160.92000 Z33.60000 F2400.00000
G1 X160.02800 Y174.60600 Z33.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z33.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z33.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z33.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z33.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z33.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z33.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z33.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z33.60000 E0.64704 F2400.00000
G1 X148.24600 Y147.75400 Z33.60000 E0.20619 F2400.00000
G1 X145.98801 Y160.92000 Z33.60000 E0.44082 F2400.00000
G1 X145.58024 Y161.05249 Z33.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z33.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z33.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z33.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z33.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z33.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z33.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z33.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z33.60000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z33.60000 E0.62824 F2400.00000
G1 X147.87197 Y147.68982 Z33.60000 E0.18081 F2400.00000
G1 X145.58024 Y161.05249 Z33.60000 E0.44741 F2400.00000
G1 X145.98801 Y160.92000 Z33.60000 E0.00707 F2400.00000
; Layers: 168
G0 X145.98801 Y160.92000 Z33.80000 F2400.00000
G1 X160.02800 Y174.60600 Z33.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z33.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z33.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z33.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z33.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z33.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z33.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z33.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z33.80000 E0.64704 F2400.00000
G1 X148.24001 Y147.79300 Z33.80000 E0.20749 F2400.00000
G1 X145.98801 Y160.92000 Z33.80000 E0.43952 F2400.00000
G1 X145.58023 Y161.05248 Z33.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z33.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z33.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z33.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z33.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z33.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z33.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z33.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z33.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z33.80000 E0.62825 F2400.00000
G1 X147.86597 Y147.72884 Z33.80000 E0.18211 F2400.00000
G1 X145.58023 Y161.05248 Z33.80000 E0.44610 F2400.00000
G1 X145.98801 Y160.92000 Z33.80000 E0.00707 F2400.00000
; Layers: 169
G0 X145.98801 Y160.92000 Z34.00000 F2400.00000
G1 X160.02800 Y174.60600 Z34.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z34.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z34.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z34.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z34.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z34.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z34.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z34.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z34.00000 E0.64704 F2400.00000
G1 X148.23300 Y147.83299 Z34.00000 E0.20883 F2400.00000
G1 X145.98801 Y160.92000 Z34.00000 E0.43818 F2400.00000
G1 X145.58024 Y161.05248 Z34.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z34.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z34.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z34.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z34.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z34.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z34.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z34.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z34.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z34.00000 E0.62825 F2400.00000
G1 X147.85897 Y147.76883 Z34.00000 E0.18345 F2400.00000
G1 X145.58024 Y161.05248 Z34.00000 E0.44476 F2400.00000
G1 X145.98801 Y160.92000 Z34.00000 E0.00707 F2400.00000
; Layers: 170
G0 X145.98801 Y160.92000 Z34.20000 F2400.00000
G1 X160.02800 Y174.60600 Z34.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z34.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z34.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z34.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z34.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z34.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z34.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z34.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z34.20000 E0.64704 F2400.00000
G1 X148.22600 Y147.87199 Z34.20000 E0.21014 F2400.00000
G1 X145.98801 Y160.92000 Z34.20000 E0.43687 F2400.00000
G1 X145.58024 Y161.05248 Z34.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z34.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z34.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z34.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z34.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z34.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z34.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z34.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z34.20000 E0.62825 F2400.00000
G1 X148.79889 Y142.28976 Z34.20000 E0.62824 F2400.00000
G1 X147.85196 Y147.80782 Z34.20000 E0.18476 F2400.00000
G1 X145.58024 Y161.05248 Z34.20000 E0.44346 F2400.00000
G1 X145.98801 Y160.92000 Z34.20000 E0.00707 F2400.00000
; Layers: 171
G0 X145.98801 Y160.92000 Z34.40000 F2400.00000
G1 X160.02800 Y174.60600 Z34.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z34.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z34.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z34.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z34.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z34.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z34.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z34.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z34.40000 E0.64704 F2400.00000
G1 X148.22000 Y147.91100 Z34.40000 E0.21144 F2400.00000
G1 X145.98801 Y160.92000 Z34.40000 E0.43557 F2400.00000
G1 X145.58023 Y161.05248 Z34.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z34.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z34.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z34.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z34.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z34.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z34.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z34.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z34.40000 E0.62825 F2400.00000
G1 X148.79898 Y142.28971 Z34.40000 E0.62825 F2400.00000
G1 X147.84596 Y147.84684 Z34.40000 E0.18606 F2400.00000
G1 X145.58023 Y161.05248 Z34.40000 E0.44215 F2400.00000
G1 X145.98801 Y160.92000 Z34.40000 E0.00707 F2400.00000
; Layers: 172
G0 X145.98801 Y160.92000 Z34.60000 F2400.00000
G1 X160.02800 Y174.60600 Z34.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z34.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z34.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z34.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z34.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z34.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z34.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z34.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z34.60000 E0.64704 F2400.00000
G1 X148.21300 Y147.95000 Z34.60000 E0.21274 F2400.00000
G1 X145.98801 Y160.92000 Z34.60000 E0.43426 F2400.00000
G1 X145.58024 Y161.05248 Z34.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z34.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z34.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z34.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z34.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z34.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z34.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z34.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z34.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z34.60000 E0.62825 F2400.00000
G1 X147.83896 Y147.88583 Z34.60000 E0.18737 F2400.00000
G1 X145.58024 Y161.05248 Z34.60000 E0.44085 F2400.00000
G1 X145.98801 Y160.92000 Z34.60000 E0.00707 F2400.00000
; Layers: 173
G0 X145.98801 Y160.92000 Z34.80000 F2400.00000
G1 X160.02800 Y174.60600 Z34.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z34.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z34.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z34.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z34.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z34.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z34.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z34.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z34.80000 E0.64704 F2400.00000
G1 X148.20599 Y147.99001 Z34.80000 E0.21409 F2400.00000
G1 X145.98801 Y160.92000 Z34.80000 E0.43292 F2400.00000
G1 X145.58024 Y161.05248 Z34.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z34.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z34.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z34.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z34.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z34.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z34.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z34.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z34.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z34.80000 E0.62825 F2400.00000
G1 X147.83196 Y147.92584 Z34.80000 E0.18871 F2400.00000
G1 X145.58024 Y161.05248 Z34.80000 E0.43951 F2400.00000
G1 X145.98801 Y160.92000 Z34.80000 E0.00707 F2400.00000
; Layers: 174
G0 X145.98801 Y160.92000 Z35.00000 F2400.00000
G1 X160.02800 Y174.60600 Z35.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z35.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z35.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z35.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z35.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z35.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z35.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z35.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z35.00000 E0.64704 F2400.00000
G1 X148.19901 Y148.02901 Z35.00000 E0.21539 F2400.00000
G1 X145.98801 Y160.92000 Z35.00000 E0.43161 F2400.00000
G1 X145.58024 Y161.05249 Z35.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z35.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z35.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z35.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z35.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z35.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z35.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z35.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z35.00000 E0.62825 F2400.00000
G1 X148.79889 Y142.28977 Z35.00000 E0.62824 F2400.00000
G1 X147.82497 Y147.96484 Z35.00000 E0.19002 F2400.00000
G1 X145.58024 Y161.05249 Z35.00000 E0.43820 F2400.00000
G1 X145.98801 Y160.92000 Z35.00000 E0.00707 F2400.00000
; Layers: 175
G0 X145.98801 Y160.92000 Z35.20000 F2400.00000
G1 X160.02800 Y174.60600 Z35.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z35.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z35.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z35.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z35.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z35.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z35.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z35.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z35.20000 E0.64704 F2400.00000
G1 X148.19299 Y148.06799 Z35.20000 E0.21669 F2400.00000
G1 X145.98801 Y160.92000 Z35.20000 E0.43031 F2400.00000
G1 X145.58023 Y161.05248 Z35.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z35.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z35.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z35.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z35.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z35.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z35.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z35.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z35.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z35.20000 E0.62825 F2400.00000
G1 X147.81896 Y148.00383 Z35.20000 E0.19132 F2400.00000
G1 X145.58023 Y161.05248 Z35.20000 E0.43690 F2400.00000
G1 X145.98801 Y160.92000 Z35.20000 E0.00707 F2400.00000
; Layers: 176
G0 X145.98801 Y160.92000 Z35.40000 F2400.00000
G1 X160.02800 Y174.60600 Z35.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z35.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z35.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z35.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z35.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z35.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z35.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z35.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z35.40000 E0.64704 F2400.00000
G1 X148.18600 Y148.10699 Z35.40000 E0.21800 F2400.00000
G1 X145.98801 Y160.92000 Z35.40000 E0.42901 F2400.00000
G1 X145.58024 Y161.05248 Z35.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z35.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z35.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z35.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z35.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z35.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z35.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z35.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z35.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z35.40000 E0.62825 F2400.00000
G1 X147.81197 Y148.04283 Z35.40000 E0.19263 F2400.00000
G1 X145.58024 Y161.05248 Z35.40000 E0.43559 F2400.00000
G1 X145.98801 Y160.92000 Z35.40000 E0.00707 F2400.00000
; Layers: 177
G0 X145.98801 Y160.92000 Z35.60000 F2400.00000
G1 X160.02800 Y174.60600 Z35.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z35.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z35.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z35.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z35.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z35.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z35.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z35.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z35.60000 E0.64704 F2400.00000
G1 X148.17900 Y148.14700 Z35.60000 E0.21934 F2400.00000
G1 X145.98801 Y160.92000 Z35.60000 E0.42767 F2400.00000
G1 X145.58024 Y161.05248 Z35.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z35.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z35.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z35.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z35.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z35.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z35.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z35.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z35.60000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z35.60000 E0.62825 F2400.00000
G1 X147.80497 Y148.08284 Z35.60000 E0.19397 F2400.00000
G1 X145.58024 Y161.05248 Z35.60000 E0.43425 F2400.00000
G1 X145.98801 Y160.92000 Z35.60000 E0.00707 F2400.00000
; Layers: 178
G0 X145.98801 Y160.92000 Z35.80000 F2400.00000
G1 X160.02800 Y174.60600 Z35.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z35.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z35.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z35.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z35.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z35.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z35.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z35.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z35.80000 E0.64704 F2400.00000
G1 X148.17200 Y148.18600 Z35.80000 E0.22065 F2400.00000
G1 X145.98801 Y160.92000 Z35.80000 E0.42636 F2400.00000
G1 X145.58024 Y161.05249 Z35.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z35.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z35.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z35.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z35.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z35.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z35.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z35.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z35.80000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z35.80000 E0.62824 F2400.00000
G1 X147.79796 Y148.12183 Z35.80000 E0.19527 F2400.00000
G1 X145.58024 Y161.05249 Z35.80000 E0.43294 F2400.00000
G1 X145.98801 Y160.92000 Z35.80000 E0.00707 F2400.00000
; Layers: 179
G0 X145.98801 Y160.92000 Z36.00000 F2400.00000
G1 X160.02800 Y174.60600 Z36.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z36.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z36.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z36.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z36.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z36.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z36.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z36.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z36.00000 E0.64704 F2400.00000
G1 X148.16600 Y148.22501 Z36.00000 E0.22195 F2400.00000
G1 X145.98801 Y160.92000 Z36.00000 E0.42506 F2400.00000
G1 X145.58023 Y161.05248 Z36.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z36.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z36.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z36.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z36.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z36.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z36.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z36.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z36.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28972 Z36.00000 E0.62825 F2400.00000
G1 X147.79196 Y148.16084 Z36.00000 E0.19658 F2400.00000
G1 X145.58023 Y161.05248 Z36.00000 E0.43164 F2400.00000
G1 X145.98801 Y160.92000 Z36.00000 E0.00707 F2400.00000
; Layers: 180
G0 X145.98801 Y160.92000 Z36.20000 F2400.00000
G1 X160.02800 Y174.60600 Z36.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z36.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z36.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z36.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z36.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z36.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z36.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z36.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z36.20000 E0.64704 F2400.00000
G1 X148.15900 Y148.26500 Z36.20000 E0.22329 F2400.00000
G1 X145.98801 Y160.92000 Z36.20000 E0.42372 F2400.00000
G1 X145.58024 Y161.05248 Z36.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z36.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z36.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z36.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z36.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z36.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z36.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z36.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z36.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z36.20000 E0.62825 F2400.00000
G1 X147.78496 Y148.20084 Z36.20000 E0.19792 F2400.00000
G1 X145.58024 Y161.05248 Z36.20000 E0.43030 F2400.00000
G1 X145.98801 Y160.92000 Z36.20000 E0.00707 F2400.00000
; Layers: 181
G0 X145.98801 Y160.92000 Z36.40000 F2400.00000
G1 X160.02800 Y174.60600 Z36.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z36.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z36.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z36.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z36.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z36.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z36.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z36.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z36.40000 E0.64704 F2400.00000
G1 X148.15199 Y148.30400 Z36.40000 E0.22460 F2400.00000
G1 X145.98801 Y160.92000 Z36.40000 E0.42241 F2400.00000
G1 X145.58024 Y161.05248 Z36.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z36.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z36.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z36.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z36.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z36.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z36.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z36.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z36.40000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z36.40000 E0.62824 F2400.00000
G1 X147.77796 Y148.23983 Z36.40000 E0.19922 F2400.00000
G1 X145.58024 Y161.05248 Z36.40000 E0.42899 F2400.00000
G1 X145.98801 Y160.92000 Z36.40000 E0.00707 F2400.00000
; Layers: 182
G0 X145.98801 Y160.92000 Z36.60000 F2400.00000
G1 X160.02800 Y174.60600 Z36.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z36.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z36.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z36.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z36.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z36.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z36.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z36.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z36.60000 E0.64704 F2400.00000
G1 X148.14500 Y148.34300 Z36.60000 E0.22591 F2400.00000
G1 X145.98801 Y160.92000 Z36.60000 E0.42110 F2400.00000
G1 X145.58024 Y161.05249 Z36.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z36.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z36.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z36.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z36.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z36.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z36.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z36.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z36.60000 E0.62825 F2400.00000
G1 X148.79887 Y142.28977 Z36.60000 E0.62824 F2400.00000
G1 X147.77097 Y148.27883 Z36.60000 E0.20053 F2400.00000
G1 X145.58024 Y161.05249 Z36.60000 E0.42769 F2400.00000
G1 X145.98801 Y160.92000 Z36.60000 E0.00707 F2400.00000
; Layers: 183
G0 X145.98801 Y160.92000 Z36.80000 F2400.00000
G1 X160.02800 Y174.60600 Z36.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z36.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z36.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z36.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z36.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z36.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z36.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z36.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z36.80000 E0.64704 F2400.00000
G1 X148.13901 Y148.38200 Z36.80000 E0.22721 F2400.00000
G1 X145.98801 Y160.92000 Z36.80000 E0.41980 F2400.00000
G1 X145.58023 Y161.05248 Z36.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z36.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z36.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z36.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z36.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z36.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z36.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z36.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z36.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z36.80000 E0.62825 F2400.00000
G1 X147.76497 Y148.31784 Z36.80000 E0.20183 F2400.00000
G1 X145.58023 Y161.05248 Z36.80000 E0.42638 F2400.00000
G1 X145.98801 Y160.92000 Z36.80000 E0.00707 F2400.00000
; Layers: 184
G0 X145.98801 Y160.92000 Z37.00000 F2400.00000
G1 X160.02800 Y174.60600 Z37.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z37.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z37.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z37.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z37.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z37.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z37.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z37.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z37.00000 E0.64704 F2400.00000
G1 X148.13200 Y148.42200 Z37.00000 E0.22855 F2400.00000
G1 X145.98801 Y160.92000 Z37.00000 E0.41846 F2400.00000
G1 X145.58024 Y161.05248 Z37.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z37.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z37.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z37.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z37.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z37.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z37.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z37.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z37.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z37.00000 E0.62825 F2400.00000
G1 X147.75797 Y148.35783 Z37.00000 E0.20317 F2400.00000
G1 X145.58024 Y161.05248 Z37.00000 E0.42504 F2400.00000
G1 X145.98801 Y160.92000 Z37.00000 E0.00707 F2400.00000
; Layers: 185
G0 X145.98801 Y160.92000 Z37.20000 F2400.00000
G1 X160.02800 Y174.60600 Z37.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z37.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z37.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z37.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z37.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z37.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z37.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z37.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z37.20000 E0.64704 F2400.00000
G1 X148.12500 Y148.46100 Z37.20000 E0.22986 F2400.00000
G1 X145.98801 Y160.92000 Z37.20000 E0.41715 F2400.00000
G1 X145.58024 Y161.05248 Z37.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z37.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z37.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z37.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z37.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z37.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z37.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z37.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z37.20000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z37.20000 E0.62824 F2400.00000
G1 X147.75096 Y148.39683 Z37.20000 E0.20448 F2400.00000
G1 X145.58024 Y161.05248 Z37.20000 E0.42374 F2400.00000
G1 X145.98801 Y160.92000 Z37.20000 E0.00707 F2400.00000
; Layers: 186
G0 X145.98801 Y160.92000 Z37.40000 F2400.00000
G1 X160.02800 Y174.60600 Z37.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z37.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z37.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z37.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z37.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z37.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z37.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z37.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z37.40000 E0.64704 F2400.00000
G1 X148.11800 Y148.50000 Z37.40000 E0.23116 F2400.00000
G1 X145.98801 Y160.92000 Z37.40000 E0.41584 F2400.00000
G1 X145.58024 Y161.05249 Z37.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z37.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z37.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z37.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z37.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z37.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z37.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z37.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z37.40000 E0.62825 F2400.00000
G1 X148.79886 Y142.28978 Z37.40000 E0.62824 F2400.00000
G1 X147.74396 Y148.43583 Z37.40000 E0.20579 F2400.00000
G1 X145.58024 Y161.05249 Z37.40000 E0.42243 F2400.00000
G1 X145.98801 Y160.92000 Z37.40000 E0.00707 F2400.00000
; Layers: 187
G0 X145.98801 Y160.92000 Z37.60000 F2400.00000
G1 X160.02800 Y174.60600 Z37.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z37.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z37.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z37.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z37.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z37.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z37.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z37.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z37.60000 E0.64704 F2400.00000
G1 X148.11200 Y148.53900 Z37.60000 E0.23247 F2400.00000
G1 X145.98801 Y160.92000 Z37.60000 E0.41454 F2400.00000
G1 X145.58024 Y161.05248 Z37.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z37.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z37.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z37.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z37.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z37.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z37.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z37.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z37.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z37.60000 E0.62825 F2400.00000
G1 X147.73796 Y148.47484 Z37.60000 E0.20709 F2400.00000
G1 X145.58024 Y161.05248 Z37.60000 E0.42113 F2400.00000
G1 X145.98801 Y160.92000 Z37.60000 E0.00707 F2400.00000
; Layers: 188
G0 X145.98801 Y160.92000 Z37.80000 F2400.00000
G1 X160.02800 Y174.60600 Z37.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z37.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z37.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z37.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z37.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z37.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z37.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z37.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z37.80000 E0.64704 F2400.00000
G1 X148.10500 Y148.57899 Z37.80000 E0.23381 F2400.00000
G1 X145.98801 Y160.92000 Z37.80000 E0.41320 F2400.00000
G1 X145.58024 Y161.05248 Z37.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z37.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z37.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z37.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z37.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z37.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z37.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z37.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z37.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z37.80000 E0.62825 F2400.00000
G1 X147.73096 Y148.51483 Z37.80000 E0.20843 F2400.00000
G1 X145.58024 Y161.05248 Z37.80000 E0.41979 F2400.00000
G1 X145.98801 Y160.92000 Z37.80000 E0.00707 F2400.00000
; Layers: 189
G0 X145.98801 Y160.92000 Z38.00000 F2400.00000
G1 X160.02800 Y174.60600 Z38.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z38.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z38.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z38.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z38.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z38.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z38.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z38.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z38.00000 E0.64704 F2400.00000
G1 X148.09801 Y148.61800 Z38.00000 E0.23511 F2400.00000
G1 X145.98801 Y160.92000 Z38.00000 E0.41189 F2400.00000
G1 X145.58024 Y161.05249 Z38.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z38.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z38.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z38.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z38.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z38.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z38.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z38.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z38.00000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z38.00000 E0.62824 F2400.00000
G1 X147.72397 Y148.55383 Z38.00000 E0.20974 F2400.00000
G1 X145.58024 Y161.05249 Z38.00000 E0.41848 F2400.00000
G1 X145.98801 Y160.92000 Z38.00000 E0.00707 F2400.00000
; Layers: 190
G0 X145.98801 Y160.92000 Z38.20000 F2400.00000
G1 X160.02800 Y174.60600 Z38.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z38.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z38.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z38.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z38.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z38.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z38.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z38.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z38.20000 E0.64704 F2400.00000
G1 X148.09200 Y148.65700 Z38.20000 E0.23642 F2400.00000
G1 X145.98801 Y160.92000 Z38.20000 E0.41059 F2400.00000
G1 X145.58023 Y161.05248 Z38.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z38.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z38.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z38.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z38.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z38.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z38.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z38.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z38.20000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z38.20000 E0.62825 F2400.00000
G1 X147.71796 Y148.59284 Z38.20000 E0.21104 F2400.00000
G1 X145.58023 Y161.05248 Z38.20000 E0.41718 F2400.00000
G1 X145.98801 Y160.92000 Z38.20000 E0.00707 F2400.00000
; Layers: 191
G0 X145.98801 Y160.92000 Z38.40000 F2400.00000
G1 X160.02800 Y174.60600 Z38.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z38.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z38.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z38.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z38.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z38.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z38.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z38.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z38.40000 E0.64704 F2400.00000
G1 X148.08501 Y148.69701 Z38.40000 E0.23776 F2400.00000
G1 X145.98801 Y160.92000 Z38.40000 E0.40925 F2400.00000
G1 X145.58023 Y161.05248 Z38.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z38.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z38.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z38.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z38.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z38.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z38.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z38.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z38.40000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z38.40000 E0.62825 F2400.00000
G1 X147.71097 Y148.63284 Z38.40000 E0.21238 F2400.00000
G1 X145.58023 Y161.05248 Z38.40000 E0.41584 F2400.00000
G1 X145.98801 Y160.92000 Z38.40000 E0.00707 F2400.00000
; Layers: 192
G0 X145.98801 Y160.92000 Z38.60000 F2400.00000
G1 X160.02800 Y174.60600 Z38.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z38.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z38.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z38.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z38.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z38.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z38.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z38.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z38.60000 E0.64704 F2400.00000
G1 X148.07800 Y148.73599 Z38.60000 E0.23906 F2400.00000
G1 X145.98801 Y160.92000 Z38.60000 E0.40794 F2400.00000
G1 X145.58024 Y161.05248 Z38.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z38.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z38.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z38.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z38.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z38.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z38.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z38.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z38.60000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z38.60000 E0.62825 F2400.00000
G1 X147.70397 Y148.67183 Z38.60000 E0.21369 F2400.00000
G1 X145.58024 Y161.05248 Z38.60000 E0.41453 F2400.00000
G1 X145.98801 Y160.92000 Z38.60000 E0.00707 F2400.00000
; Layers: 193
G0 X145.98801 Y160.92000 Z38.80000 F2400.00000
G1 X160.02800 Y174.60600 Z38.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z38.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z38.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z38.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z38.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z38.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z38.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z38.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z38.80000 E0.64704 F2400.00000
G1 X148.07100 Y148.77499 Z38.80000 E0.24037 F2400.00000
G1 X145.98801 Y160.92000 Z38.80000 E0.40664 F2400.00000
G1 X145.58024 Y161.05249 Z38.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z38.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z38.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z38.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z38.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z38.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z38.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z38.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z38.80000 E0.62825 F2400.00000
G1 X148.79889 Y142.28977 Z38.80000 E0.62824 F2400.00000
G1 X147.69696 Y148.71082 Z38.80000 E0.21499 F2400.00000
G1 X145.58024 Y161.05249 Z38.80000 E0.41322 F2400.00000
G1 X145.98801 Y160.92000 Z38.80000 E0.00707 F2400.00000
; Layers: 194
G0 X145.98801 Y160.92000 Z39.00000 F2400.00000
G1 X160.02800 Y174.60600 Z39.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z39.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z39.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z39.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z39.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z39.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z39.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z39.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z39.00000 E0.64704 F2400.00000
G1 X148.06500 Y148.81400 Z39.00000 E0.24167 F2400.00000
G1 X145.98801 Y160.92000 Z39.00000 E0.40534 F2400.00000
G1 X145.58023 Y161.05248 Z39.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z39.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z39.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z39.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z39.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z39.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z39.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z39.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z39.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z39.00000 E0.62825 F2400.00000
G1 X147.69097 Y148.74983 Z39.00000 E0.21630 F2400.00000
G1 X145.58023 Y161.05248 Z39.00000 E0.41192 F2400.00000
G1 X145.98801 Y160.92000 Z39.00000 E0.00707 F2400.00000
; Layers: 195
G0 X145.98801 Y160.92000 Z39.20000 F2400.00000
G1 X160.02800 Y174.60600 Z39.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z39.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z39.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z39.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z39.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z39.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z39.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z39.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z39.20000 E0.64704 F2400.00000
G1 X148.05800 Y148.85400 Z39.20000 E0.24301 F2400.00000
G1 X145.98801 Y160.92000 Z39.20000 E0.40399 F2400.00000
G1 X145.58023 Y161.05248 Z39.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z39.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z39.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z39.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z39.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z39.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z39.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z39.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z39.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z39.20000 E0.62825 F2400.00000
G1 X147.68396 Y148.78984 Z39.20000 E0.21764 F2400.00000
G1 X145.58023 Y161.05248 Z39.20000 E0.41058 F2400.00000
G1 X145.98801 Y160.92000 Z39.20000 E0.00707 F2400.00000
; Layers: 196
G0 X145.98801 Y160.92000 Z39.40000 F2400.00000
G1 X160.02800 Y174.60600 Z39.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z39.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z39.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z39.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z39.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z39.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z39.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z39.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z39.40000 E0.64704 F2400.00000
G1 X148.05099 Y148.89301 Z39.40000 E0.24432 F2400.00000
G1 X145.98801 Y160.92000 Z39.40000 E0.40269 F2400.00000
G1 X145.58024 Y161.05248 Z39.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z39.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z39.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z39.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z39.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z39.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z39.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z39.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z39.40000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z39.40000 E0.62825 F2400.00000
G1 X147.67696 Y148.82884 Z39.40000 E0.21894 F2400.00000
G1 X145.58024 Y161.05248 Z39.40000 E0.40927 F2400.00000
G1 X145.98801 Y160.92000 Z39.40000 E0.00707 F2400.00000
; Layers: 197
G0 X145.98801 Y160.92000 Z39.60000 F2400.00000
G1 X160.02800 Y174.60600 Z39.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z39.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z39.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z39.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z39.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z39.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z39.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z39.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z39.60000 E0.64704 F2400.00000
G1 X148.04401 Y148.93201 Z39.60000 E0.24563 F2400.00000
G1 X145.98801 Y160.92000 Z39.60000 E0.40138 F2400.00000
G1 X145.58024 Y161.05249 Z39.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z39.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z39.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z39.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z39.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z39.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z39.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z39.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z39.60000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z39.60000 E0.62824 F2400.00000
G1 X147.66997 Y148.86784 Z39.60000 E0.22025 F2400.00000
G1 X145.58024 Y161.05249 Z39.60000 E0.40796 F2400.00000
G1 X145.98801 Y160.92000 Z39.60000 E0.00707 F2400.00000
; Layers: 198
G0 X145.98801 Y160.92000 Z39.80000 F2400.00000
G1 X160.02800 Y174.60600 Z39.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z39.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z39.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z39.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z39.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z39.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z39.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z39.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z39.80000 E0.64704 F2400.00000
G1 X148.03799 Y148.97099 Z39.80000 E0.24693 F2400.00000
G1 X145.98801 Y160.92000 Z39.80000 E0.40008 F2400.00000
G1 X145.58023 Y161.05248 Z39.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z39.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z39.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z39.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z39.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z39.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z39.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z39.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z39.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z39.80000 E0.62825 F2400.00000
G1 X147.66396 Y148.90683 Z39.80000 E0.22155 F2400.00000
G1 X145.58023 Y161.05248 Z39.80000 E0.40666 F2400.00000
G1 X145.98801 Y160.92000 Z39.80000 E0.00707 F2400.00000
; Layers: 199
G0 X145.98801 Y160.92000 Z40.00000 F2400.00000
G1 X160.02800 Y174.60600 Z40.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z40.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z40.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z40.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z40.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z40.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z40.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z40.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z40.00000 E0.64704 F2400.00000
G1 X148.03101 Y149.01100 Z40.00000 E0.24827 F2400.00000
G1 X145.98801 Y160.92000 Z40.00000 E0.39874 F2400.00000
G1 X145.58024 Y161.05248 Z40.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z40.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z40.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z40.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z40.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z40.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z40.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z40.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z40.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z40.00000 E0.62825 F2400.00000
G1 X147.65697 Y148.94684 Z40.00000 E0.22289 F2400.00000
G1 X145.58024 Y161.05248 Z40.00000 E0.40532 F2400.00000
G1 X145.98801 Y160.92000 Z40.00000 E0.00707 F2400.00000
; Layers: 200
G0 X145.98801 Y160.92000 Z40.20000 F2400.00000
G1 X160.02800 Y174.60600 Z40.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z40.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z40.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z40.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z40.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z40.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z40.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z40.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z40.20000 E0.64704 F2400.00000
G1 X148.02400 Y149.05000 Z40.20000 E0.24958 F2400.00000
G1 X145.98801 Y160.92000 Z40.20000 E0.39743 F2400.00000
G1 X145.58024 Y161.05248 Z40.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z40.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z40.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z40.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z40.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z40.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z40.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z40.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z40.20000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z40.20000 E0.62824 F2400.00000
G1 X147.64997 Y148.98584 Z40.20000 E0.22420 F2400.00000
G1 X145.58024 Y161.05248 Z40.20000 E0.40401 F2400.00000
G1 X145.98801 Y160.92000 Z40.20000 E0.00707 F2400.00000
; Layers: 201
G0 X145.98801 Y160.92000 Z40.40000 F2400.00000
G1 X160.02800 Y174.60600 Z40.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z40.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z40.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z40.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z40.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z40.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z40.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z40.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z40.40000 E0.64704 F2400.00000
G1 X148.01700 Y149.08900 Z40.40000 E0.25088 F2400.00000
G1 X145.98801 Y160.92000 Z40.40000 E0.39612 F2400.00000
G1 X145.58024 Y161.05249 Z40.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z40.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z40.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z40.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z40.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z40.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z40.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z40.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z40.40000 E0.62825 F2400.00000
G1 X148.79887 Y142.28977 Z40.40000 E0.62824 F2400.00000
G1 X147.64296 Y149.02483 Z40.40000 E0.22551 F2400.00000
G1 X145.58024 Y161.05249 Z40.40000 E0.40271 F2400.00000
G1 X145.98801 Y160.92000 Z40.40000 E0.00707 F2400.00000
; Layers: 202
G0 X145.98801 Y160.92000 Z40.60000 F2400.00000
G1 X160.02800 Y174.60600 Z40.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z40.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z40.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z40.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z40.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z40.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z40.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z40.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z40.60000 E0.64704 F2400.00000
G1 X148.01100 Y149.12900 Z40.60000 E0.25222 F2400.00000
G1 X145.98801 Y160.92000 Z40.60000 E0.39479 F2400.00000
G1 X145.58023 Y161.05248 Z40.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z40.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z40.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z40.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z40.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z40.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z40.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z40.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z40.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z40.60000 E0.62825 F2400.00000
G1 X147.63696 Y149.06484 Z40.60000 E0.22684 F2400.00000
G1 X145.58023 Y161.05248 Z40.60000 E0.40137 F2400.00000
G1 X145.98801 Y160.92000 Z40.60000 E0.00707 F2400.00000
; Layers: 203
G0 X145.98801 Y160.92000 Z40.80000 F2400.00000
G1 X160.02800 Y174.60600 Z40.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z40.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z40.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z40.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z40.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z40.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z40.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z40.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z40.80000 E0.64704 F2400.00000
G1 X148.00400 Y149.16800 Z40.80000 E0.25353 F2400.00000
G1 X145.98801 Y160.92000 Z40.80000 E0.39348 F2400.00000
G1 X145.58024 Y161.05248 Z40.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z40.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z40.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z40.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z40.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z40.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z40.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z40.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z40.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z40.80000 E0.62825 F2400.00000
G1 X147.62996 Y149.10383 Z40.80000 E0.22815 F2400.00000
G1 X145.58024 Y161.05248 Z40.80000 E0.40006 F2400.00000
G1 X145.98801 Y160.92000 Z40.80000 E0.00707 F2400.00000
; Layers: 204
G0 X145.98801 Y160.92000 Z41.00000 F2400.00000
G1 X160.02800 Y174.60600 Z41.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z41.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z41.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z41.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z41.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z41.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z41.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z41.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z41.00000 E0.64704 F2400.00000
G1 X147.99699 Y149.20700 Z41.00000 E0.25483 F2400.00000
G1 X145.98801 Y160.92000 Z41.00000 E0.39217 F2400.00000
G1 X145.58024 Y161.05249 Z41.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z41.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z41.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z41.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z41.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z41.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z41.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z41.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z41.00000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z41.00000 E0.62824 F2400.00000
G1 X147.62296 Y149.14283 Z41.00000 E0.22946 F2400.00000
G1 X145.58024 Y161.05249 Z41.00000 E0.39876 F2400.00000
G1 X145.98801 Y160.92000 Z41.00000 E0.00707 F2400.00000
; Layers: 205
G0 X145.98801 Y160.92000 Z41.20000 F2400.00000
G1 X160.02800 Y174.60600 Z41.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z41.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z41.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z41.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z41.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z41.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z41.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z41.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z41.20000 E0.64704 F2400.00000
G1 X147.99100 Y149.24600 Z41.20000 E0.25614 F2400.00000
G1 X145.98801 Y160.92000 Z41.20000 E0.39087 F2400.00000
G1 X145.58023 Y161.05248 Z41.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z41.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z41.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z41.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z41.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z41.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z41.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z41.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z41.20000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z41.20000 E0.62825 F2400.00000
G1 X147.61696 Y149.18184 Z41.20000 E0.23076 F2400.00000
G1 X145.58023 Y161.05248 Z41.20000 E0.39746 F2400.00000
G1 X145.98801 Y160.92000 Z41.20000 E0.00707 F2400.00000
; Layers: 206
G0 X145.98801 Y160.92000 Z41.40000 F2400.00000
G1 X160.02800 Y174.60600 Z41.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z41.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z41.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z41.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z41.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z41.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z41.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z41.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z41.40000 E0.64704 F2400.00000
G1 X147.98399 Y149.28600 Z41.40000 E0.25748 F2400.00000
G1 X145.98801 Y160.92000 Z41.40000 E0.38953 F2400.00000
G1 X145.58023 Y161.05248 Z41.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z41.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z41.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z41.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z41.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z41.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z41.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z41.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z41.40000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z41.40000 E0.62825 F2400.00000
G1 X147.60996 Y149.22183 Z41.40000 E0.23210 F2400.00000
G1 X145.58023 Y161.05248 Z41.40000 E0.39612 F2400.00000
G1 X145.98801 Y160.92000 Z41.40000 E0.00707 F2400.00000
; Layers: 207
G0 X145.98801 Y160.92000 Z41.60000 F2400.00000
G1 X160.02800 Y174.60600 Z41.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z41.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z41.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z41.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z41.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z41.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z41.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z41.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z41.60000 E0.64704 F2400.00000
G1 X147.97701 Y149.32500 Z41.60000 E0.25878 F2400.00000
G1 X145.98801 Y160.92000 Z41.60000 E0.38822 F2400.00000
G1 X145.58024 Y161.05248 Z41.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z41.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z41.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z41.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z41.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z41.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z41.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z41.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z41.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z41.60000 E0.62825 F2400.00000
G1 X147.60297 Y149.26083 Z41.60000 E0.23341 F2400.00000
G1 X145.58024 Y161.05248 Z41.60000 E0.39481 F2400.00000
G1 X145.98801 Y160.92000 Z41.60000 E0.00707 F2400.00000
; Layers: 208
G0 X145.98801 Y160.92000 Z41.80000 F2400.00000
G1 X160.02800 Y174.60600 Z41.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z41.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z41.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z41.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z41.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z41.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z41.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z41.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z41.80000 E0.64704 F2400.00000
G1 X147.97000 Y149.36400 Z41.80000 E0.26009 F2400.00000
G1 X145.98801 Y160.92000 Z41.80000 E0.38692 F2400.00000
G1 X145.58024 Y161.05249 Z41.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z41.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z41.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z41.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z41.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z41.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z41.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z41.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z41.80000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z41.80000 E0.62824 F2400.00000
G1 X147.59597 Y149.29983 Z41.80000 E0.23471 F2400.00000
G1 X145.58024 Y161.05249 Z41.80000 E0.39350 F2400.00000
G1 X145.98801 Y160.92000 Z41.80000 E0.00707 F2400.00000
; Layers: 209
G0 X145.98801 Y160.92000 Z42.00000 F2400.00000
G1 X160.02800 Y174.60600 Z42.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z42.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z42.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z42.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z42.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z42.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z42.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z42.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z42.00000 E0.64704 F2400.00000
G1 X147.96400 Y149.40300 Z42.00000 E0.26139 F2400.00000
G1 X145.98801 Y160.92000 Z42.00000 E0.38561 F2400.00000
G1 X145.58023 Y161.05248 Z42.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z42.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z42.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z42.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z42.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z42.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z42.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z42.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z42.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z42.00000 E0.62825 F2400.00000
G1 X147.58997 Y149.33884 Z42.00000 E0.23602 F2400.00000
G1 X145.58023 Y161.05248 Z42.00000 E0.39220 F2400.00000
G1 X145.98801 Y160.92000 Z42.00000 E0.00707 F2400.00000
; Layers: 210
G0 X145.98801 Y160.92000 Z42.20000 F2400.00000
G1 X160.02800 Y174.60600 Z42.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z42.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z42.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z42.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z42.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z42.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z42.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z42.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z42.20000 E0.64704 F2400.00000
G1 X147.95700 Y149.44299 Z42.20000 E0.26273 F2400.00000
G1 X145.98801 Y160.92000 Z42.20000 E0.38427 F2400.00000
G1 X145.58023 Y161.05248 Z42.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z42.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z42.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z42.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z42.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z42.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z42.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z42.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z42.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z42.20000 E0.62825 F2400.00000
G1 X147.58296 Y149.37883 Z42.20000 E0.23736 F2400.00000
G1 X145.58023 Y161.05248 Z42.20000 E0.39086 F2400.00000
G1 X145.98801 Y160.92000 Z42.20000 E0.00707 F2400.00000
; Layers: 211
G0 X145.98801 Y160.92000 Z42.40000 F2400.00000
G1 X160.02800 Y174.60600 Z42.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z42.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z42.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z42.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z42.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z42.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z42.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z42.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z42.40000 E0.64704 F2400.00000
G1 X147.95000 Y149.48199 Z42.40000 E0.26404 F2400.00000
G1 X145.98801 Y160.92000 Z42.40000 E0.38297 F2400.00000
G1 X145.58024 Y161.05248 Z42.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z42.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z42.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z42.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z42.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z42.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z42.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z42.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z42.40000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z42.40000 E0.62825 F2400.00000
G1 X147.57596 Y149.41783 Z42.40000 E0.23866 F2400.00000
G1 X145.58024 Y161.05248 Z42.40000 E0.38955 F2400.00000
G1 X145.98801 Y160.92000 Z42.40000 E0.00707 F2400.00000
; Layers: 212
G0 X145.98801 Y160.92000 Z42.60000 F2400.00000
G1 X160.02800 Y174.60600 Z42.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z42.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z42.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z42.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z42.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z42.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z42.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z42.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z42.60000 E0.64704 F2400.00000
G1 X147.94299 Y149.52100 Z42.60000 E0.26535 F2400.00000
G1 X145.98801 Y160.92000 Z42.60000 E0.38166 F2400.00000
G1 X145.58024 Y161.05249 Z42.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z42.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z42.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z42.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z42.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z42.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z42.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z42.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z42.60000 E0.62825 F2400.00000
G1 X148.79889 Y142.28976 Z42.60000 E0.62824 F2400.00000
G1 X147.56896 Y149.45683 Z42.60000 E0.23997 F2400.00000
G1 X145.58024 Y161.05249 Z42.60000 E0.38824 F2400.00000
G1 X145.98801 Y160.92000 Z42.60000 E0.00707 F2400.00000
; Layers: 213
G0 X145.98801 Y160.92000 Z42.80000 F2400.00000
G1 X160.02800 Y174.60600 Z42.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z42.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z42.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z42.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z42.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z42.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z42.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z42.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z42.80000 E0.64704 F2400.00000
G1 X147.93700 Y149.56100 Z42.80000 E0.26668 F2400.00000
G1 X145.98801 Y160.92000 Z42.80000 E0.38032 F2400.00000
G1 X145.58023 Y161.05247 Z42.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z42.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z42.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z42.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z42.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z42.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z42.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z42.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z42.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z42.80000 E0.62825 F2400.00000
G1 X147.56296 Y149.49684 Z42.80000 E0.24131 F2400.00000
G1 X145.58023 Y161.05247 Z42.80000 E0.38691 F2400.00000
G1 X145.98801 Y160.92000 Z42.80000 E0.00707 F2400.00000
; Layers: 214
G0 X145.98801 Y160.92000 Z43.00000 F2400.00000
G1 X160.02800 Y174.60600 Z43.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z43.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z43.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z43.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z43.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z43.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z43.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z43.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z43.00000 E0.64704 F2400.00000
G1 X147.92999 Y149.60001 Z43.00000 E0.26799 F2400.00000
G1 X145.98801 Y160.92000 Z43.00000 E0.37902 F2400.00000
G1 X145.58024 Y161.05248 Z43.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z43.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z43.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z43.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z43.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z43.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z43.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z43.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z43.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z43.00000 E0.62825 F2400.00000
G1 X147.55596 Y149.53584 Z43.00000 E0.24261 F2400.00000
G1 X145.58024 Y161.05248 Z43.00000 E0.38560 F2400.00000
G1 X145.98801 Y160.92000 Z43.00000 E0.00707 F2400.00000
; Layers: 215
G0 X145.98801 Y160.92000 Z43.20000 F2400.00000
G1 X160.02800 Y174.60600 Z43.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z43.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z43.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z43.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z43.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z43.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z43.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z43.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z43.20000 E0.64704 F2400.00000
G1 X147.92300 Y149.63901 Z43.20000 E0.26930 F2400.00000
G1 X145.98801 Y160.92000 Z43.20000 E0.37771 F2400.00000
G1 X145.58024 Y161.05248 Z43.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z43.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z43.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z43.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z43.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z43.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z43.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z43.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z43.20000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z43.20000 E0.62825 F2400.00000
G1 X147.54897 Y149.57484 Z43.20000 E0.24392 F2400.00000
G1 X145.58024 Y161.05248 Z43.20000 E0.38429 F2400.00000
G1 X145.98801 Y160.92000 Z43.20000 E0.00707 F2400.00000
; Layers: 216
G0 X145.98801 Y160.92000 Z43.40000 F2400.00000
G1 X160.02800 Y174.60600 Z43.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z43.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z43.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z43.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z43.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z43.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z43.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z43.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z43.40000 E0.64704 F2400.00000
G1 X147.91600 Y149.67799 Z43.40000 E0.27061 F2400.00000
G1 X145.98801 Y160.92000 Z43.40000 E0.37640 F2400.00000
G1 X145.58024 Y161.05249 Z43.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z43.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z43.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z43.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z43.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z43.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z43.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z43.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z43.40000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z43.40000 E0.62824 F2400.00000
G1 X147.54196 Y149.61383 Z43.40000 E0.24523 F2400.00000
G1 X145.58024 Y161.05249 Z43.40000 E0.38299 F2400.00000
G1 X145.98801 Y160.92000 Z43.40000 E0.00707 F2400.00000
; Layers: 217
G0 X145.98801 Y160.92000 Z43.60000 F2400.00000
G1 X160.02800 Y174.60600 Z43.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z43.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z43.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z43.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z43.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z43.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z43.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z43.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z43.60000 E0.64704 F2400.00000
G1 X147.91000 Y149.71800 Z43.60000 E0.27194 F2400.00000
G1 X145.98801 Y160.92000 Z43.60000 E0.37507 F2400.00000
G1 X145.58023 Y161.05248 Z43.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z43.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z43.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z43.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z43.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z43.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z43.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z43.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z43.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z43.60000 E0.62825 F2400.00000
G1 X147.53597 Y149.65384 Z43.60000 E0.24656 F2400.00000
G1 X145.58023 Y161.05248 Z43.60000 E0.38165 F2400.00000
G1 X145.98801 Y160.92000 Z43.60000 E0.00707 F2400.00000
; Layers: 218
G0 X145.98801 Y160.92000 Z43.80000 F2400.00000
G1 X160.02800 Y174.60600 Z43.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z43.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z43.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z43.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z43.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z43.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z43.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z43.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z43.80000 E0.64704 F2400.00000
G1 X147.90300 Y149.75700 Z43.80000 E0.27325 F2400.00000
G1 X145.98801 Y160.92000 Z43.80000 E0.37376 F2400.00000
G1 X145.58024 Y161.05248 Z43.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z43.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z43.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z43.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z43.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z43.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z43.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z43.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z43.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z43.80000 E0.62825 F2400.00000
G1 X147.52896 Y149.69284 Z43.80000 E0.24787 F2400.00000
G1 X145.58024 Y161.05248 Z43.80000 E0.38034 F2400.00000
G1 X145.98801 Y160.92000 Z43.80000 E0.00707 F2400.00000
; Layers: 219
G0 X145.98801 Y160.92000 Z44.00000 F2400.00000
G1 X160.02800 Y174.60600 Z44.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z44.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z44.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z44.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z44.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z44.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z44.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z44.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z44.00000 E0.64704 F2400.00000
G1 X147.89600 Y149.79601 Z44.00000 E0.27455 F2400.00000
G1 X145.98801 Y160.92000 Z44.00000 E0.37245 F2400.00000
G1 X145.58024 Y161.05248 Z44.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z44.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z44.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z44.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z44.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z44.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z44.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z44.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z44.00000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z44.00000 E0.62824 F2400.00000
G1 X147.52196 Y149.73184 Z44.00000 E0.24918 F2400.00000
G1 X145.58024 Y161.05248 Z44.00000 E0.37904 F2400.00000
G1 X145.98801 Y160.92000 Z44.00000 E0.00707 F2400.00000
; Layers: 220
G0 X145.98801 Y160.92000 Z44.20000 F2400.00000
G1 X160.02800 Y174.60600 Z44.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z44.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z44.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z44.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z44.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z44.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z44.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z44.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z44.20000 E0.64704 F2400.00000
G1 X147.88901 Y149.83501 Z44.20000 E0.27586 F2400.00000
G1 X145.98801 Y160.92000 Z44.20000 E0.37114 F2400.00000
G1 X145.58025 Y161.05249 Z44.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z44.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z44.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z44.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z44.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z44.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z44.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z44.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z44.20000 E0.62825 F2400.00000
G1 X148.79888 Y142.28977 Z44.20000 E0.62824 F2400.00000
G1 X147.51497 Y149.77084 Z44.20000 E0.25048 F2400.00000
G1 X145.58025 Y161.05249 Z44.20000 E0.37773 F2400.00000
G1 X145.98801 Y160.92000 Z44.20000 E0.00707 F2400.00000
; Layers: 221
G0 X145.98801 Y160.92000 Z44.40000 F2400.00000
G1 X160.02800 Y174.60600 Z44.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z44.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z44.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z44.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z44.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z44.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z44.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z44.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z44.40000 E0.64704 F2400.00000
G1 X147.88300 Y149.87500 Z44.40000 E0.27720 F2400.00000
G1 X145.98801 Y160.92000 Z44.40000 E0.36981 F2400.00000
G1 X145.58023 Y161.05248 Z44.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z44.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z44.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z44.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z44.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z44.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z44.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z44.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z44.40000 E0.62825 F2400.00000
G1 X148.79896 Y142.28972 Z44.40000 E0.62825 F2400.00000
G1 X147.50896 Y149.81084 Z44.40000 E0.25182 F2400.00000
G1 X145.58023 Y161.05248 Z44.40000 E0.37639 F2400.00000
G1 X145.98801 Y160.92000 Z44.40000 E0.00707 F2400.00000
; Layers: 222
G0 X145.98801 Y160.92000 Z44.60000 F2400.00000
G1 X160.02800 Y174.60600 Z44.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z44.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z44.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z44.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z44.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z44.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z44.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z44.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z44.60000 E0.64704 F2400.00000
G1 X147.87601 Y149.91400 Z44.60000 E0.27850 F2400.00000
G1 X145.98801 Y160.92000 Z44.60000 E0.36850 F2400.00000
G1 X145.58024 Y161.05248 Z44.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z44.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z44.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z44.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z44.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z44.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z44.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z44.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z44.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z44.60000 E0.62825 F2400.00000
G1 X147.50197 Y149.84984 Z44.60000 E0.25313 F2400.00000
G1 X145.58024 Y161.05248 Z44.60000 E0.37509 F2400.00000
G1 X145.98801 Y160.92000 Z44.60000 E0.00707 F2400.00000
; Layers: 223
G0 X145.98801 Y160.92000 Z44.80000 F2400.00000
G1 X160.02800 Y174.60600 Z44.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z44.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z44.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z44.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z44.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z44.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z44.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z44.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z44.80000 E0.64704 F2400.00000
G1 X147.86900 Y149.95300 Z44.80000 E0.27981 F2400.00000
G1 X145.98801 Y160.92000 Z44.80000 E0.36720 F2400.00000
G1 X145.58024 Y161.05249 Z44.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z44.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z44.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z44.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z44.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z44.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z44.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z44.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z44.80000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z44.80000 E0.62824 F2400.00000
G1 X147.49497 Y149.88884 Z44.80000 E0.25443 F2400.00000
G1 X145.58024 Y161.05249 Z44.80000 E0.37378 F2400.00000
G1 X145.98801 Y160.92000 Z44.80000 E0.00707 F2400.00000
; Layers: 224
G0 X145.98801 Y160.92000 Z45.00000 F2400.00000
G1 X160.02800 Y174.60600 Z45.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z45.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z45.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z45.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z45.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z45.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z45.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z45.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z45.00000 E0.64704 F2400.00000
G1 X147.86301 Y149.99200 Z45.00000 E0.28111 F2400.00000
G1 X145.98801 Y160.92000 Z45.00000 E0.36589 F2400.00000
G1 X145.58023 Y161.05248 Z45.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z45.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z45.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z45.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z45.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z45.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z45.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z45.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z45.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z45.00000 E0.62825 F2400.00000
G1 X147.48897 Y149.92784 Z45.00000 E0.25574 F2400.00000
G1 X145.58023 Y161.05248 Z45.00000 E0.37248 F2400.00000
G1 X145.98801 Y160.92000 Z45.00000 E0.00707 F2400.00000
; Layers: 225
G0 X145.98801 Y160.92000 Z45.20000 F2400.00000
G1 X160.02800 Y174.60600 Z45.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z45.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z45.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z45.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z45.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z45.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z45.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z45.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z45.20000 E0.64704 F2400.00000
G1 X147.85600 Y150.03200 Z45.20000 E0.28245 F2400.00000
G1 X145.98801 Y160.92000 Z45.20000 E0.36455 F2400.00000
G1 X145.58023 Y161.05248 Z45.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z45.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z45.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z45.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z45.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z45.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z45.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z45.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z45.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z45.20000 E0.62825 F2400.00000
G1 X147.48197 Y149.96783 Z45.20000 E0.25708 F2400.00000
G1 X145.58023 Y161.05248 Z45.20000 E0.37114 F2400.00000
G1 X145.98801 Y160.92000 Z45.20000 E0.00707 F2400.00000
; Layers: 226
G0 X145.98801 Y160.92000 Z45.40000 F2400.00000
G1 X160.02800 Y174.60600 Z45.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z45.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z45.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z45.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z45.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z45.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z45.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z45.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z45.40000 E0.64704 F2400.00000
G1 X147.84900 Y150.07100 Z45.40000 E0.28376 F2400.00000
G1 X145.98801 Y160.92000 Z45.40000 E0.36325 F2400.00000
G1 X145.58024 Y161.05248 Z45.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z45.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z45.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z45.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z45.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z45.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z45.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z45.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z45.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z45.40000 E0.62825 F2400.00000
G1 X147.47496 Y150.00683 Z45.40000 E0.25838 F2400.00000
G1 X145.58024 Y161.05248 Z45.40000 E0.36983 F2400.00000
G1 X145.98801 Y160.92000 Z45.40000 E0.00707 F2400.00000
; Layers: 227
G0 X145.98801 Y160.92000 Z45.60000 F2400.00000
G1 X160.02800 Y174.60600 Z45.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z45.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z45.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z45.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z45.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z45.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z45.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z45.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z45.60000 E0.64704 F2400.00000
G1 X147.84200 Y150.11000 Z45.60000 E0.28507 F2400.00000
G1 X145.98801 Y160.92000 Z45.60000 E0.36194 F2400.00000
G1 X145.58024 Y161.05249 Z45.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z45.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z45.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z45.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z45.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z45.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z45.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z45.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z45.60000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z45.60000 E0.62824 F2400.00000
G1 X147.46796 Y150.04583 Z45.60000 E0.25969 F2400.00000
G1 X145.58024 Y161.05249 Z45.60000 E0.36852 F2400.00000
G1 X145.98801 Y160.92000 Z45.60000 E0.00707 F2400.00000
; Layers: 228
G0 X145.98801 Y160.92000 Z45.80000 F2400.00000
G1 X160.02800 Y174.60600 Z45.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z45.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z45.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z45.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z45.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z45.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z45.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z45.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z45.80000 E0.64704 F2400.00000
G1 X147.83600 Y150.14999 Z45.80000 E0.28640 F2400.00000
G1 X145.98801 Y160.92000 Z45.80000 E0.36060 F2400.00000
G1 X145.58023 Y161.05247 Z45.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z45.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z45.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z45.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z45.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z45.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z45.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z45.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z45.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z45.80000 E0.62825 F2400.00000
G1 X147.46196 Y150.08583 Z45.80000 E0.26103 F2400.00000
G1 X145.58023 Y161.05247 Z45.80000 E0.36719 F2400.00000
G1 X145.98801 Y160.92000 Z45.80000 E0.00707 F2400.00000
; Layers: 229
G0 X145.98801 Y160.92000 Z46.00000 F2400.00000
G1 X160.02800 Y174.60600 Z46.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z46.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z46.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z46.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z46.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z46.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z46.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z46.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z46.00000 E0.64704 F2400.00000
G1 X147.82899 Y150.18900 Z46.00000 E0.28771 F2400.00000
G1 X145.98801 Y160.92000 Z46.00000 E0.35930 F2400.00000
G1 X145.58023 Y161.05248 Z46.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z46.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z46.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z46.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z46.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z46.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z46.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z46.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z46.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z46.00000 E0.62825 F2400.00000
G1 X147.45496 Y150.12483 Z46.00000 E0.26233 F2400.00000
G1 X145.58023 Y161.05248 Z46.00000 E0.36588 F2400.00000
G1 X145.98801 Y160.92000 Z46.00000 E0.00707 F2400.00000
; Layers: 230
G0 X145.98801 Y160.92000 Z46.20000 F2400.00000
G1 X160.02800 Y174.60600 Z46.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z46.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z46.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z46.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z46.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z46.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z46.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z46.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z46.20000 E0.64704 F2400.00000
G1 X147.82201 Y150.22800 Z46.20000 E0.28902 F2400.00000
G1 X145.98801 Y160.92000 Z46.20000 E0.35799 F2400.00000
G1 X145.58024 Y161.05248 Z46.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z46.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z46.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z46.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z46.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z46.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z46.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z46.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z46.20000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z46.20000 E0.62825 F2400.00000
G1 X147.44797 Y150.16383 Z46.20000 E0.26364 F2400.00000
G1 X145.58024 Y161.05248 Z46.20000 E0.36457 F2400.00000
G1 X145.98801 Y160.92000 Z46.20000 E0.00707 F2400.00000
; Layers: 231
G0 X145.98801 Y160.92000 Z46.40000 F2400.00000
G1 X160.02800 Y174.60600 Z46.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z46.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z46.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z46.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z46.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z46.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z46.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z46.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z46.40000 E0.64704 F2400.00000
G1 X147.81500 Y150.26700 Z46.40000 E0.29033 F2400.00000
G1 X145.98801 Y160.92000 Z46.40000 E0.35668 F2400.00000
G1 X145.58024 Y161.05249 Z46.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z46.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z46.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z46.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z46.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z46.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z46.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z46.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z46.40000 E0.62825 F2400.00000
G1 X148.79889 Y142.28976 Z46.40000 E0.62824 F2400.00000
G1 X147.44097 Y150.20283 Z46.40000 E0.26495 F2400.00000
G1 X145.58024 Y161.05249 Z46.40000 E0.36327 F2400.00000
G1 X145.98801 Y160.92000 Z46.40000 E0.00707 F2400.00000
; Layers: 232
G0 X145.98801 Y160.92000 Z46.60000 F2400.00000
G1 X160.02800 Y174.60600 Z46.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z46.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z46.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z46.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z46.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z46.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z46.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z46.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z46.60000 E0.64704 F2400.00000
G1 X147.80901 Y150.30701 Z46.60000 E0.29166 F2400.00000
G1 X145.98801 Y160.92000 Z46.60000 E0.35535 F2400.00000
G1 X145.58023 Y161.05247 Z46.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z46.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z46.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z46.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z46.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z46.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z46.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z46.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z46.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z46.60000 E0.62825 F2400.00000
G1 X147.43497 Y150.24284 Z46.60000 E0.26629 F2400.00000
G1 X145.58023 Y161.05247 Z46.60000 E0.36193 F2400.00000
G1 X145.98801 Y160.92000 Z46.60000 E0.00707 F2400.00000
; Layers: 233
G0 X145.98801 Y160.92000 Z46.80000 F2400.00000
G1 X160.02800 Y174.60600 Z46.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z46.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z46.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z46.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z46.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z46.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z46.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z46.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z46.80000 E0.64704 F2400.00000
G1 X147.80200 Y150.34599 Z46.80000 E0.29297 F2400.00000
G1 X145.98801 Y160.92000 Z46.80000 E0.35404 F2400.00000
G1 X145.58024 Y161.05248 Z46.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z46.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z46.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z46.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z46.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z46.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z46.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z46.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z46.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z46.80000 E0.62825 F2400.00000
G1 X147.42797 Y150.28183 Z46.80000 E0.26759 F2400.00000
G1 X145.58024 Y161.05248 Z46.80000 E0.36062 F2400.00000
G1 X145.98801 Y160.92000 Z46.80000 E0.00707 F2400.00000
; Layers: 234
G0 X145.98801 Y160.92000 Z47.00000 F2400.00000
G1 X160.02800 Y174.60600 Z47.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z47.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z47.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z47.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z47.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z47.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z47.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z47.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z47.00000 E0.64704 F2400.00000
G1 X147.79500 Y150.38499 Z47.00000 E0.29428 F2400.00000
G1 X145.98801 Y160.92000 Z47.00000 E0.35273 F2400.00000
G1 X145.58024 Y161.05248 Z47.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z47.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z47.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z47.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z47.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z47.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z47.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z47.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z47.00000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z47.00000 E0.62825 F2400.00000
G1 X147.42096 Y150.32083 Z47.00000 E0.26890 F2400.00000
G1 X145.58024 Y161.05248 Z47.00000 E0.35932 F2400.00000
G1 X145.98801 Y160.92000 Z47.00000 E0.00707 F2400.00000
; Layers: 235
G0 X145.98801 Y160.92000 Z47.20000 F2400.00000
G1 X160.02800 Y174.60600 Z47.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z47.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z47.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z47.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z47.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z47.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z47.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z47.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z47.20000 E0.64704 F2400.00000
G1 X147.78799 Y150.42400 Z47.20000 E0.29558 F2400.00000
G1 X145.98801 Y160.92000 Z47.20000 E0.35142 F2400.00000
G1 X145.58025 Y161.05249 Z47.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z47.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z47.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z47.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z47.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z47.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z47.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z47.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z47.20000 E0.62825 F2400.00000
G1 X148.79889 Y142.28977 Z47.20000 E0.62824 F2400.00000
G1 X147.41396 Y150.35983 Z47.20000 E0.27021 F2400.00000
G1 X145.58025 Y161.05249 Z47.20000 E0.35801 F2400.00000
G1 X145.98801 Y160.92000 Z47.20000 E0.00707 F2400.00000
; Layers: 236
G0 X145.98801 Y160.92000 Z47.40000 F2400.00000
G1 X160.02800 Y174.60600 Z47.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z47.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z47.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z47.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z47.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z47.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z47.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z47.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z47.40000 E0.64704 F2400.00000
G1 X147.78200 Y150.46400 Z47.40000 E0.29692 F2400.00000
G1 X145.98801 Y160.92000 Z47.40000 E0.35009 F2400.00000
G1 X145.58023 Y161.05248 Z47.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z47.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z47.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z47.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z47.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z47.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z47.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z47.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z47.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z47.40000 E0.62825 F2400.00000
G1 X147.40796 Y150.39984 Z47.40000 E0.27154 F2400.00000
G1 X145.58023 Y161.05248 Z47.40000 E0.35667 F2400.00000
G1 X145.98801 Y160.92000 Z47.40000 E0.00707 F2400.00000
; Layers: 237
G0 X145.98801 Y160.92000 Z47.60000 F2400.00000
G1 X160.02800 Y174.60600 Z47.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z47.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z47.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z47.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z47.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z47.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z47.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z47.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z47.60000 E0.64704 F2400.00000
G1 X147.77499 Y150.50301 Z47.60000 E0.29823 F2400.00000
G1 X145.98801 Y160.92000 Z47.60000 E0.34878 F2400.00000
G1 X145.58024 Y161.05248 Z47.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z47.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z47.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z47.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z47.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z47.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z47.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z47.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z47.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z47.60000 E0.62825 F2400.00000
G1 X147.40096 Y150.43884 Z47.60000 E0.27285 F2400.00000
G1 X145.58024 Y161.05248 Z47.60000 E0.35537 F2400.00000
G1 X145.98801 Y160.92000 Z47.60000 E0.00707 F2400.00000
; Layers: 238
G0 X145.98801 Y160.92000 Z47.80000 F2400.00000
G1 X160.02800 Y174.60600 Z47.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z47.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z47.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z47.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z47.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z47.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z47.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z47.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z47.80000 E0.64704 F2400.00000
G1 X147.76801 Y150.54201 Z47.80000 E0.29953 F2400.00000
G1 X145.98801 Y160.92000 Z47.80000 E0.34747 F2400.00000
G1 X145.58024 Y161.05249 Z47.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z47.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z47.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z47.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z47.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z47.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z47.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z47.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z47.80000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z47.80000 E0.62825 F2400.00000
G1 X147.39397 Y150.47784 Z47.80000 E0.27416 F2400.00000
G1 X145.58024 Y161.05249 Z47.80000 E0.35406 F2400.00000
G1 X145.98801 Y160.92000 Z47.80000 E0.00707 F2400.00000
; Layers: 239
G0 X145.98801 Y160.92000 Z48.00000 F2400.00000
G1 X160.02800 Y174.60600 Z48.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z48.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z48.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z48.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z48.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z48.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z48.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z48.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z48.00000 E0.64704 F2400.00000
G1 X147.76199 Y150.58200 Z48.00000 E0.30087 F2400.00000
G1 X145.98801 Y160.92000 Z48.00000 E0.34614 F2400.00000
G1 X145.58023 Y161.05247 Z48.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z48.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z48.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z48.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z48.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z48.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z48.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z48.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z48.00000 E0.62825 F2400.00000
G1 X148.79899 Y142.28971 Z48.00000 E0.62825 F2400.00000
G1 X147.38796 Y150.51784 Z48.00000 E0.27549 F2400.00000
G1 X145.58023 Y161.05247 Z48.00000 E0.35272 F2400.00000
G1 X145.98801 Y160.92000 Z48.00000 E0.00707 F2400.00000
; Layers: 240
G0 X145.98801 Y160.92000 Z48.20000 F2400.00000
G1 X160.02800 Y174.60600 Z48.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z48.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z48.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z48.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z48.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z48.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z48.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z48.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z48.20000 E0.64704 F2400.00000
G1 X147.75500 Y150.62100 Z48.20000 E0.30217 F2400.00000
G1 X145.98801 Y160.92000 Z48.20000 E0.34483 F2400.00000
G1 X145.58023 Y161.05248 Z48.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z48.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z48.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z48.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z48.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z48.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z48.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z48.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z48.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z48.20000 E0.62825 F2400.00000
G1 X147.38097 Y150.55684 Z48.20000 E0.27680 F2400.00000
G1 X145.58023 Y161.05248 Z48.20000 E0.35142 F2400.00000
G1 X145.98801 Y160.92000 Z48.20000 E0.00707 F2400.00000
; Layers: 241
G0 X145.98801 Y160.92000 Z48.40000 F2400.00000
G1 X160.02800 Y174.60600 Z48.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z48.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z48.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z48.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z48.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z48.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z48.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z48.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z48.40000 E0.64704 F2400.00000
G1 X147.74800 Y150.66000 Z48.40000 E0.30348 F2400.00000
G1 X145.98801 Y160.92000 Z48.40000 E0.34353 F2400.00000
G1 X145.58024 Y161.05248 Z48.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z48.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z48.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z48.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z48.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z48.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z48.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z48.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z48.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z48.40000 E0.62825 F2400.00000
G1 X147.37396 Y150.59584 Z48.40000 E0.27811 F2400.00000
G1 X145.58024 Y161.05248 Z48.40000 E0.35011 F2400.00000
G1 X145.98801 Y160.92000 Z48.40000 E0.00707 F2400.00000
; Layers: 242
G0 X145.98801 Y160.92000 Z48.60000 F2400.00000
G1 X160.02800 Y174.60600 Z48.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z48.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z48.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z48.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z48.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z48.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z48.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z48.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z48.60000 E0.64704 F2400.00000
G1 X147.74100 Y150.69901 Z48.60000 E0.30479 F2400.00000
G1 X145.98801 Y160.92000 Z48.60000 E0.34222 F2400.00000
G1 X145.58024 Y161.05249 Z48.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z48.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z48.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z48.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z48.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z48.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z48.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z48.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z48.60000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z48.60000 E0.62824 F2400.00000
G1 X147.36696 Y150.63484 Z48.60000 E0.27941 F2400.00000
G1 X145.58024 Y161.05249 Z48.60000 E0.34880 F2400.00000
G1 X145.98801 Y160.92000 Z48.60000 E0.00707 F2400.00000
; Layers: 243
G0 X145.98801 Y160.92000 Z48.80000 F2400.00000
G1 X160.02800 Y174.60600 Z48.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z48.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z48.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z48.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z48.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z48.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z48.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z48.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z48.80000 E0.64704 F2400.00000
G1 X147.73500 Y150.73900 Z48.80000 E0.30612 F2400.00000
G1 X145.98801 Y160.92000 Z48.80000 E0.34088 F2400.00000
G1 X145.58023 Y161.05247 Z48.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z48.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z48.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z48.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z48.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z48.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z48.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z48.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z48.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z48.80000 E0.62825 F2400.00000
G1 X147.36096 Y150.67483 Z48.80000 E0.28075 F2400.00000
G1 X145.58023 Y161.05247 Z48.80000 E0.34747 F2400.00000
G1 X145.98801 Y160.92000 Z48.80000 E0.00707 F2400.00000
; Layers: 244
G0 X145.98801 Y160.92000 Z49.00000 F2400.00000
G1 X160.02800 Y174.60600 Z49.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z49.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z49.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z49.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z49.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z49.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z49.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z49.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z49.00000 E0.64704 F2400.00000
G1 X147.72800 Y150.77800 Z49.00000 E0.30743 F2400.00000
G1 X145.98801 Y160.92000 Z49.00000 E0.33958 F2400.00000
G1 X145.58023 Y161.05248 Z49.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z49.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z49.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z49.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z49.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z49.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z49.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z49.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z49.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z49.00000 E0.62825 F2400.00000
G1 X147.35396 Y150.71384 Z49.00000 E0.28206 F2400.00000
G1 X145.58023 Y161.05248 Z49.00000 E0.34616 F2400.00000
G1 X145.98801 Y160.92000 Z49.00000 E0.00707 F2400.00000
; Layers: 245
G0 X145.98801 Y160.92000 Z49.20000 F2400.00000
G1 X160.02800 Y174.60600 Z49.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z49.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z49.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z49.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z49.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z49.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z49.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z49.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z49.20000 E0.64704 F2400.00000
G1 X147.72099 Y150.81700 Z49.20000 E0.30874 F2400.00000
G1 X145.98801 Y160.92000 Z49.20000 E0.33827 F2400.00000
G1 X145.58024 Y161.05248 Z49.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z49.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z49.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z49.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z49.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z49.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z49.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z49.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z49.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28975 Z49.20000 E0.62825 F2400.00000
G1 X147.34696 Y150.75284 Z49.20000 E0.28336 F2400.00000
G1 X145.58024 Y161.05248 Z49.20000 E0.34485 F2400.00000
G1 X145.98801 Y160.92000 Z49.20000 E0.00707 F2400.00000
; Layers: 246
G0 X145.98801 Y160.92000 Z49.40000 F2400.00000
G1 X160.02800 Y174.60600 Z49.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z49.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z49.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z49.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z49.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z49.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z49.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z49.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z49.40000 E0.64704 F2400.00000
G1 X147.71400 Y150.85600 Z49.40000 E0.31005 F2400.00000
G1 X145.98801 Y160.92000 Z49.40000 E0.33696 F2400.00000
G1 X145.58024 Y161.05249 Z49.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z49.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z49.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z49.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z49.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z49.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z49.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z49.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z49.40000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z49.40000 E0.62824 F2400.00000
G1 X147.33997 Y150.79184 Z49.40000 E0.28467 F2400.00000
G1 X145.58024 Y161.05249 Z49.40000 E0.34355 F2400.00000
G1 X145.98801 Y160.92000 Z49.40000 E0.00707 F2400.00000
; Layers: 247
G0 X145.98801 Y160.92000 Z49.60000 F2400.00000
G1 X160.02800 Y174.60600 Z49.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z49.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z49.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z49.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z49.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z49.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z49.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z49.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z49.60000 E0.64704 F2400.00000
G1 X147.70799 Y150.89600 Z49.60000 E0.31138 F2400.00000
G1 X145.98801 Y160.92000 Z49.60000 E0.33563 F2400.00000
G1 X145.58023 Y161.05247 Z49.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z49.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z49.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z49.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z49.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z49.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z49.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z49.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z49.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z49.60000 E0.62825 F2400.00000
G1 X147.33396 Y150.83183 Z49.60000 E0.28601 F2400.00000
G1 X145.58023 Y161.05247 Z49.60000 E0.34221 F2400.00000
G1 X145.98801 Y160.92000 Z49.60000 E0.00707 F2400.00000
; Layers: 248
G0 X145.98801 Y160.92000 Z49.80000 F2400.00000
G1 X160.02800 Y174.60600 Z49.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z49.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z49.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z49.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z49.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z49.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z49.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z49.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z49.80000 E0.64704 F2400.00000
G1 X147.70100 Y150.93500 Z49.80000 E0.31269 F2400.00000
G1 X145.98801 Y160.92000 Z49.80000 E0.33432 F2400.00000
G1 X145.58023 Y161.05248 Z49.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z49.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z49.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z49.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z49.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z49.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z49.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z49.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z49.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z49.80000 E0.62825 F2400.00000
G1 X147.32697 Y150.87083 Z49.80000 E0.28731 F2400.00000
G1 X145.58023 Y161.05248 Z49.80000 E0.34090 F2400.00000
G1 X145.98801 Y160.92000 Z49.80000 E0.00707 F2400.00000
; Layers: 249
G0 X145.98801 Y160.92000 Z50.00000 F2400.00000
G1 X160.02800 Y174.60600 Z50.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z50.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z50.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z50.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z50.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z50.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z50.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z50.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z50.00000 E0.64704 F2400.00000
G1 X147.69400 Y150.97400 Z50.00000 E0.31400 F2400.00000
G1 X145.98801 Y160.92000 Z50.00000 E0.33301 F2400.00000
G1 X145.58024 Y161.05248 Z50.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z50.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z50.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z50.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z50.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z50.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z50.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z50.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z50.00000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z50.00000 E0.62825 F2400.00000
G1 X147.31996 Y150.90983 Z50.00000 E0.28862 F2400.00000
G1 X145.58024 Y161.05248 Z50.00000 E0.33960 F2400.00000
G1 X145.98801 Y160.92000 Z50.00000 E0.00707 F2400.00000
; Layers: 250
G0 X145.98801 Y160.92000 Z50.20000 F2400.00000
G1 X160.02800 Y174.60600 Z50.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z50.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z50.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z50.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z50.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z50.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z50.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z50.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z50.20000 E0.64704 F2400.00000
G1 X147.68700 Y151.01401 Z50.20000 E0.31534 F2400.00000
G1 X145.98801 Y160.92000 Z50.20000 E0.33167 F2400.00000
G1 X145.58024 Y161.05249 Z50.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z50.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z50.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z50.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z50.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z50.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z50.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z50.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z50.20000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z50.20000 E0.62824 F2400.00000
G1 X147.31296 Y150.94984 Z50.20000 E0.28996 F2400.00000
G1 X145.58024 Y161.05249 Z50.20000 E0.33826 F2400.00000
G1 X145.98801 Y160.92000 Z50.20000 E0.00707 F2400.00000
; Layers: 251
G0 X145.98801 Y160.92000 Z50.40000 F2400.00000
G1 X160.02800 Y174.60600 Z50.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z50.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z50.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z50.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z50.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z50.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z50.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z50.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z50.40000 E0.64704 F2400.00000
G1 X147.68100 Y151.05299 Z50.40000 E0.31664 F2400.00000
G1 X145.98801 Y160.92000 Z50.40000 E0.33037 F2400.00000
G1 X145.58023 Y161.05247 Z50.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z50.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z50.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z50.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z50.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z50.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z50.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z50.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z50.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z50.40000 E0.62825 F2400.00000
G1 X147.30696 Y150.98883 Z50.40000 E0.29126 F2400.00000
G1 X145.58023 Y161.05247 Z50.40000 E0.33695 F2400.00000
G1 X145.98801 Y160.92000 Z50.40000 E0.00707 F2400.00000
; Layers: 252
G0 X145.98801 Y160.92000 Z50.60000 F2400.00000
G1 X160.02800 Y174.60600 Z50.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z50.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z50.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z50.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z50.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z50.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z50.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z50.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z50.60000 E0.64704 F2400.00000
G1 X147.67400 Y151.09200 Z50.60000 E0.31795 F2400.00000
G1 X145.98801 Y160.92000 Z50.60000 E0.32906 F2400.00000
G1 X145.58024 Y161.05248 Z50.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z50.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z50.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z50.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z50.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z50.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z50.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z50.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z50.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z50.60000 E0.62825 F2400.00000
G1 X147.29996 Y151.02783 Z50.60000 E0.29257 F2400.00000
G1 X145.58024 Y161.05248 Z50.60000 E0.33565 F2400.00000
G1 X145.98801 Y160.92000 Z50.60000 E0.00707 F2400.00000
; Layers: 253
G0 X145.98801 Y160.92000 Z50.80000 F2400.00000
G1 X160.02800 Y174.60600 Z50.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z50.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z50.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z50.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z50.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z50.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z50.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z50.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z50.80000 E0.64704 F2400.00000
G1 X147.66701 Y151.13100 Z50.80000 E0.31925 F2400.00000
G1 X145.98801 Y160.92000 Z50.80000 E0.32775 F2400.00000
G1 X145.58024 Y161.05248 Z50.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z50.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z50.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z50.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z50.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z50.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z50.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z50.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z50.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z50.80000 E0.62825 F2400.00000
G1 X147.29297 Y151.06683 Z50.80000 E0.29388 F2400.00000
G1 X145.58024 Y161.05248 Z50.80000 E0.33434 F2400.00000
G1 X145.98801 Y160.92000 Z50.80000 E0.00707 F2400.00000
; Layers: 254
G0 X145.98801 Y160.92000 Z51.00000 F2400.00000
G1 X160.02800 Y174.60600 Z51.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z51.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z51.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z51.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z51.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z51.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z51.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z51.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z51.00000 E0.64704 F2400.00000
G1 X147.66000 Y151.17101 Z51.00000 E0.32059 F2400.00000
G1 X145.98801 Y160.92000 Z51.00000 E0.32641 F2400.00000
G1 X145.58024 Y161.05249 Z51.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z51.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z51.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z51.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z51.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z51.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z51.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z51.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z51.00000 E0.62825 F2400.00000
G1 X148.79890 Y142.28976 Z51.00000 E0.62824 F2400.00000
G1 X147.28597 Y151.10684 Z51.00000 E0.29522 F2400.00000
G1 X145.58024 Y161.05249 Z51.00000 E0.33300 F2400.00000
G1 X145.98801 Y160.92000 Z51.00000 E0.00707 F2400.00000
; Layers: 255
G0 X145.98801 Y160.92000 Z51.20000 F2400.00000
G1 X160.02800 Y174.60600 Z51.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z51.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z51.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z51.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z51.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z51.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z51.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z51.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z51.20000 E0.64704 F2400.00000
G1 X147.65401 Y151.21001 Z51.20000 E0.32190 F2400.00000
G1 X145.98801 Y160.92000 Z51.20000 E0.32511 F2400.00000
G1 X145.58023 Y161.05248 Z51.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z51.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z51.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z51.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z51.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z51.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z51.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z51.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z51.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z51.20000 E0.62825 F2400.00000
G1 X147.27997 Y151.14584 Z51.20000 E0.29652 F2400.00000
G1 X145.58023 Y161.05248 Z51.20000 E0.33170 F2400.00000
G1 X145.98801 Y160.92000 Z51.20000 E0.00707 F2400.00000
; Layers: 256
G0 X145.98801 Y160.92000 Z51.40000 F2400.00000
G1 X160.02800 Y174.60600 Z51.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z51.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z51.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z51.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z51.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z51.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z51.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z51.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z51.40000 E0.64704 F2400.00000
G1 X147.64700 Y151.24899 Z51.40000 E0.32320 F2400.00000
G1 X145.98801 Y160.92000 Z51.40000 E0.32380 F2400.00000
G1 X145.58024 Y161.05248 Z51.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z51.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z51.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z51.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z51.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z51.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z51.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z51.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z51.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z51.40000 E0.62825 F2400.00000
G1 X147.27297 Y151.18483 Z51.40000 E0.29783 F2400.00000
G1 X145.58024 Y161.05248 Z51.40000 E0.33039 F2400.00000
G1 X145.98801 Y160.92000 Z51.40000 E0.00707 F2400.00000
; Layers: 257
G0 X145.98801 Y160.92000 Z51.60000 F2400.00000
G1 X160.02800 Y174.60600 Z51.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z51.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z51.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z51.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z51.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z51.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z51.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z51.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z51.60000 E0.64704 F2400.00000
G1 X147.64000 Y151.28799 Z51.60000 E0.32451 F2400.00000
G1 X145.98801 Y160.92000 Z51.60000 E0.32250 F2400.00000
G1 X145.58024 Y161.05249 Z51.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z51.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z51.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z51.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z51.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z51.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z51.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z51.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z51.60000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z51.60000 E0.62824 F2400.00000
G1 X147.26596 Y151.22383 Z51.60000 E0.29913 F2400.00000
G1 X145.58024 Y161.05249 Z51.60000 E0.32908 F2400.00000
G1 X145.98801 Y160.92000 Z51.60000 E0.00707 F2400.00000
; Layers: 258
G0 X145.98801 Y160.92000 Z51.80000 F2400.00000
G1 X160.02800 Y174.60600 Z51.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z51.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z51.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z51.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z51.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z51.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z51.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z51.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z51.80000 E0.64704 F2400.00000
G1 X147.63400 Y151.32800 Z51.80000 E0.32584 F2400.00000
G1 X145.98801 Y160.92000 Z51.80000 E0.32116 F2400.00000
G1 X145.58023 Y161.05247 Z51.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z51.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z51.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z51.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z51.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z51.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z51.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z51.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z51.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28971 Z51.80000 E0.62825 F2400.00000
G1 X147.25997 Y151.26384 Z51.80000 E0.30047 F2400.00000
G1 X145.58023 Y161.05247 Z51.80000 E0.32775 F2400.00000
G1 X145.98801 Y160.92000 Z51.80000 E0.00707 F2400.00000
; Layers: 259
G0 X145.98801 Y160.92000 Z52.00000 F2400.00000
G1 X160.02800 Y174.60600 Z52.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z52.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z52.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z52.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z52.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z52.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z52.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z52.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z52.00000 E0.64704 F2400.00000
G1 X147.62700 Y151.36700 Z52.00000 E0.32715 F2400.00000
G1 X145.98801 Y160.92000 Z52.00000 E0.31985 F2400.00000
G1 X145.58023 Y161.05248 Z52.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z52.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z52.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z52.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z52.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z52.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z52.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z52.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z52.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z52.00000 E0.62825 F2400.00000
G1 X147.25296 Y151.30284 Z52.00000 E0.30178 F2400.00000
G1 X145.58023 Y161.05248 Z52.00000 E0.32644 F2400.00000
G1 X145.98801 Y160.92000 Z52.00000 E0.00707 F2400.00000
; Layers: 260
G0 X145.98801 Y160.92000 Z52.20000 F2400.00000
G1 X160.02800 Y174.60600 Z52.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z52.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z52.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z52.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z52.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z52.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z52.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z52.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z52.20000 E0.64704 F2400.00000
G1 X147.62000 Y151.40601 Z52.20000 E0.32846 F2400.00000
G1 X145.98801 Y160.92000 Z52.20000 E0.31855 F2400.00000
G1 X145.58024 Y161.05248 Z52.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z52.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z52.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z52.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z52.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z52.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z52.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z52.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z52.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z52.20000 E0.62825 F2400.00000
G1 X147.24596 Y151.34184 Z52.20000 E0.30308 F2400.00000
G1 X145.58024 Y161.05248 Z52.20000 E0.32513 F2400.00000
G1 X145.98801 Y160.92000 Z52.20000 E0.00707 F2400.00000
; Layers: 261
G0 X145.98801 Y160.92000 Z52.40000 F2400.00000
G1 X160.02800 Y174.60600 Z52.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z52.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z52.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z52.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z52.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z52.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z52.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z52.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z52.40000 E0.64704 F2400.00000
G1 X147.61301 Y151.44501 Z52.40000 E0.32977 F2400.00000
G1 X145.98801 Y160.92000 Z52.40000 E0.31724 F2400.00000
G1 X145.58024 Y161.05249 Z52.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z52.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z52.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z52.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z52.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z52.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z52.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z52.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z52.40000 E0.62825 F2400.00000
G1 X148.79891 Y142.28976 Z52.40000 E0.62824 F2400.00000
G1 X147.23897 Y151.38084 Z52.40000 E0.30439 F2400.00000
G1 X145.58024 Y161.05249 Z52.40000 E0.32382 F2400.00000
G1 X145.98801 Y160.92000 Z52.40000 E0.00707 F2400.00000
; Layers: 262
G0 X145.98801 Y160.92000 Z52.60000 F2400.00000
G1 X160.02800 Y174.60600 Z52.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z52.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z52.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z52.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z52.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z52.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z52.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z52.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z52.60000 E0.64704 F2400.00000
G1 X147.60699 Y151.48500 Z52.60000 E0.33110 F2400.00000
G1 X145.98801 Y160.92000 Z52.60000 E0.31591 F2400.00000
G1 X145.58023 Y161.05247 Z52.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z52.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z52.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z52.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z52.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z52.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z52.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z52.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z52.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z52.60000 E0.62825 F2400.00000
G1 X147.23296 Y151.42084 Z52.60000 E0.30573 F2400.00000
G1 X145.58023 Y161.05247 Z52.60000 E0.32249 F2400.00000
G1 X145.98801 Y160.92000 Z52.60000 E0.00707 F2400.00000
; Layers: 263
G0 X145.98801 Y160.92000 Z52.80000 F2400.00000
G1 X160.02800 Y174.60600 Z52.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z52.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z52.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z52.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z52.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z52.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z52.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z52.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z52.80000 E0.64704 F2400.00000
G1 X147.60001 Y151.52400 Z52.80000 E0.33241 F2400.00000
G1 X145.98801 Y160.92000 Z52.80000 E0.31460 F2400.00000
G1 X145.58023 Y161.05248 Z52.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z52.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z52.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z52.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z52.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z52.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z52.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z52.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z52.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z52.80000 E0.62825 F2400.00000
G1 X147.22597 Y151.45984 Z52.80000 E0.30703 F2400.00000
G1 X145.58023 Y161.05248 Z52.80000 E0.32118 F2400.00000
G1 X145.98801 Y160.92000 Z52.80000 E0.00707 F2400.00000
; Layers: 264
G0 X145.98801 Y160.92000 Z53.00000 F2400.00000
G1 X160.02800 Y174.60600 Z53.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z53.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z53.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z53.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z53.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z53.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z53.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z53.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z53.00000 E0.64704 F2400.00000
G1 X147.59300 Y151.56300 Z53.00000 E0.33372 F2400.00000
G1 X145.98801 Y160.92000 Z53.00000 E0.31329 F2400.00000
G1 X145.58024 Y161.05248 Z53.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z53.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z53.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z53.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z53.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z53.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z53.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z53.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z53.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28975 Z53.00000 E0.62825 F2400.00000
G1 X147.21897 Y151.49884 Z53.00000 E0.30834 F2400.00000
G1 X145.58024 Y161.05248 Z53.00000 E0.31987 F2400.00000
G1 X145.98801 Y160.92000 Z53.00000 E0.00707 F2400.00000
; Layers: 265
G0 X145.98801 Y160.92000 Z53.20000 F2400.00000
G1 X160.02800 Y174.60600 Z53.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z53.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z53.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z53.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z53.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z53.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z53.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z53.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z53.20000 E0.64704 F2400.00000
G1 X147.58600 Y151.60300 Z53.20000 E0.33506 F2400.00000
G1 X145.98801 Y160.92000 Z53.20000 E0.31195 F2400.00000
G1 X145.58024 Y161.05249 Z53.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z53.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z53.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z53.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z53.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z53.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z53.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z53.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z53.20000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z53.20000 E0.62825 F2400.00000
G1 X147.21196 Y151.53883 Z53.20000 E0.30968 F2400.00000
G1 X145.58024 Y161.05249 Z53.20000 E0.31853 F2400.00000
G1 X145.98801 Y160.92000 Z53.20000 E0.00707 F2400.00000
; Layers: 266
G0 X145.98801 Y160.92000 Z53.40000 F2400.00000
G1 X160.02800 Y174.60600 Z53.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z53.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z53.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z53.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z53.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z53.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z53.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z53.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z53.40000 E0.64704 F2400.00000
G1 X147.58000 Y151.64200 Z53.40000 E0.33636 F2400.00000
G1 X145.98801 Y160.92000 Z53.40000 E0.31065 F2400.00000
G1 X145.58023 Y161.05247 Z53.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z53.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z53.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z53.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z53.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z53.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z53.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z53.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z53.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z53.40000 E0.62825 F2400.00000
G1 X147.20597 Y151.57783 Z53.40000 E0.31098 F2400.00000
G1 X145.58023 Y161.05247 Z53.40000 E0.31723 F2400.00000
G1 X145.98801 Y160.92000 Z53.40000 E0.00707 F2400.00000
; Layers: 267
G0 X145.98801 Y160.92000 Z53.60000 F2400.00000
G1 X160.02800 Y174.60600 Z53.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z53.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z53.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z53.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z53.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z53.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z53.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z53.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z53.60000 E0.64704 F2400.00000
G1 X147.57300 Y151.68100 Z53.60000 E0.33767 F2400.00000
G1 X145.98801 Y160.92000 Z53.60000 E0.30934 F2400.00000
G1 X145.58023 Y161.05248 Z53.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z53.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z53.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z53.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z53.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z53.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z53.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z53.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z53.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z53.60000 E0.62825 F2400.00000
G1 X147.19896 Y151.61683 Z53.60000 E0.31229 F2400.00000
G1 X145.58023 Y161.05248 Z53.60000 E0.31593 F2400.00000
G1 X145.98801 Y160.92000 Z53.60000 E0.00707 F2400.00000
; Layers: 268
G0 X145.98801 Y160.92000 Z53.80000 F2400.00000
G1 X160.02800 Y174.60600 Z53.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z53.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z53.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z53.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z53.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z53.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z53.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z53.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z53.80000 E0.64704 F2400.00000
G1 X147.56599 Y151.72000 Z53.80000 E0.33897 F2400.00000
G1 X145.98801 Y160.92000 Z53.80000 E0.30803 F2400.00000
G1 X145.58024 Y161.05248 Z53.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z53.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z53.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z53.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z53.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z53.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z53.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z53.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z53.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z53.80000 E0.62825 F2400.00000
G1 X147.19196 Y151.65584 Z53.80000 E0.31360 F2400.00000
G1 X145.58024 Y161.05248 Z53.80000 E0.31462 F2400.00000
G1 X145.98801 Y160.92000 Z53.80000 E0.00707 F2400.00000
; Layers: 269
G0 X145.98801 Y160.92000 Z54.00000 F2400.00000
G1 X160.02800 Y174.60600 Z54.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z54.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z54.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z54.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z54.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z54.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z54.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z54.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z54.00000 E0.64704 F2400.00000
G1 X147.55901 Y151.75999 Z54.00000 E0.34031 F2400.00000
G1 X145.98801 Y160.92000 Z54.00000 E0.30669 F2400.00000
G1 X145.58024 Y161.05249 Z54.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z54.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z54.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z54.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z54.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z54.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z54.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z54.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z54.00000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z54.00000 E0.62824 F2400.00000
G1 X147.18497 Y151.69583 Z54.00000 E0.31494 F2400.00000
G1 X145.58024 Y161.05249 Z54.00000 E0.31328 F2400.00000
G1 X145.98801 Y160.92000 Z54.00000 E0.00707 F2400.00000
; Layers: 270
G0 X145.98801 Y160.92000 Z54.20000 F2400.00000
G1 X160.02800 Y174.60600 Z54.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z54.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z54.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z54.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z54.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z54.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z54.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z54.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z54.20000 E0.64704 F2400.00000
G1 X147.55299 Y151.79900 Z54.20000 E0.34162 F2400.00000
G1 X145.98801 Y160.92000 Z54.20000 E0.30539 F2400.00000
G1 X145.58023 Y161.05247 Z54.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z54.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z54.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z54.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z54.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z54.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z54.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z54.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z54.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28972 Z54.20000 E0.62825 F2400.00000
G1 X147.17896 Y151.73483 Z54.20000 E0.31624 F2400.00000
G1 X145.58023 Y161.05247 Z54.20000 E0.31198 F2400.00000
G1 X145.98801 Y160.92000 Z54.20000 E0.00707 F2400.00000
; Layers: 271
G0 X145.98801 Y160.92000 Z54.40000 F2400.00000
G1 X160.02800 Y174.60600 Z54.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z54.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z54.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z54.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z54.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z54.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z54.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z54.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z54.40000 E0.64704 F2400.00000
G1 X147.54601 Y151.83800 Z54.40000 E0.34292 F2400.00000
G1 X145.98801 Y160.92000 Z54.40000 E0.30408 F2400.00000
G1 X145.58024 Y161.05248 Z54.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z54.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z54.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z54.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z54.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z54.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z54.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z54.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z54.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z54.40000 E0.62825 F2400.00000
G1 X147.17197 Y151.77383 Z54.40000 E0.31755 F2400.00000
G1 X145.58024 Y161.05248 Z54.40000 E0.31067 F2400.00000
G1 X145.98801 Y160.92000 Z54.40000 E0.00707 F2400.00000
; Layers: 272
G0 X145.98801 Y160.92000 Z54.60000 F2400.00000
G1 X160.02800 Y174.60600 Z54.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z54.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z54.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z54.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z54.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z54.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z54.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z54.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z54.60000 E0.64704 F2400.00000
G1 X147.53900 Y151.87700 Z54.60000 E0.34423 F2400.00000
G1 X145.98801 Y160.92000 Z54.60000 E0.30278 F2400.00000
G1 X145.58024 Y161.05249 Z54.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z54.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z54.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z54.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z54.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z54.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z54.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z54.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z54.60000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z54.60000 E0.62825 F2400.00000
G1 X147.16497 Y151.81283 Z54.60000 E0.31885 F2400.00000
G1 X145.58024 Y161.05249 Z54.60000 E0.30936 F2400.00000
G1 X145.98801 Y160.92000 Z54.60000 E0.00707 F2400.00000
; Layers: 273
G0 X145.98801 Y160.92000 Z54.80000 F2400.00000
G1 X160.02800 Y174.60600 Z54.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z54.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z54.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z54.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z54.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z54.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z54.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z54.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z54.80000 E0.64704 F2400.00000
G1 X147.53300 Y151.91701 Z54.80000 E0.34557 F2400.00000
G1 X145.98801 Y160.92000 Z54.80000 E0.30144 F2400.00000
G1 X145.58023 Y161.05247 Z54.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z54.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z54.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z54.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z54.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z54.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z54.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z54.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z54.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28971 Z54.80000 E0.62825 F2400.00000
G1 X147.15897 Y151.85284 Z54.80000 E0.32019 F2400.00000
G1 X145.58023 Y161.05247 Z54.80000 E0.30803 F2400.00000
G1 X145.98801 Y160.92000 Z54.80000 E0.00707 F2400.00000
; Layers: 274
G0 X145.98801 Y160.92000 Z55.00000 F2400.00000
G1 X160.02800 Y174.60600 Z55.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z55.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z55.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z55.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z55.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z55.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z55.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z55.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z55.00000 E0.64704 F2400.00000
G1 X147.52600 Y151.95599 Z55.00000 E0.34687 F2400.00000
G1 X145.98801 Y160.92000 Z55.00000 E0.30013 F2400.00000
G1 X145.58023 Y161.05248 Z55.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z55.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z55.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z55.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z55.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z55.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z55.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z55.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z55.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z55.00000 E0.62825 F2400.00000
G1 X147.15196 Y151.89183 Z55.00000 E0.32150 F2400.00000
G1 X145.58023 Y161.05248 Z55.00000 E0.30672 F2400.00000
G1 X145.98801 Y160.92000 Z55.00000 E0.00707 F2400.00000
; Layers: 275
G0 X145.98801 Y160.92000 Z55.20000 F2400.00000
G1 X160.02800 Y174.60600 Z55.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z55.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z55.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z55.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z55.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z55.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z55.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z55.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z55.20000 E0.64704 F2400.00000
G1 X147.51900 Y151.99500 Z55.20000 E0.34818 F2400.00000
G1 X145.98801 Y160.92000 Z55.20000 E0.29883 F2400.00000
G1 X145.58024 Y161.05248 Z55.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z55.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z55.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z55.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z55.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z55.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z55.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z55.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z55.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z55.20000 E0.62825 F2400.00000
G1 X147.14496 Y151.93083 Z55.20000 E0.32280 F2400.00000
G1 X145.58024 Y161.05248 Z55.20000 E0.30541 F2400.00000
G1 X145.98801 Y160.92000 Z55.20000 E0.00707 F2400.00000
; Layers: 276
G0 X145.98801 Y160.92000 Z55.40000 F2400.00000
G1 X160.02800 Y174.60600 Z55.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z55.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z55.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z55.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z55.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z55.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z55.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z55.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z55.40000 E0.64704 F2400.00000
G1 X147.51199 Y152.03500 Z55.40000 E0.34952 F2400.00000
G1 X145.98801 Y160.92000 Z55.40000 E0.29749 F2400.00000
G1 X145.58024 Y161.05248 Z55.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z55.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z55.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z55.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z55.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z55.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z55.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z55.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z55.40000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z55.40000 E0.62825 F2400.00000
G1 X147.13796 Y151.97084 Z55.40000 E0.32414 F2400.00000
G1 X145.58024 Y161.05248 Z55.40000 E0.30407 F2400.00000
G1 X145.98801 Y160.92000 Z55.40000 E0.00707 F2400.00000
; Layers: 277
G0 X145.98801 Y160.92000 Z55.60000 F2400.00000
G1 X160.02800 Y174.60600 Z55.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z55.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z55.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z55.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z55.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z55.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z55.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z55.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z55.60000 E0.64704 F2400.00000
G1 X147.50600 Y152.07401 Z55.60000 E0.35082 F2400.00000
G1 X145.98801 Y160.92000 Z55.60000 E0.29618 F2400.00000
G1 X145.58023 Y161.05247 Z55.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z55.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z55.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z55.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z55.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z55.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z55.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z55.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z55.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z55.60000 E0.62825 F2400.00000
G1 X147.13196 Y152.00984 Z55.60000 E0.32545 F2400.00000
G1 X145.58023 Y161.05247 Z55.60000 E0.30277 F2400.00000
G1 X145.98801 Y160.92000 Z55.60000 E0.00707 F2400.00000
; Layers: 278
G0 X145.98801 Y160.92000 Z55.80000 F2400.00000
G1 X160.02800 Y174.60600 Z55.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z55.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z55.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z55.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z55.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z55.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z55.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z55.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z55.80000 E0.64704 F2400.00000
G1 X147.49899 Y152.11301 Z55.80000 E0.35213 F2400.00000
G1 X145.98801 Y160.92000 Z55.80000 E0.29488 F2400.00000
G1 X145.58023 Y161.05248 Z55.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z55.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z55.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z55.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z55.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z55.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z55.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z55.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z55.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z55.80000 E0.62825 F2400.00000
G1 X147.12496 Y152.04884 Z55.80000 E0.32675 F2400.00000
G1 X145.58023 Y161.05248 Z55.80000 E0.30146 F2400.00000
G1 X145.98801 Y160.92000 Z55.80000 E0.00707 F2400.00000
; Layers: 279
G0 X145.98801 Y160.92000 Z56.00000 F2400.00000
G1 X160.02800 Y174.60600 Z56.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z56.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z56.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z56.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z56.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z56.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z56.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z56.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z56.00000 E0.64704 F2400.00000
G1 X147.49200 Y152.15199 Z56.00000 E0.35344 F2400.00000
G1 X145.98801 Y160.92000 Z56.00000 E0.29357 F2400.00000
G1 X145.58024 Y161.05248 Z56.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z56.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z56.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z56.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z56.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z56.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z56.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z56.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z56.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z56.00000 E0.62825 F2400.00000
G1 X147.11797 Y152.08783 Z56.00000 E0.32806 F2400.00000
G1 X145.58024 Y161.05248 Z56.00000 E0.30015 F2400.00000
G1 X145.98801 Y160.92000 Z56.00000 E0.00707 F2400.00000
; Layers: 280
G0 X145.98801 Y160.92000 Z56.20000 F2400.00000
G1 X160.02800 Y174.60600 Z56.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z56.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z56.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z56.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z56.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z56.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z56.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z56.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z56.20000 E0.64704 F2400.00000
G1 X147.48500 Y152.19200 Z56.20000 E0.35478 F2400.00000
G1 X145.98801 Y160.92000 Z56.20000 E0.29223 F2400.00000
G1 X145.58024 Y161.05249 Z56.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z56.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z56.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z56.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z56.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z56.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z56.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z56.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z56.20000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z56.20000 E0.62825 F2400.00000
G1 X147.11096 Y152.12784 Z56.20000 E0.32940 F2400.00000
G1 X145.58024 Y161.05249 Z56.20000 E0.29881 F2400.00000
G1 X145.98801 Y160.92000 Z56.20000 E0.00707 F2400.00000
; Layers: 281
G0 X145.98801 Y160.92000 Z56.40000 F2400.00000
G1 X160.02800 Y174.60600 Z56.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z56.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z56.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z56.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z56.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z56.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z56.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z56.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z56.40000 E0.64704 F2400.00000
G1 X147.47900 Y152.23100 Z56.40000 E0.35608 F2400.00000
G1 X145.98801 Y160.92000 Z56.40000 E0.29093 F2400.00000
G1 X145.58023 Y161.05247 Z56.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z56.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z56.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z56.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z56.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z56.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z56.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z56.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z56.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z56.40000 E0.62825 F2400.00000
G1 X147.10497 Y152.16684 Z56.40000 E0.33070 F2400.00000
G1 X145.58023 Y161.05247 Z56.40000 E0.29751 F2400.00000
G1 X145.98801 Y160.92000 Z56.40000 E0.00707 F2400.00000
; Layers: 282
G0 X145.98801 Y160.92000 Z56.60000 F2400.00000
G1 X160.02800 Y174.60600 Z56.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z56.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z56.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z56.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z56.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z56.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z56.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z56.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z56.60000 E0.64704 F2400.00000
G1 X147.47200 Y152.27000 Z56.60000 E0.35739 F2400.00000
G1 X145.98801 Y160.92000 Z56.60000 E0.28962 F2400.00000
G1 X145.58023 Y161.05248 Z56.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z56.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z56.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z56.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z56.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z56.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z56.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z56.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z56.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z56.60000 E0.62825 F2400.00000
G1 X147.09796 Y152.20584 Z56.60000 E0.33201 F2400.00000
G1 X145.58023 Y161.05248 Z56.60000 E0.29620 F2400.00000
G1 X145.98801 Y160.92000 Z56.60000 E0.00707 F2400.00000
; Layers: 283
G0 X145.98801 Y160.92000 Z56.80000 F2400.00000
G1 X160.02800 Y174.60600 Z56.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z56.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z56.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z56.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z56.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z56.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z56.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z56.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z56.80000 E0.64704 F2400.00000
G1 X147.46500 Y152.30901 Z56.80000 E0.35869 F2400.00000
G1 X145.98801 Y160.92000 Z56.80000 E0.28831 F2400.00000
G1 X145.58024 Y161.05248 Z56.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z56.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z56.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z56.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z56.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z56.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z56.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z56.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z56.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z56.80000 E0.62825 F2400.00000
G1 X147.09096 Y152.24484 Z56.80000 E0.33332 F2400.00000
G1 X145.58024 Y161.05248 Z56.80000 E0.29490 F2400.00000
G1 X145.98801 Y160.92000 Z56.80000 E0.00707 F2400.00000
; Layers: 284
G0 X145.98801 Y160.92000 Z57.00000 F2400.00000
G1 X160.02800 Y174.60600 Z57.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z57.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z57.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z57.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z57.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z57.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z57.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z57.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z57.00000 E0.64704 F2400.00000
G1 X147.45799 Y152.34900 Z57.00000 E0.36003 F2400.00000
G1 X145.98801 Y160.92000 Z57.00000 E0.28697 F2400.00000
G1 X145.58024 Y161.05249 Z57.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z57.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z57.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z57.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z57.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z57.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z57.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z57.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z57.00000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z57.00000 E0.62825 F2400.00000
G1 X147.08396 Y152.28484 Z57.00000 E0.33466 F2400.00000
G1 X145.58024 Y161.05249 Z57.00000 E0.29356 F2400.00000
G1 X145.98801 Y160.92000 Z57.00000 E0.00707 F2400.00000
; Layers: 285
G0 X145.98801 Y160.92000 Z57.20000 F2400.00000
G1 X160.02800 Y174.60600 Z57.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z57.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z57.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z57.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z57.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z57.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z57.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z57.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z57.20000 E0.64704 F2400.00000
G1 X147.45200 Y152.38800 Z57.20000 E0.36134 F2400.00000
G1 X145.98801 Y160.92000 Z57.20000 E0.28567 F2400.00000
G1 X145.58023 Y161.05247 Z57.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z57.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z57.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z57.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z57.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z57.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z57.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z57.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z57.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z57.20000 E0.62825 F2400.00000
G1 X147.07796 Y152.32383 Z57.20000 E0.33596 F2400.00000
G1 X145.58023 Y161.05247 Z57.20000 E0.29225 F2400.00000
G1 X145.98801 Y160.92000 Z57.20000 E0.00707 F2400.00000
; Layers: 286
G0 X145.98801 Y160.92000 Z57.40000 F2400.00000
G1 X160.02800 Y174.60600 Z57.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z57.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z57.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z57.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z57.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z57.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z57.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z57.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z57.40000 E0.64704 F2400.00000
G1 X147.44501 Y152.42700 Z57.40000 E0.36264 F2400.00000
G1 X145.98801 Y160.92000 Z57.40000 E0.28436 F2400.00000
G1 X145.58024 Y161.05248 Z57.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z57.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z57.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z57.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z57.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z57.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z57.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z57.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z57.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z57.40000 E0.62825 F2400.00000
G1 X147.07097 Y152.36284 Z57.40000 E0.33727 F2400.00000
G1 X145.58024 Y161.05248 Z57.40000 E0.29095 F2400.00000
G1 X145.98801 Y160.92000 Z57.40000 E0.00707 F2400.00000
; Layers: 287
G0 X145.98801 Y160.92000 Z57.60000 F2400.00000
G1 X160.02800 Y174.60600 Z57.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z57.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z57.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z57.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z57.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z57.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z57.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z57.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z57.60000 E0.64704 F2400.00000
G1 X147.43800 Y152.46700 Z57.60000 E0.36398 F2400.00000
G1 X145.98801 Y160.92000 Z57.60000 E0.28302 F2400.00000
G1 X145.58024 Y161.05248 Z57.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z57.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z57.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z57.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z57.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z57.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z57.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z57.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z57.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z57.60000 E0.62825 F2400.00000
G1 X147.06397 Y152.40283 Z57.60000 E0.33861 F2400.00000
G1 X145.58024 Y161.05248 Z57.60000 E0.28961 F2400.00000
G1 X145.98801 Y160.92000 Z57.60000 E0.00707 F2400.00000
; Layers: 288
G0 X145.98801 Y160.92000 Z57.80000 F2400.00000
G1 X160.02800 Y174.60600 Z57.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z57.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z57.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z57.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z57.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z57.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z57.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z57.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z57.80000 E0.64704 F2400.00000
G1 X147.43100 Y152.50600 Z57.80000 E0.36529 F2400.00000
G1 X145.98801 Y160.92000 Z57.80000 E0.28172 F2400.00000
G1 X145.58024 Y161.05249 Z57.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z57.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z57.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z57.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z57.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z57.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z57.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z57.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z57.80000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z57.80000 E0.62824 F2400.00000
G1 X147.05696 Y152.44183 Z57.80000 E0.33991 F2400.00000
G1 X145.58024 Y161.05249 Z57.80000 E0.28830 F2400.00000
G1 X145.98801 Y160.92000 Z57.80000 E0.00707 F2400.00000
; Layers: 289
G0 X145.98801 Y160.92000 Z58.00000 F2400.00000
G1 X160.02800 Y174.60600 Z58.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z58.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z58.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z58.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z58.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z58.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z58.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z58.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z58.00000 E0.64704 F2400.00000
G1 X147.42500 Y152.54500 Z58.00000 E0.36659 F2400.00000
G1 X145.98801 Y160.92000 Z58.00000 E0.28041 F2400.00000
G1 X145.58023 Y161.05247 Z58.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z58.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z58.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z58.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z58.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z58.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z58.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z58.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z58.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z58.00000 E0.62825 F2400.00000
G1 X147.05097 Y152.48083 Z58.00000 E0.34122 F2400.00000
G1 X145.58023 Y161.05247 Z58.00000 E0.28700 F2400.00000
G1 X145.98801 Y160.92000 Z58.00000 E0.00707 F2400.00000
; Layers: 290
G0 X145.98801 Y160.92000 Z58.20000 F2400.00000
G1 X160.02800 Y174.60600 Z58.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z58.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z58.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z58.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z58.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z58.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z58.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z58.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z58.20000 E0.64704 F2400.00000
G1 X147.41800 Y152.58400 Z58.20000 E0.36790 F2400.00000
G1 X145.98801 Y160.92000 Z58.20000 E0.27911 F2400.00000
G1 X145.58024 Y161.05248 Z58.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z58.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z58.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z58.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z58.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z58.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z58.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z58.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z58.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z58.20000 E0.62825 F2400.00000
G1 X147.04396 Y152.51983 Z58.20000 E0.34252 F2400.00000
G1 X145.58024 Y161.05248 Z58.20000 E0.28569 F2400.00000
G1 X145.98801 Y160.92000 Z58.20000 E0.00707 F2400.00000
; Layers: 291
G0 X145.98801 Y160.92000 Z58.40000 F2400.00000
G1 X160.02800 Y174.60600 Z58.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z58.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z58.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z58.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z58.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z58.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z58.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z58.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z58.40000 E0.64704 F2400.00000
G1 X147.41100 Y152.62399 Z58.40000 E0.36924 F2400.00000
G1 X145.98801 Y160.92000 Z58.40000 E0.27777 F2400.00000
G1 X145.58024 Y161.05248 Z58.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z58.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z58.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z58.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z58.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z58.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z58.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z58.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z58.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z58.40000 E0.62825 F2400.00000
G1 X147.03696 Y152.55983 Z58.40000 E0.34386 F2400.00000
G1 X145.58024 Y161.05248 Z58.40000 E0.28435 F2400.00000
G1 X145.98801 Y160.92000 Z58.40000 E0.00707 F2400.00000
; Layers: 292
G0 X145.98801 Y160.92000 Z58.60000 F2400.00000
G1 X160.02800 Y174.60600 Z58.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z58.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z58.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z58.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z58.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z58.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z58.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z58.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z58.60000 E0.64704 F2400.00000
G1 X147.40500 Y152.66299 Z58.60000 E0.37054 F2400.00000
G1 X145.98801 Y160.92000 Z58.60000 E0.27646 F2400.00000
G1 X145.58023 Y161.05247 Z58.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z58.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z58.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z58.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z58.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z58.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z58.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z58.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z58.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z58.60000 E0.62825 F2400.00000
G1 X147.03096 Y152.59883 Z58.60000 E0.34517 F2400.00000
G1 X145.58023 Y161.05247 Z58.60000 E0.28305 F2400.00000
G1 X145.98801 Y160.92000 Z58.60000 E0.00707 F2400.00000
; Layers: 293
G0 X145.98801 Y160.92000 Z58.80000 F2400.00000
G1 X160.02800 Y174.60600 Z58.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z58.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z58.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z58.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z58.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z58.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z58.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z58.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z58.80000 E0.64704 F2400.00000
G1 X147.39799 Y152.70200 Z58.80000 E0.37185 F2400.00000
G1 X145.98801 Y160.92000 Z58.80000 E0.27516 F2400.00000
G1 X145.58023 Y161.05248 Z58.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z58.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z58.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z58.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z58.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z58.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z58.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z58.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z58.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z58.80000 E0.62825 F2400.00000
G1 X147.02396 Y152.63783 Z58.80000 E0.34647 F2400.00000
G1 X145.58023 Y161.05248 Z58.80000 E0.28174 F2400.00000
G1 X145.98801 Y160.92000 Z58.80000 E0.00707 F2400.00000
; Layers: 294
G0 X145.98801 Y160.92000 Z59.00000 F2400.00000
G1 X160.02800 Y174.60600 Z59.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z59.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z59.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z59.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z59.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z59.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z59.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z59.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z59.00000 E0.64704 F2400.00000
G1 X147.39101 Y152.74100 Z59.00000 E0.37316 F2400.00000
G1 X145.98801 Y160.92000 Z59.00000 E0.27385 F2400.00000
G1 X145.58024 Y161.05248 Z59.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z59.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z59.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z59.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z59.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z59.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z59.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z59.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z59.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z59.00000 E0.62825 F2400.00000
G1 X147.01697 Y152.67683 Z59.00000 E0.34778 F2400.00000
G1 X145.58024 Y161.05248 Z59.00000 E0.28043 F2400.00000
G1 X145.98801 Y160.92000 Z59.00000 E0.00707 F2400.00000
; Layers: 295
G0 X145.98801 Y160.92000 Z59.20000 F2400.00000
G1 X160.02800 Y174.60600 Z59.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z59.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z59.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z59.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z59.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z59.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z59.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z59.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z59.20000 E0.64704 F2400.00000
G1 X147.38400 Y152.78101 Z59.20000 E0.37450 F2400.00000
G1 X145.98801 Y160.92000 Z59.20000 E0.27251 F2400.00000
G1 X145.58024 Y161.05248 Z59.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z59.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z59.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z59.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z59.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z59.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z59.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z59.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z59.20000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z59.20000 E0.62825 F2400.00000
G1 X147.00997 Y152.71684 Z59.20000 E0.34912 F2400.00000
G1 X145.58024 Y161.05248 Z59.20000 E0.27909 F2400.00000
G1 X145.98801 Y160.92000 Z59.20000 E0.00707 F2400.00000
; Layers: 296
G0 X145.98801 Y160.92000 Z59.40000 F2400.00000
G1 X160.02800 Y174.60600 Z59.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z59.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z59.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z59.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z59.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z59.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z59.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z59.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z59.40000 E0.64704 F2400.00000
G1 X147.37801 Y152.82001 Z59.40000 E0.37580 F2400.00000
G1 X145.98801 Y160.92000 Z59.40000 E0.27121 F2400.00000
G1 X145.58023 Y161.05247 Z59.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z59.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z59.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z59.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z59.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z59.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z59.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z59.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z59.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z59.40000 E0.62825 F2400.00000
G1 X147.00397 Y152.75584 Z59.40000 E0.35042 F2400.00000
G1 X145.58023 Y161.05247 Z59.40000 E0.27779 F2400.00000
G1 X145.98801 Y160.92000 Z59.40000 E0.00707 F2400.00000
; Layers: 297
G0 X145.98801 Y160.92000 Z59.60000 F2400.00000
G1 X160.02800 Y174.60600 Z59.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z59.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z59.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z59.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z59.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z59.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z59.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z59.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z59.60000 E0.64704 F2400.00000
G1 X147.37100 Y152.85899 Z59.60000 E0.37711 F2400.00000
G1 X145.98801 Y160.92000 Z59.60000 E0.26990 F2400.00000
G1 X145.58023 Y161.05248 Z59.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z59.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z59.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z59.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z59.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z59.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z59.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z59.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z59.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z59.60000 E0.62825 F2400.00000
G1 X146.99697 Y152.79483 Z59.60000 E0.35173 F2400.00000
G1 X145.58023 Y161.05248 Z59.60000 E0.27648 F2400.00000
G1 X145.98801 Y160.92000 Z59.60000 E0.00707 F2400.00000
; Layers: 298
G0 X145.98801 Y160.92000 Z59.80000 F2400.00000
G1 X160.02800 Y174.60600 Z59.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z59.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z59.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z59.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z59.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z59.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z59.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z59.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z59.80000 E0.64704 F2400.00000
G1 X147.36400 Y152.89799 Z59.80000 E0.37842 F2400.00000
G1 X145.98801 Y160.92000 Z59.80000 E0.26859 F2400.00000
G1 X145.58024 Y161.05248 Z59.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z59.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z59.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z59.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z59.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z59.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z59.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z59.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z59.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z59.80000 E0.62825 F2400.00000
G1 X146.98996 Y152.83383 Z59.80000 E0.35304 F2400.00000
G1 X145.58024 Y161.05248 Z59.80000 E0.27518 F2400.00000
G1 X145.98801 Y160.92000 Z59.80000 E0.00707 F2400.00000
; Layers: 299
G0 X145.98801 Y160.92000 Z60.00000 F2400.00000
G1 X160.02800 Y174.60600 Z60.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z60.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z60.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z60.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z60.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z60.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z60.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z60.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z60.00000 E0.64704 F2400.00000
G1 X147.35699 Y152.93800 Z60.00000 E0.37976 F2400.00000
G1 X145.98801 Y160.92000 Z60.00000 E0.26725 F2400.00000
G1 X145.58024 Y161.05249 Z60.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z60.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z60.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z60.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z60.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z60.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z60.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z60.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z60.00000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z60.00000 E0.62825 F2400.00000
G1 X146.98296 Y152.87384 Z60.00000 E0.35438 F2400.00000
G1 X145.58024 Y161.05249 Z60.00000 E0.27384 F2400.00000
G1 X145.98801 Y160.92000 Z60.00000 E0.00707 F2400.00000
; Layers: 300
G0 X145.98801 Y160.92000 Z60.20000 F2400.00000
G1 X160.02800 Y174.60600 Z60.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z60.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z60.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z60.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z60.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z60.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z60.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z60.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z60.20000 E0.64704 F2400.00000
G1 X147.35100 Y152.97701 Z60.20000 E0.38106 F2400.00000
G1 X145.98801 Y160.92000 Z60.20000 E0.26595 F2400.00000
G1 X145.58023 Y161.05247 Z60.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z60.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z60.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z60.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z60.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z60.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z60.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z60.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z60.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z60.20000 E0.62825 F2400.00000
G1 X146.97696 Y152.91284 Z60.20000 E0.35568 F2400.00000
G1 X145.58023 Y161.05247 Z60.20000 E0.27253 F2400.00000
G1 X145.98801 Y160.92000 Z60.20000 E0.00707 F2400.00000
; Layers: 301
G0 X145.98801 Y160.92000 Z60.40000 F2400.00000
G1 X160.02800 Y174.60600 Z60.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z60.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z60.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z60.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z60.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z60.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z60.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z60.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z60.40000 E0.64704 F2400.00000
G1 X147.34399 Y153.01601 Z60.40000 E0.38237 F2400.00000
G1 X145.98801 Y160.92000 Z60.40000 E0.26464 F2400.00000
G1 X145.58023 Y161.05248 Z60.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z60.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z60.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z60.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z60.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z60.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z60.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z60.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z60.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z60.40000 E0.62825 F2400.00000
G1 X146.96996 Y152.95184 Z60.40000 E0.35699 F2400.00000
G1 X145.58023 Y161.05248 Z60.40000 E0.27123 F2400.00000
G1 X145.98801 Y160.92000 Z60.40000 E0.00707 F2400.00000
; Layers: 302
G0 X145.98801 Y160.92000 Z60.60000 F2400.00000
G1 X160.02800 Y174.60600 Z60.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z60.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z60.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z60.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z60.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z60.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z60.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z60.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z60.60000 E0.64704 F2400.00000
G1 X147.33701 Y153.05600 Z60.60000 E0.38370 F2400.00000
G1 X145.98801 Y160.92000 Z60.60000 E0.26330 F2400.00000
G1 X145.58024 Y161.05248 Z60.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z60.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z60.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z60.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z60.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z60.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z60.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z60.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z60.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z60.60000 E0.62825 F2400.00000
G1 X146.96297 Y152.99184 Z60.60000 E0.35833 F2400.00000
G1 X145.58024 Y161.05248 Z60.60000 E0.26989 F2400.00000
G1 X145.98801 Y160.92000 Z60.60000 E0.00707 F2400.00000
; Layers: 303
G0 X145.98801 Y160.92000 Z60.80000 F2400.00000
G1 X160.02800 Y174.60600 Z60.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z60.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z60.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z60.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z60.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z60.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z60.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z60.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z60.80000 E0.64704 F2400.00000
G1 X147.33000 Y153.09500 Z60.80000 E0.38501 F2400.00000
G1 X145.98801 Y160.92000 Z60.80000 E0.26199 F2400.00000
G1 X145.58024 Y161.05249 Z60.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z60.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z60.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z60.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z60.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z60.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z60.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z60.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z60.80000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z60.80000 E0.62825 F2400.00000
G1 X146.95597 Y153.03084 Z60.80000 E0.35964 F2400.00000
G1 X145.58024 Y161.05249 Z60.80000 E0.26858 F2400.00000
G1 X145.98801 Y160.92000 Z60.80000 E0.00707 F2400.00000
; Layers: 304
G0 X145.98801 Y160.92000 Z61.00000 F2400.00000
G1 X160.02800 Y174.60600 Z61.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z61.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z61.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z61.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z61.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z61.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z61.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z61.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z61.00000 E0.64704 F2400.00000
G1 X147.32401 Y153.13400 Z61.00000 E0.38631 F2400.00000
G1 X145.98801 Y160.92000 Z61.00000 E0.26069 F2400.00000
G1 X145.58023 Y161.05247 Z61.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z61.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z61.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z61.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z61.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z61.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z61.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z61.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z61.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z61.00000 E0.62825 F2400.00000
G1 X146.94997 Y153.06984 Z61.00000 E0.36094 F2400.00000
G1 X145.58023 Y161.05247 Z61.00000 E0.26728 F2400.00000
G1 X145.98801 Y160.92000 Z61.00000 E0.00707 F2400.00000
; Layers: 305
G0 X145.98801 Y160.92000 Z61.20000 F2400.00000
G1 X160.02800 Y174.60600 Z61.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z61.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z61.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z61.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z61.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z61.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z61.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z61.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z61.20000 E0.64704 F2400.00000
G1 X147.31700 Y153.17300 Z61.20000 E0.38762 F2400.00000
G1 X145.98801 Y160.92000 Z61.20000 E0.25939 F2400.00000
G1 X145.58024 Y161.05248 Z61.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z61.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z61.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z61.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z61.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z61.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z61.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z61.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z61.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z61.20000 E0.62825 F2400.00000
G1 X146.94297 Y153.10884 Z61.20000 E0.36225 F2400.00000
G1 X145.58024 Y161.05248 Z61.20000 E0.26597 F2400.00000
G1 X145.98801 Y160.92000 Z61.20000 E0.00707 F2400.00000
; Layers: 306
G0 X145.98801 Y160.92000 Z61.40000 F2400.00000
G1 X160.02800 Y174.60600 Z61.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z61.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z61.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z61.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z61.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z61.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z61.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z61.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z61.40000 E0.64704 F2400.00000
G1 X147.31000 Y153.21300 Z61.40000 E0.38896 F2400.00000
G1 X145.98801 Y160.92000 Z61.40000 E0.25805 F2400.00000
G1 X145.58024 Y161.05248 Z61.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z61.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z61.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z61.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z61.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z61.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z61.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z61.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z61.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z61.40000 E0.62825 F2400.00000
G1 X146.93596 Y153.14883 Z61.40000 E0.36359 F2400.00000
G1 X145.58024 Y161.05248 Z61.40000 E0.26463 F2400.00000
G1 X145.98801 Y160.92000 Z61.40000 E0.00707 F2400.00000
; Layers: 307
G0 X145.98801 Y160.92000 Z61.60000 F2400.00000
G1 X160.02800 Y174.60600 Z61.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z61.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z61.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z61.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z61.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z61.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z61.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z61.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z61.60000 E0.64704 F2400.00000
G1 X147.30400 Y153.25200 Z61.60000 E0.39026 F2400.00000
G1 X145.98801 Y160.92000 Z61.60000 E0.25674 F2400.00000
G1 X145.58022 Y161.05247 Z61.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z61.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z61.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z61.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z61.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z61.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z61.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z61.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z61.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z61.60000 E0.62825 F2400.00000
G1 X146.92997 Y153.18783 Z61.60000 E0.36489 F2400.00000
G1 X145.58022 Y161.05247 Z61.60000 E0.26333 F2400.00000
G1 X145.98801 Y160.92000 Z61.60000 E0.00707 F2400.00000
; Layers: 308
G0 X145.98801 Y160.92000 Z61.80000 F2400.00000
G1 X160.02800 Y174.60600 Z61.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z61.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z61.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z61.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z61.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z61.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z61.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z61.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z61.80000 E0.64704 F2400.00000
G1 X147.29700 Y153.29100 Z61.80000 E0.39157 F2400.00000
G1 X145.98801 Y160.92000 Z61.80000 E0.25544 F2400.00000
G1 X145.58023 Y161.05247 Z61.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z61.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z61.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z61.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z61.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z61.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z61.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z61.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z61.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z61.80000 E0.62825 F2400.00000
G1 X146.92296 Y153.22683 Z61.80000 E0.36620 F2400.00000
G1 X145.58023 Y161.05247 Z61.80000 E0.26202 F2400.00000
G1 X145.98801 Y160.92000 Z61.80000 E0.00707 F2400.00000
; Layers: 309
G0 X145.98801 Y160.92000 Z62.00000 F2400.00000
G1 X160.02800 Y174.60600 Z62.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z62.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z62.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z62.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z62.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z62.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z62.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z62.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z62.00000 E0.64704 F2400.00000
G1 X147.28999 Y153.33000 Z62.00000 E0.39288 F2400.00000
G1 X145.98801 Y160.92000 Z62.00000 E0.25413 F2400.00000
G1 X145.58024 Y161.05248 Z62.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z62.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z62.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z62.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z62.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z62.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z62.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z62.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z62.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z62.00000 E0.62825 F2400.00000
G1 X146.91596 Y153.26584 Z62.00000 E0.36750 F2400.00000
G1 X145.58024 Y161.05248 Z62.00000 E0.26071 F2400.00000
G1 X145.98801 Y160.92000 Z62.00000 E0.00707 F2400.00000
; Layers: 310
G0 X145.98801 Y160.92000 Z62.20000 F2400.00000
G1 X160.02800 Y174.60600 Z62.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z62.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z62.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z62.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z62.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z62.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z62.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z62.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z62.20000 E0.64704 F2400.00000
G1 X147.28300 Y153.37000 Z62.20000 E0.39422 F2400.00000
G1 X145.98801 Y160.92000 Z62.20000 E0.25279 F2400.00000
G1 X145.58024 Y161.05248 Z62.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z62.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z62.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z62.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z62.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z62.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z62.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z62.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z62.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z62.20000 E0.62825 F2400.00000
G1 X146.90897 Y153.30583 Z62.20000 E0.36884 F2400.00000
G1 X145.58024 Y161.05248 Z62.20000 E0.25937 F2400.00000
G1 X145.98801 Y160.92000 Z62.20000 E0.00707 F2400.00000
; Layers: 311
G0 X145.98801 Y160.92000 Z62.40000 F2400.00000
G1 X160.02800 Y174.60600 Z62.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z62.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z62.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z62.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z62.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z62.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z62.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z62.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z62.40000 E0.64704 F2400.00000
G1 X147.27699 Y153.40900 Z62.40000 E0.39552 F2400.00000
G1 X145.98801 Y160.92000 Z62.40000 E0.25149 F2400.00000
G1 X145.58023 Y161.05247 Z62.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z62.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z62.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z62.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z62.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z62.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z62.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z62.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z62.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z62.40000 E0.62825 F2400.00000
G1 X146.90296 Y153.34483 Z62.40000 E0.37015 F2400.00000
G1 X145.58023 Y161.05247 Z62.40000 E0.25807 F2400.00000
G1 X145.98801 Y160.92000 Z62.40000 E0.00707 F2400.00000
; Layers: 312
G0 X145.98801 Y160.92000 Z62.60000 F2400.00000
G1 X160.02800 Y174.60600 Z62.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z62.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z62.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z62.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z62.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z62.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z62.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z62.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z62.60000 E0.64704 F2400.00000
G1 X147.27000 Y153.44800 Z62.60000 E0.39683 F2400.00000
G1 X145.98801 Y160.92000 Z62.60000 E0.25018 F2400.00000
G1 X145.58023 Y161.05248 Z62.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z62.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z62.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z62.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z62.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z62.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z62.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z62.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z62.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z62.60000 E0.62825 F2400.00000
G1 X146.89597 Y153.38383 Z62.60000 E0.37145 F2400.00000
G1 X145.58023 Y161.05248 Z62.60000 E0.25676 F2400.00000
G1 X145.98801 Y160.92000 Z62.60000 E0.00707 F2400.00000
; Layers: 313
G0 X145.98801 Y160.92000 Z62.80000 F2400.00000
G1 X160.02800 Y174.60600 Z62.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z62.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z62.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z62.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z62.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z62.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z62.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z62.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z62.80000 E0.64704 F2400.00000
G1 X147.26300 Y153.48801 Z62.80000 E0.39817 F2400.00000
G1 X145.98801 Y160.92000 Z62.80000 E0.24884 F2400.00000
G1 X145.58023 Y161.05248 Z62.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z62.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z62.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z62.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z62.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z62.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z62.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z62.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z62.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z62.80000 E0.62825 F2400.00000
G1 X146.88896 Y153.42384 Z62.80000 E0.37279 F2400.00000
G1 X145.58023 Y161.05248 Z62.80000 E0.25542 F2400.00000
G1 X145.98801 Y160.92000 Z62.80000 E0.00707 F2400.00000
; Layers: 314
G0 X145.98801 Y160.92000 Z63.00000 F2400.00000
G1 X160.02800 Y174.60600 Z63.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z63.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z63.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z63.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z63.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z63.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z63.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z63.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z63.00000 E0.64704 F2400.00000
G1 X147.25600 Y153.52699 Z63.00000 E0.39948 F2400.00000
G1 X145.98801 Y160.92000 Z63.00000 E0.24753 F2400.00000
G1 X145.58024 Y161.05249 Z63.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z63.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z63.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z63.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z63.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z63.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z63.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z63.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z63.00000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z63.00000 E0.62825 F2400.00000
G1 X146.88196 Y153.46283 Z63.00000 E0.37410 F2400.00000
G1 X145.58024 Y161.05249 Z63.00000 E0.25412 F2400.00000
G1 X145.98801 Y160.92000 Z63.00000 E0.00707 F2400.00000
; Layers: 315
G0 X145.98801 Y160.92000 Z63.20000 F2400.00000
G1 X160.02800 Y174.60600 Z63.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z63.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z63.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z63.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z63.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z63.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z63.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z63.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z63.20000 E0.64704 F2400.00000
G1 X147.25000 Y153.56599 Z63.20000 E0.40078 F2400.00000
G1 X145.98801 Y160.92000 Z63.20000 E0.24623 F2400.00000
G1 X145.58023 Y161.05247 Z63.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z63.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z63.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z63.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z63.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z63.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z63.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z63.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z63.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z63.20000 E0.62825 F2400.00000
G1 X146.87596 Y153.50183 Z63.20000 E0.37540 F2400.00000
G1 X145.58023 Y161.05247 Z63.20000 E0.25281 F2400.00000
G1 X145.98801 Y160.92000 Z63.20000 E0.00707 F2400.00000
; Layers: 316
G0 X145.98801 Y160.92000 Z63.40000 F2400.00000
G1 X160.02800 Y174.60600 Z63.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z63.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z63.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z63.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z63.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z63.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z63.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z63.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z63.40000 E0.64704 F2400.00000
G1 X147.24300 Y153.60500 Z63.40000 E0.40209 F2400.00000
G1 X145.98801 Y160.92000 Z63.40000 E0.24492 F2400.00000
G1 X145.58023 Y161.05248 Z63.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z63.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z63.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z63.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z63.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z63.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z63.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z63.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z63.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z63.40000 E0.62825 F2400.00000
G1 X146.86896 Y153.54083 Z63.40000 E0.37671 F2400.00000
G1 X145.58023 Y161.05248 Z63.40000 E0.25151 F2400.00000
G1 X145.98801 Y160.92000 Z63.40000 E0.00707 F2400.00000
; Layers: 317
G0 X145.98801 Y160.92000 Z63.60000 F2400.00000
G1 X160.02800 Y174.60600 Z63.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z63.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z63.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z63.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z63.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z63.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z63.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z63.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z63.60000 E0.64704 F2400.00000
G1 X147.23599 Y153.64500 Z63.60000 E0.40343 F2400.00000
G1 X145.98801 Y160.92000 Z63.60000 E0.24358 F2400.00000
G1 X145.58024 Y161.05248 Z63.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z63.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z63.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z63.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z63.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z63.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z63.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z63.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z63.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z63.60000 E0.62825 F2400.00000
G1 X146.86196 Y153.58084 Z63.60000 E0.37805 F2400.00000
G1 X145.58024 Y161.05248 Z63.60000 E0.25017 F2400.00000
G1 X145.98801 Y160.92000 Z63.60000 E0.00707 F2400.00000
; Layers: 318
G0 X145.98801 Y160.92000 Z63.80000 F2400.00000
G1 X160.02800 Y174.60600 Z63.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z63.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z63.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z63.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z63.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z63.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z63.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z63.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z63.80000 E0.64704 F2400.00000
G1 X147.22900 Y153.68401 Z63.80000 E0.40473 F2400.00000
G1 X145.98801 Y160.92000 Z63.80000 E0.24227 F2400.00000
G1 X145.58024 Y161.05249 Z63.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z63.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z63.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z63.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z63.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z63.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z63.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z63.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z63.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z63.80000 E0.62825 F2400.00000
G1 X146.85497 Y153.61984 Z63.80000 E0.37936 F2400.00000
G1 X145.58024 Y161.05249 Z63.80000 E0.24886 F2400.00000
G1 X145.98801 Y160.92000 Z63.80000 E0.00707 F2400.00000
; Layers: 319
G0 X145.98801 Y160.92000 Z64.00000 F2400.00000
G1 X160.02800 Y174.60600 Z64.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z64.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z64.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z64.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z64.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z64.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z64.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z64.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z64.00000 E0.64704 F2400.00000
G1 X147.22301 Y153.72301 Z64.00000 E0.40604 F2400.00000
G1 X145.98801 Y160.92000 Z64.00000 E0.24097 F2400.00000
G1 X145.58023 Y161.05247 Z64.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z64.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z64.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z64.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z64.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z64.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z64.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z64.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z64.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z64.00000 E0.62825 F2400.00000
G1 X146.84897 Y153.65884 Z64.00000 E0.38066 F2400.00000
G1 X145.58023 Y161.05247 Z64.00000 E0.24756 F2400.00000
G1 X145.98801 Y160.92000 Z64.00000 E0.00707 F2400.00000
; Layers: 320
G0 X145.98801 Y160.92000 Z64.20000 F2400.00000
G1 X160.02800 Y174.60600 Z64.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z64.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z64.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z64.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z64.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z64.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z64.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z64.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z64.20000 E0.64704 F2400.00000
G1 X147.21600 Y153.76199 Z64.20000 E0.40734 F2400.00000
G1 X145.98801 Y160.92000 Z64.20000 E0.23967 F2400.00000
G1 X145.58023 Y161.05248 Z64.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z64.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z64.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z64.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z64.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z64.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z64.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z64.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z64.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z64.20000 E0.62825 F2400.00000
G1 X146.84197 Y153.69783 Z64.20000 E0.38197 F2400.00000
G1 X145.58023 Y161.05248 Z64.20000 E0.24625 F2400.00000
G1 X145.98801 Y160.92000 Z64.20000 E0.00707 F2400.00000
; Layers: 321
G0 X145.98801 Y160.92000 Z64.40000 F2400.00000
G1 X160.02800 Y174.60600 Z64.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z64.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z64.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z64.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z64.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z64.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z64.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z64.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z64.40000 E0.64704 F2400.00000
G1 X147.20900 Y153.80200 Z64.40000 E0.40868 F2400.00000
G1 X145.98801 Y160.92000 Z64.40000 E0.23832 F2400.00000
G1 X145.58024 Y161.05248 Z64.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z64.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z64.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z64.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z64.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z64.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z64.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z64.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z64.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z64.40000 E0.62825 F2400.00000
G1 X146.83496 Y153.73784 Z64.40000 E0.38331 F2400.00000
G1 X145.58024 Y161.05248 Z64.40000 E0.24491 F2400.00000
G1 X145.98801 Y160.92000 Z64.40000 E0.00707 F2400.00000
; Layers: 322
G0 X145.98801 Y160.92000 Z64.60000 F2400.00000
G1 X160.02800 Y174.60600 Z64.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z64.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z64.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z64.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z64.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z64.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z64.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z64.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z64.60000 E0.64704 F2400.00000
G1 X147.20200 Y153.84100 Z64.60000 E0.40999 F2400.00000
G1 X145.98801 Y160.92000 Z64.60000 E0.23702 F2400.00000
G1 X145.58025 Y161.05249 Z64.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z64.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z64.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z64.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z64.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z64.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z64.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z64.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z64.60000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z64.60000 E0.62825 F2400.00000
G1 X146.82796 Y153.77684 Z64.60000 E0.38461 F2400.00000
G1 X145.58025 Y161.05249 Z64.60000 E0.24360 F2400.00000
G1 X145.98801 Y160.92000 Z64.60000 E0.00707 F2400.00000
; Layers: 323
G0 X145.98801 Y160.92000 Z64.80000 F2400.00000
G1 X160.02800 Y174.60600 Z64.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z64.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z64.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z64.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z64.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z64.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z64.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z64.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z64.80000 E0.64704 F2400.00000
G1 X147.19600 Y153.88000 Z64.80000 E0.41129 F2400.00000
G1 X145.98801 Y160.92000 Z64.80000 E0.23572 F2400.00000
G1 X145.58023 Y161.05247 Z64.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z64.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z64.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z64.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z64.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z64.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z64.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z64.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z64.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z64.80000 E0.62825 F2400.00000
G1 X146.82196 Y153.81584 Z64.80000 E0.38592 F2400.00000
G1 X145.58023 Y161.05247 Z64.80000 E0.24230 F2400.00000
G1 X145.98801 Y160.92000 Z64.80000 E0.00707 F2400.00000
; Layers: 324
G0 X145.98801 Y160.92000 Z65.00000 F2400.00000
G1 X160.02800 Y174.60600 Z65.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z65.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z65.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z65.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z65.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z65.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z65.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z65.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z65.00000 E0.64704 F2400.00000
G1 X147.18900 Y153.92000 Z65.00000 E0.41263 F2400.00000
G1 X145.98801 Y160.92000 Z65.00000 E0.23438 F2400.00000
G1 X145.58023 Y161.05248 Z65.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z65.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z65.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z65.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z65.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z65.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z65.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z65.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z65.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z65.00000 E0.62825 F2400.00000
G1 X146.81496 Y153.85583 Z65.00000 E0.38726 F2400.00000
G1 X145.58023 Y161.05248 Z65.00000 E0.24096 F2400.00000
G1 X145.98801 Y160.92000 Z65.00000 E0.00707 F2400.00000
; Layers: 325
G0 X145.98801 Y160.92000 Z65.20000 F2400.00000
G1 X160.02800 Y174.60600 Z65.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z65.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z65.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z65.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z65.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z65.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z65.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z65.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z65.20000 E0.64704 F2400.00000
G1 X147.18201 Y153.95900 Z65.20000 E0.41394 F2400.00000
G1 X145.98801 Y160.92000 Z65.20000 E0.23307 F2400.00000
G1 X145.58024 Y161.05248 Z65.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z65.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z65.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z65.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z65.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z65.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z65.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z65.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z65.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z65.20000 E0.62825 F2400.00000
G1 X146.80797 Y153.89484 Z65.20000 E0.38856 F2400.00000
G1 X145.58024 Y161.05248 Z65.20000 E0.23965 F2400.00000
G1 X145.98801 Y160.92000 Z65.20000 E0.00707 F2400.00000
; Layers: 326
G0 X145.98801 Y160.92000 Z65.40000 F2400.00000
G1 X160.02800 Y174.60600 Z65.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z65.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z65.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z65.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z65.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z65.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z65.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z65.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z65.40000 E0.64704 F2400.00000
G1 X147.17599 Y153.99800 Z65.40000 E0.41524 F2400.00000
G1 X145.98801 Y160.92000 Z65.40000 E0.23177 F2400.00000
G1 X145.58022 Y161.05247 Z65.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z65.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z65.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z65.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z65.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z65.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z65.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z65.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z65.40000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z65.40000 E0.62825 F2400.00000
G1 X146.80196 Y153.93383 Z65.40000 E0.38987 F2400.00000
G1 X145.58022 Y161.05247 Z65.40000 E0.23835 F2400.00000
G1 X145.98801 Y160.92000 Z65.40000 E0.00707 F2400.00000
; Layers: 327
G0 X145.98801 Y160.92000 Z65.60000 F2400.00000
G1 X160.02800 Y174.60600 Z65.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z65.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z65.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z65.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z65.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z65.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z65.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z65.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z65.60000 E0.64704 F2400.00000
G1 X147.16901 Y154.03700 Z65.60000 E0.41655 F2400.00000
G1 X145.98801 Y160.92000 Z65.60000 E0.23046 F2400.00000
G1 X145.58023 Y161.05247 Z65.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z65.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z65.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z65.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z65.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z65.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z65.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z65.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z65.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z65.60000 E0.62825 F2400.00000
G1 X146.79497 Y153.97283 Z65.60000 E0.39117 F2400.00000
G1 X145.58023 Y161.05247 Z65.60000 E0.23704 F2400.00000
G1 X145.98801 Y160.92000 Z65.60000 E0.00707 F2400.00000
; Layers: 328
G0 X145.98801 Y160.92000 Z65.80000 F2400.00000
G1 X160.02800 Y174.60600 Z65.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z65.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z65.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z65.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z65.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z65.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z65.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z65.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z65.80000 E0.64704 F2400.00000
G1 X147.16200 Y154.07700 Z65.80000 E0.41789 F2400.00000
G1 X145.98801 Y160.92000 Z65.80000 E0.22912 F2400.00000
G1 X145.58023 Y161.05248 Z65.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z65.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z65.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z65.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z65.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z65.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z65.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z65.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z65.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z65.80000 E0.62825 F2400.00000
G1 X146.78797 Y154.01283 Z65.80000 E0.39251 F2400.00000
G1 X145.58023 Y161.05248 Z65.80000 E0.23570 F2400.00000
G1 X145.98801 Y160.92000 Z65.80000 E0.00707 F2400.00000
; Layers: 329
G0 X145.98801 Y160.92000 Z66.00000 F2400.00000
G1 X160.02800 Y174.60600 Z66.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z66.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z66.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z66.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z66.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z66.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z66.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z66.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z66.00000 E0.64704 F2400.00000
G1 X147.15500 Y154.11600 Z66.00000 E0.41920 F2400.00000
G1 X145.98801 Y160.92000 Z66.00000 E0.22781 F2400.00000
G1 X145.58024 Y161.05249 Z66.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z66.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z66.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z66.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z66.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z66.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z66.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z66.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z66.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28975 Z66.00000 E0.62825 F2400.00000
G1 X146.78096 Y154.05183 Z66.00000 E0.39382 F2400.00000
G1 X145.58024 Y161.05249 Z66.00000 E0.23439 F2400.00000
G1 X145.98801 Y160.92000 Z66.00000 E0.00707 F2400.00000
; Layers: 330
G0 X145.98801 Y160.92000 Z66.20000 F2400.00000
G1 X160.02800 Y174.60600 Z66.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z66.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z66.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z66.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z66.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z66.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z66.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z66.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z66.20000 E0.64704 F2400.00000
G1 X147.14900 Y154.15500 Z66.20000 E0.42050 F2400.00000
G1 X145.98801 Y160.92000 Z66.20000 E0.22651 F2400.00000
G1 X145.58022 Y161.05247 Z66.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z66.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z66.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z66.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z66.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z66.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z66.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z66.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z66.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z66.20000 E0.62825 F2400.00000
G1 X146.77497 Y154.09083 Z66.20000 E0.39512 F2400.00000
G1 X145.58022 Y161.05247 Z66.20000 E0.23309 F2400.00000
G1 X145.98801 Y160.92000 Z66.20000 E0.00707 F2400.00000
; Layers: 331
G0 X145.98801 Y160.92000 Z66.40000 F2400.00000
G1 X160.02800 Y174.60600 Z66.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z66.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z66.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z66.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z66.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z66.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z66.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z66.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z66.40000 E0.64704 F2400.00000
G1 X147.14200 Y154.19400 Z66.40000 E0.42181 F2400.00000
G1 X145.98801 Y160.92000 Z66.40000 E0.22520 F2400.00000
G1 X145.58023 Y161.05248 Z66.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z66.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z66.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z66.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z66.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z66.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z66.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z66.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z66.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z66.40000 E0.62825 F2400.00000
G1 X146.76796 Y154.12983 Z66.40000 E0.39643 F2400.00000
G1 X145.58023 Y161.05248 Z66.40000 E0.23179 F2400.00000
G1 X145.98801 Y160.92000 Z66.40000 E0.00707 F2400.00000
; Layers: 332
G0 X145.98801 Y160.92000 Z66.60000 F2400.00000
G1 X160.02800 Y174.60600 Z66.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z66.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z66.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z66.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z66.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z66.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z66.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z66.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z66.60000 E0.64704 F2400.00000
G1 X147.13499 Y154.23399 Z66.60000 E0.42315 F2400.00000
G1 X145.98801 Y160.92000 Z66.60000 E0.22386 F2400.00000
G1 X145.58024 Y161.05248 Z66.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z66.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z66.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z66.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z66.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z66.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z66.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z66.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z66.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z66.60000 E0.62825 F2400.00000
G1 X146.76096 Y154.16983 Z66.60000 E0.39777 F2400.00000
G1 X145.58024 Y161.05248 Z66.60000 E0.23045 F2400.00000
G1 X145.98801 Y160.92000 Z66.60000 E0.00707 F2400.00000
; Layers: 333
G0 X145.98801 Y160.92000 Z66.80000 F2400.00000
G1 X160.02800 Y174.60600 Z66.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z66.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z66.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z66.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z66.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z66.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z66.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z66.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z66.80000 E0.64704 F2400.00000
G1 X147.12801 Y154.27299 Z66.80000 E0.42445 F2400.00000
G1 X145.98801 Y160.92000 Z66.80000 E0.22255 F2400.00000
G1 X145.58024 Y161.05249 Z66.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z66.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z66.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z66.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z66.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z66.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z66.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z66.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z66.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z66.80000 E0.62825 F2400.00000
G1 X146.75397 Y154.20883 Z66.80000 E0.39908 F2400.00000
G1 X145.58024 Y161.05249 Z66.80000 E0.22914 F2400.00000
G1 X145.98801 Y160.92000 Z66.80000 E0.00707 F2400.00000
; Layers: 334
G0 X145.98801 Y160.92000 Z67.00000 F2400.00000
G1 X160.02800 Y174.60600 Z67.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z67.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z67.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z67.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z67.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z67.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z67.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z67.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z67.00000 E0.64704 F2400.00000
G1 X147.12199 Y154.31200 Z67.00000 E0.42576 F2400.00000
G1 X145.98801 Y160.92000 Z67.00000 E0.22125 F2400.00000
G1 X145.58023 Y161.05247 Z67.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z67.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z67.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z67.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z67.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z67.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z67.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z67.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z67.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z67.00000 E0.62825 F2400.00000
G1 X146.74796 Y154.24783 Z67.00000 E0.40038 F2400.00000
G1 X145.58023 Y161.05247 Z67.00000 E0.22784 F2400.00000
G1 X145.98801 Y160.92000 Z67.00000 E0.00707 F2400.00000
; Layers: 335
G0 X145.98801 Y160.92000 Z67.20000 F2400.00000
G1 X160.02800 Y174.60600 Z67.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z67.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z67.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z67.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z67.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z67.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z67.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z67.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z67.20000 E0.64704 F2400.00000
G1 X147.11501 Y154.35201 Z67.20000 E0.42710 F2400.00000
G1 X145.98801 Y160.92000 Z67.20000 E0.21991 F2400.00000
G1 X145.58023 Y161.05247 Z67.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z67.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z67.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z67.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z67.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z67.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z67.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z67.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z67.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z67.20000 E0.62825 F2400.00000
G1 X146.74097 Y154.28784 Z67.20000 E0.40172 F2400.00000
G1 X145.58023 Y161.05247 Z67.20000 E0.22650 F2400.00000
G1 X145.98801 Y160.92000 Z67.20000 E0.00707 F2400.00000
; Layers: 336
G0 X145.98801 Y160.92000 Z67.40000 F2400.00000
G1 X160.02800 Y174.60600 Z67.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z67.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z67.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z67.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z67.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z67.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z67.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z67.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z67.40000 E0.64704 F2400.00000
G1 X147.10800 Y154.39101 Z67.40000 E0.42840 F2400.00000
G1 X145.98801 Y160.92000 Z67.40000 E0.21860 F2400.00000
G1 X145.58024 Y161.05248 Z67.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z67.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z67.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z67.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z67.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z67.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z67.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z67.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z67.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z67.40000 E0.62825 F2400.00000
G1 X146.73397 Y154.32684 Z67.40000 E0.40303 F2400.00000
G1 X145.58024 Y161.05248 Z67.40000 E0.22519 F2400.00000
G1 X145.98801 Y160.92000 Z67.40000 E0.00707 F2400.00000
; Layers: 337
G0 X145.98801 Y160.92000 Z67.60000 F2400.00000
G1 X160.02800 Y174.60600 Z67.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z67.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z67.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z67.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z67.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z67.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z67.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z67.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z67.60000 E0.64704 F2400.00000
G1 X147.10100 Y154.42999 Z67.60000 E0.42971 F2400.00000
G1 X145.98801 Y160.92000 Z67.60000 E0.21730 F2400.00000
G1 X145.58025 Y161.05249 Z67.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z67.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z67.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z67.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z67.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z67.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z67.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z67.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z67.60000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z67.60000 E0.62825 F2400.00000
G1 X146.72696 Y154.36583 Z67.60000 E0.40433 F2400.00000
G1 X145.58025 Y161.05249 Z67.60000 E0.22388 F2400.00000
G1 X145.98801 Y160.92000 Z67.60000 E0.00707 F2400.00000
; Layers: 338
G0 X145.98801 Y160.92000 Z67.80000 F2400.00000
G1 X160.02800 Y174.60600 Z67.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z67.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z67.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z67.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z67.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z67.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z67.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z67.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z67.80000 E0.64704 F2400.00000
G1 X147.09500 Y154.46899 Z67.80000 E0.43101 F2400.00000
G1 X145.98801 Y160.92000 Z67.80000 E0.21599 F2400.00000
G1 X145.58023 Y161.05247 Z67.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z67.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z67.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z67.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z67.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z67.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z67.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z67.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z67.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z67.80000 E0.62825 F2400.00000
G1 X146.72097 Y154.40482 Z67.80000 E0.40564 F2400.00000
G1 X145.58023 Y161.05247 Z67.80000 E0.22258 F2400.00000
G1 X145.98801 Y160.92000 Z67.80000 E0.00707 F2400.00000
; Layers: 339
G0 X145.98801 Y160.92000 Z68.00000 F2400.00000
G1 X160.02800 Y174.60600 Z68.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z68.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z68.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z68.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z68.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z68.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z68.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z68.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z68.00000 E0.64704 F2400.00000
G1 X147.08800 Y154.50900 Z68.00000 E0.43235 F2400.00000
G1 X145.98801 Y160.92000 Z68.00000 E0.21465 F2400.00000
G1 X145.58023 Y161.05248 Z68.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z68.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z68.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z68.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z68.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z68.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z68.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z68.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z68.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z68.00000 E0.62825 F2400.00000
G1 X146.71396 Y154.44483 Z68.00000 E0.40698 F2400.00000
G1 X145.58023 Y161.05248 Z68.00000 E0.22124 F2400.00000
G1 X145.98801 Y160.92000 Z68.00000 E0.00707 F2400.00000
; Layers: 340
G0 X145.98801 Y160.92000 Z68.20000 F2400.00000
G1 X160.02800 Y174.60600 Z68.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z68.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z68.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z68.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z68.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z68.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z68.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z68.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z68.20000 E0.64704 F2400.00000
G1 X147.08099 Y154.54800 Z68.20000 E0.43366 F2400.00000
G1 X145.98801 Y160.92000 Z68.20000 E0.21335 F2400.00000
G1 X145.58024 Y161.05248 Z68.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z68.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z68.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z68.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z68.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z68.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z68.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z68.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z68.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z68.20000 E0.62825 F2400.00000
G1 X146.70696 Y154.48384 Z68.20000 E0.40828 F2400.00000
G1 X145.58024 Y161.05248 Z68.20000 E0.21993 F2400.00000
G1 X145.98801 Y160.92000 Z68.20000 E0.00707 F2400.00000
; Layers: 341
G0 X145.98801 Y160.92000 Z68.40000 F2400.00000
G1 X160.02800 Y174.60600 Z68.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z68.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z68.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z68.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z68.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z68.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z68.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z68.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z68.40000 E0.64704 F2400.00000
G1 X147.07401 Y154.58701 Z68.40000 E0.43497 F2400.00000
G1 X145.98801 Y160.92000 Z68.40000 E0.21204 F2400.00000
G1 X145.58025 Y161.05249 Z68.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z68.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z68.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z68.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z68.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z68.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z68.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z68.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z68.40000 E0.62825 F2400.00000
G1 X148.79891 Y142.28975 Z68.40000 E0.62825 F2400.00000
G1 X146.69997 Y154.52285 Z68.40000 E0.40959 F2400.00000
G1 X145.58025 Y161.05249 Z68.40000 E0.21862 F2400.00000
G1 X145.98801 Y160.92000 Z68.40000 E0.00707 F2400.00000
; Layers: 342
G0 X145.98801 Y160.92000 Z68.60000 F2400.00000
G1 X160.02800 Y174.60600 Z68.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z68.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z68.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z68.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z68.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z68.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z68.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z68.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z68.60000 E0.64704 F2400.00000
G1 X147.06799 Y154.62601 Z68.60000 E0.43627 F2400.00000
G1 X145.98801 Y160.92000 Z68.60000 E0.21074 F2400.00000
G1 X145.58023 Y161.05247 Z68.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z68.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z68.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z68.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z68.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z68.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z68.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z68.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z68.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z68.60000 E0.62825 F2400.00000
G1 X146.69396 Y154.56184 Z68.60000 E0.41089 F2400.00000
G1 X145.58023 Y161.05247 Z68.60000 E0.21732 F2400.00000
G1 X145.98801 Y160.92000 Z68.60000 E0.00707 F2400.00000
; Layers: 343
G0 X145.98801 Y160.92000 Z68.80000 F2400.00000
G1 X160.02800 Y174.60600 Z68.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z68.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z68.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z68.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z68.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z68.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z68.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z68.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z68.80000 E0.64704 F2400.00000
G1 X147.06100 Y154.66600 Z68.80000 E0.43761 F2400.00000
G1 X145.98801 Y160.92000 Z68.80000 E0.20940 F2400.00000
G1 X145.58023 Y161.05248 Z68.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z68.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z68.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z68.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z68.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z68.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z68.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z68.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z68.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z68.80000 E0.62825 F2400.00000
G1 X146.68697 Y154.60183 Z68.80000 E0.41223 F2400.00000
G1 X145.58023 Y161.05248 Z68.80000 E0.21598 F2400.00000
G1 X145.98801 Y160.92000 Z68.80000 E0.00707 F2400.00000
; Layers: 344
G0 X145.98801 Y160.92000 Z69.00000 F2400.00000
G1 X160.02800 Y174.60600 Z69.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z69.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z69.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z69.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z69.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z69.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z69.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z69.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z69.00000 E0.64704 F2400.00000
G1 X147.05400 Y154.70500 Z69.00000 E0.43892 F2400.00000
G1 X145.98801 Y160.92000 Z69.00000 E0.20809 F2400.00000
G1 X145.58024 Y161.05248 Z69.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z69.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z69.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z69.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z69.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z69.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z69.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z69.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z69.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z69.00000 E0.62825 F2400.00000
G1 X146.67996 Y154.64084 Z69.00000 E0.41354 F2400.00000
G1 X145.58024 Y161.05248 Z69.00000 E0.21467 F2400.00000
G1 X145.98801 Y160.92000 Z69.00000 E0.00707 F2400.00000
; Layers: 345
G0 X145.98801 Y160.92000 Z69.20000 F2400.00000
G1 X160.02800 Y174.60600 Z69.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z69.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z69.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z69.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z69.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z69.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z69.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z69.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z69.20000 E0.64704 F2400.00000
G1 X147.04800 Y154.74400 Z69.20000 E0.44022 F2400.00000
G1 X145.98801 Y160.92000 Z69.20000 E0.20679 F2400.00000
G1 X145.58022 Y161.05247 Z69.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z69.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z69.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z69.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z69.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z69.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z69.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z69.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z69.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z69.20000 E0.62825 F2400.00000
G1 X146.67397 Y154.67983 Z69.20000 E0.41484 F2400.00000
G1 X145.58022 Y161.05247 Z69.20000 E0.21337 F2400.00000
G1 X145.98801 Y160.92000 Z69.20000 E0.00707 F2400.00000
; Layers: 346
G0 X145.98801 Y160.92000 Z69.40000 F2400.00000
G1 X160.02800 Y174.60600 Z69.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z69.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z69.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z69.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z69.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z69.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z69.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z69.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z69.40000 E0.64704 F2400.00000
G1 X147.04100 Y154.78300 Z69.40000 E0.44153 F2400.00000
G1 X145.98801 Y160.92000 Z69.40000 E0.20548 F2400.00000
G1 X145.58023 Y161.05247 Z69.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z69.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z69.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z69.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z69.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z69.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z69.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z69.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z69.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z69.40000 E0.62825 F2400.00000
G1 X146.66696 Y154.71884 Z69.40000 E0.41615 F2400.00000
G1 X145.58023 Y161.05247 Z69.40000 E0.21206 F2400.00000
G1 X145.98801 Y160.92000 Z69.40000 E0.00707 F2400.00000
; Layers: 347
G0 X145.98801 Y160.92000 Z69.60000 F2400.00000
G1 X160.02800 Y174.60600 Z69.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z69.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z69.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z69.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z69.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z69.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z69.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z69.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z69.60000 E0.64704 F2400.00000
G1 X147.03400 Y154.82300 Z69.60000 E0.44287 F2400.00000
G1 X145.98801 Y160.92000 Z69.60000 E0.20414 F2400.00000
G1 X145.58023 Y161.05248 Z69.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z69.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z69.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z69.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z69.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z69.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z69.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z69.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z69.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z69.60000 E0.62825 F2400.00000
G1 X146.65996 Y154.75883 Z69.60000 E0.41749 F2400.00000
G1 X145.58023 Y161.05248 Z69.60000 E0.21072 F2400.00000
G1 X145.98801 Y160.92000 Z69.60000 E0.00707 F2400.00000
; Layers: 348
G0 X145.98801 Y160.92000 Z69.80000 F2400.00000
G1 X160.02800 Y174.60600 Z69.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z69.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z69.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z69.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z69.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z69.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z69.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z69.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z69.80000 E0.64704 F2400.00000
G1 X147.02699 Y154.86200 Z69.80000 E0.44417 F2400.00000
G1 X145.98801 Y160.92000 Z69.80000 E0.20283 F2400.00000
G1 X145.58024 Y161.05249 Z69.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z69.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z69.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z69.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z69.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z69.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z69.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z69.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z69.80000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z69.80000 E0.62825 F2400.00000
G1 X146.65296 Y154.79784 Z69.80000 E0.41880 F2400.00000
G1 X145.58024 Y161.05249 Z69.80000 E0.20942 F2400.00000
G1 X145.98801 Y160.92000 Z69.80000 E0.00707 F2400.00000
; Layers: 349
G0 X145.98801 Y160.92000 Z70.00000 F2400.00000
G1 X160.02800 Y174.60600 Z70.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z70.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z70.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z70.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z70.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z70.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z70.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z70.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z70.00000 E0.64704 F2400.00000
G1 X147.02100 Y154.90100 Z70.00000 E0.44548 F2400.00000
G1 X145.98801 Y160.92000 Z70.00000 E0.20153 F2400.00000
G1 X145.58022 Y161.05247 Z70.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z70.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z70.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z70.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z70.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z70.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z70.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z70.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z70.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z70.00000 E0.62825 F2400.00000
G1 X146.64696 Y154.83683 Z70.00000 E0.42010 F2400.00000
G1 X145.58022 Y161.05247 Z70.00000 E0.20811 F2400.00000
G1 X145.98801 Y160.92000 Z70.00000 E0.00707 F2400.00000
; Layers: 350
G0 X145.98801 Y160.92000 Z70.20000 F2400.00000
G1 X160.02800 Y174.60600 Z70.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z70.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z70.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z70.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z70.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z70.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z70.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z70.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z70.20000 E0.64704 F2400.00000
G1 X147.01401 Y154.94099 Z70.20000 E0.44682 F2400.00000
G1 X145.98801 Y160.92000 Z70.20000 E0.20019 F2400.00000
G1 X145.58023 Y161.05247 Z70.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z70.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z70.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z70.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z70.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z70.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z70.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z70.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z70.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z70.20000 E0.62825 F2400.00000
G1 X146.63997 Y154.87682 Z70.20000 E0.42144 F2400.00000
G1 X145.58023 Y161.05247 Z70.20000 E0.20678 F2400.00000
G1 X145.98801 Y160.92000 Z70.20000 E0.00707 F2400.00000
; Layers: 351
G0 X145.98801 Y160.92000 Z70.40000 F2400.00000
G1 X160.02800 Y174.60600 Z70.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z70.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z70.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z70.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z70.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z70.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z70.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z70.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z70.40000 E0.64704 F2400.00000
G1 X147.00700 Y154.98000 Z70.40000 E0.44812 F2400.00000
G1 X145.98801 Y160.92000 Z70.40000 E0.19888 F2400.00000
G1 X145.58024 Y161.05248 Z70.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z70.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z70.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z70.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z70.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z70.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z70.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z70.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z70.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z70.40000 E0.62825 F2400.00000
G1 X146.63297 Y154.91583 Z70.40000 E0.42275 F2400.00000
G1 X145.58024 Y161.05248 Z70.40000 E0.20547 F2400.00000
G1 X145.98801 Y160.92000 Z70.40000 E0.00707 F2400.00000
; Layers: 352
G0 X145.98801 Y160.92000 Z70.60000 F2400.00000
G1 X160.02800 Y174.60600 Z70.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z70.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z70.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z70.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z70.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z70.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z70.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z70.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z70.60000 E0.64704 F2400.00000
G1 X147.00000 Y155.01900 Z70.60000 E0.44943 F2400.00000
G1 X145.98801 Y160.92000 Z70.60000 E0.19758 F2400.00000
G1 X145.58024 Y161.05249 Z70.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z70.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z70.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z70.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z70.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z70.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z70.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z70.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z70.60000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z70.60000 E0.62825 F2400.00000
G1 X146.62596 Y154.95484 Z70.60000 E0.42405 F2400.00000
G1 X145.58024 Y161.05249 Z70.60000 E0.20416 F2400.00000
G1 X145.98801 Y160.92000 Z70.60000 E0.00707 F2400.00000
; Layers: 353
G0 X145.98801 Y160.92000 Z70.80000 F2400.00000
G1 X160.02800 Y174.60600 Z70.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z70.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z70.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z70.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z70.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z70.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z70.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z70.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z70.80000 E0.64704 F2400.00000
G1 X146.99400 Y155.05800 Z70.80000 E0.45073 F2400.00000
G1 X145.98801 Y160.92000 Z70.80000 E0.19627 F2400.00000
G1 X145.58022 Y161.05247 Z70.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z70.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z70.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z70.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z70.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z70.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z70.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z70.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z70.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z70.80000 E0.62825 F2400.00000
G1 X146.61997 Y154.99383 Z70.80000 E0.42536 F2400.00000
G1 X145.58022 Y161.05247 Z70.80000 E0.20286 F2400.00000
G1 X145.98801 Y160.92000 Z70.80000 E0.00707 F2400.00000
; Layers: 354
G0 X145.98801 Y160.92000 Z71.00000 F2400.00000
G1 X160.02800 Y174.60600 Z71.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z71.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z71.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z71.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z71.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z71.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z71.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z71.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z71.00000 E0.64704 F2400.00000
G1 X146.98700 Y155.09801 Z71.00000 E0.45207 F2400.00000
G1 X145.98801 Y160.92000 Z71.00000 E0.19493 F2400.00000
G1 X145.58023 Y161.05247 Z71.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z71.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z71.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z71.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z71.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z71.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z71.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z71.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z71.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z71.00000 E0.62825 F2400.00000
G1 X146.61296 Y155.03384 Z71.00000 E0.42670 F2400.00000
G1 X145.58023 Y161.05247 Z71.00000 E0.20152 F2400.00000
G1 X145.98801 Y160.92000 Z71.00000 E0.00707 F2400.00000
; Layers: 355
G0 X145.98801 Y160.92000 Z71.20000 F2400.00000
G1 X160.02800 Y174.60600 Z71.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z71.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z71.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z71.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z71.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z71.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z71.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z71.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z71.20000 E0.64704 F2400.00000
G1 X146.98000 Y155.13699 Z71.20000 E0.45338 F2400.00000
G1 X145.98801 Y160.92000 Z71.20000 E0.19363 F2400.00000
G1 X145.58024 Y161.05248 Z71.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z71.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z71.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z71.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z71.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z71.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z71.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z71.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z71.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z71.20000 E0.62825 F2400.00000
G1 X146.60596 Y155.07283 Z71.20000 E0.42800 F2400.00000
G1 X145.58024 Y161.05248 Z71.20000 E0.20021 F2400.00000
G1 X145.98801 Y160.92000 Z71.20000 E0.00707 F2400.00000
; Layers: 356
G0 X145.98801 Y160.92000 Z71.40000 F2400.00000
G1 X160.02800 Y174.60600 Z71.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z71.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z71.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z71.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z71.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z71.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z71.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z71.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z71.40000 E0.64704 F2400.00000
G1 X146.97301 Y155.17599 Z71.40000 E0.45469 F2400.00000
G1 X145.98801 Y160.92000 Z71.40000 E0.19232 F2400.00000
G1 X145.58025 Y161.05249 Z71.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z71.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z71.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z71.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z71.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z71.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z71.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z71.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z71.40000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z71.40000 E0.62825 F2400.00000
G1 X146.59897 Y155.11184 Z71.40000 E0.42931 F2400.00000
G1 X145.58025 Y161.05249 Z71.40000 E0.19890 F2400.00000
G1 X145.98801 Y160.92000 Z71.40000 E0.00707 F2400.00000
; Layers: 357
G0 X145.98801 Y160.92000 Z71.60000 F2400.00000
G1 X160.02800 Y174.60600 Z71.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z71.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z71.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z71.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z71.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z71.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z71.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z71.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z71.60000 E0.64704 F2400.00000
G1 X146.96700 Y155.21500 Z71.60000 E0.45599 F2400.00000
G1 X145.98801 Y160.92000 Z71.60000 E0.19102 F2400.00000
G1 X145.58023 Y161.05247 Z71.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z71.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z71.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z71.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z71.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z71.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z71.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z71.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z71.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z71.60000 E0.62825 F2400.00000
G1 X146.59296 Y155.15083 Z71.60000 E0.43061 F2400.00000
G1 X145.58023 Y161.05247 Z71.60000 E0.19760 F2400.00000
G1 X145.98801 Y160.92000 Z71.60000 E0.00707 F2400.00000
; Layers: 358
G0 X145.98801 Y160.92000 Z71.80000 F2400.00000
G1 X160.02800 Y174.60600 Z71.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z71.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z71.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z71.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z71.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z71.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z71.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z71.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z71.80000 E0.64704 F2400.00000
G1 X146.96001 Y155.25500 Z71.80000 E0.45733 F2400.00000
G1 X145.98801 Y160.92000 Z71.80000 E0.18968 F2400.00000
G1 X145.58023 Y161.05247 Z71.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z71.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z71.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z71.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z71.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z71.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z71.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z71.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z71.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z71.80000 E0.62825 F2400.00000
G1 X146.58597 Y155.19084 Z71.80000 E0.43195 F2400.00000
G1 X145.58023 Y161.05247 Z71.80000 E0.19626 F2400.00000
G1 X145.98801 Y160.92000 Z71.80000 E0.00707 F2400.00000
; Layers: 359
G0 X145.98801 Y160.92000 Z72.00000 F2400.00000
G1 X160.02800 Y174.60600 Z72.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z72.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z72.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z72.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z72.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z72.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z72.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z72.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z72.00000 E0.64704 F2400.00000
G1 X146.95300 Y155.29401 Z72.00000 E0.45864 F2400.00000
G1 X145.98801 Y160.92000 Z72.00000 E0.18837 F2400.00000
G1 X145.58024 Y161.05248 Z72.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z72.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z72.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z72.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z72.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z72.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z72.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z72.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z72.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z72.00000 E0.62825 F2400.00000
G1 X146.57897 Y155.22984 Z72.00000 E0.43326 F2400.00000
G1 X145.58024 Y161.05248 Z72.00000 E0.19495 F2400.00000
G1 X145.98801 Y160.92000 Z72.00000 E0.00707 F2400.00000
; Layers: 360
G0 X145.98801 Y160.92000 Z72.20000 F2400.00000
G1 X160.02800 Y174.60600 Z72.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z72.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z72.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z72.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z72.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z72.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z72.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z72.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z72.20000 E0.64704 F2400.00000
G1 X146.94701 Y155.33299 Z72.20000 E0.45994 F2400.00000
G1 X145.98801 Y160.92000 Z72.20000 E0.18707 F2400.00000
G1 X145.58022 Y161.05246 Z72.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z72.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z72.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z72.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z72.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z72.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z72.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z72.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z72.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z72.20000 E0.62825 F2400.00000
G1 X146.57297 Y155.26882 Z72.20000 E0.43456 F2400.00000
G1 X145.58022 Y161.05246 Z72.20000 E0.19365 F2400.00000
G1 X145.98801 Y160.92000 Z72.20000 E0.00707 F2400.00000
; Layers: 361
G0 X145.98801 Y160.92000 Z72.40000 F2400.00000
G1 X160.02800 Y174.60600 Z72.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z72.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z72.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z72.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z72.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z72.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z72.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z72.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z72.40000 E0.64704 F2400.00000
G1 X146.94000 Y155.37300 Z72.40000 E0.46128 F2400.00000
G1 X145.98801 Y160.92000 Z72.40000 E0.18573 F2400.00000
G1 X145.58022 Y161.05247 Z72.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z72.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z72.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z72.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z72.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z72.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z72.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z72.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z72.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z72.40000 E0.62825 F2400.00000
G1 X146.56597 Y155.30883 Z72.40000 E0.43590 F2400.00000
G1 X145.58022 Y161.05247 Z72.40000 E0.19231 F2400.00000
G1 X145.98801 Y160.92000 Z72.40000 E0.00707 F2400.00000
; Layers: 362
G0 X145.98801 Y160.92000 Z72.60000 F2400.00000
G1 X160.02800 Y174.60600 Z72.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z72.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z72.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z72.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z72.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z72.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z72.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z72.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z72.60000 E0.64704 F2400.00000
G1 X146.93300 Y155.41200 Z72.60000 E0.46259 F2400.00000
G1 X145.98801 Y160.92000 Z72.60000 E0.18442 F2400.00000
G1 X145.58023 Y161.05248 Z72.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z72.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z72.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z72.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z72.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z72.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z72.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z72.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z72.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z72.60000 E0.62825 F2400.00000
G1 X146.55896 Y155.34784 Z72.60000 E0.43721 F2400.00000
G1 X145.58023 Y161.05248 Z72.60000 E0.19100 F2400.00000
G1 X145.98801 Y160.92000 Z72.60000 E0.00707 F2400.00000
; Layers: 363
G0 X145.98801 Y160.92000 Z72.80000 F2400.00000
G1 X160.02800 Y174.60600 Z72.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z72.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z72.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z72.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z72.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z72.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z72.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z72.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z72.80000 E0.64704 F2400.00000
G1 X146.92599 Y155.45100 Z72.80000 E0.46390 F2400.00000
G1 X145.98801 Y160.92000 Z72.80000 E0.18311 F2400.00000
G1 X145.58024 Y161.05249 Z72.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z72.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z72.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z72.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z72.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z72.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z72.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z72.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z72.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z72.80000 E0.62825 F2400.00000
G1 X146.55196 Y155.38684 Z72.80000 E0.43852 F2400.00000
G1 X145.58024 Y161.05249 Z72.80000 E0.18970 F2400.00000
G1 X145.98801 Y160.92000 Z72.80000 E0.00707 F2400.00000
; Layers: 364
G0 X145.98801 Y160.92000 Z73.00000 F2400.00000
G1 X160.02800 Y174.60600 Z73.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z73.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z73.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z73.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z73.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z73.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z73.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z73.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z73.00000 E0.64704 F2400.00000
G1 X146.92000 Y155.49001 Z73.00000 E0.46520 F2400.00000
G1 X145.98801 Y160.92000 Z73.00000 E0.18181 F2400.00000
G1 X145.58022 Y161.05247 Z73.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z73.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z73.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z73.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z73.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z73.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z73.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z73.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z73.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z73.00000 E0.62825 F2400.00000
G1 X146.54596 Y155.42583 Z73.00000 E0.43982 F2400.00000
G1 X145.58022 Y161.05247 Z73.00000 E0.18839 F2400.00000
G1 X145.98801 Y160.92000 Z73.00000 E0.00707 F2400.00000
; Layers: 365
G0 X145.98801 Y160.92000 Z73.20000 F2400.00000
G1 X160.02800 Y174.60600 Z73.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z73.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z73.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z73.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z73.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z73.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z73.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z73.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z73.20000 E0.64704 F2400.00000
G1 X146.91299 Y155.53000 Z73.20000 E0.46654 F2400.00000
G1 X145.98801 Y160.92000 Z73.20000 E0.18047 F2400.00000
G1 X145.58023 Y161.05247 Z73.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z73.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z73.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z73.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z73.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z73.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z73.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z73.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z73.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z73.20000 E0.62825 F2400.00000
G1 X146.53896 Y155.46583 Z73.20000 E0.44116 F2400.00000
G1 X145.58023 Y161.05247 Z73.20000 E0.18705 F2400.00000
G1 X145.98801 Y160.92000 Z73.20000 E0.00707 F2400.00000
; Layers: 366
G0 X145.98801 Y160.92000 Z73.40000 F2400.00000
G1 X160.02800 Y174.60600 Z73.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z73.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z73.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z73.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z73.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z73.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z73.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z73.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z73.40000 E0.64704 F2400.00000
G1 X146.90601 Y155.56900 Z73.40000 E0.46784 F2400.00000
G1 X145.98801 Y160.92000 Z73.40000 E0.17916 F2400.00000
G1 X145.58023 Y161.05248 Z73.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z73.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z73.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z73.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z73.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z73.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z73.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z73.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z73.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z73.40000 E0.62825 F2400.00000
G1 X146.53197 Y155.50483 Z73.40000 E0.44247 F2400.00000
G1 X145.58023 Y161.05248 Z73.40000 E0.18575 F2400.00000
G1 X145.98801 Y160.92000 Z73.40000 E0.00707 F2400.00000
; Layers: 367
G0 X145.98801 Y160.92000 Z73.60000 F2400.00000
G1 X160.02800 Y174.60600 Z73.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z73.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z73.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z73.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z73.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z73.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z73.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z73.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z73.60000 E0.64704 F2400.00000
G1 X146.89900 Y155.60800 Z73.60000 E0.46915 F2400.00000
G1 X145.98801 Y160.92000 Z73.60000 E0.17786 F2400.00000
G1 X145.58024 Y161.05249 Z73.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z73.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z73.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z73.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z73.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z73.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z73.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z73.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z73.60000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z73.60000 E0.62825 F2400.00000
G1 X146.52496 Y155.54384 Z73.60000 E0.44378 F2400.00000
G1 X145.58024 Y161.05249 Z73.60000 E0.18444 F2400.00000
G1 X145.98801 Y160.92000 Z73.60000 E0.00707 F2400.00000
; Layers: 368
G0 X145.98801 Y160.92000 Z73.80000 F2400.00000
G1 X160.02800 Y174.60600 Z73.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z73.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z73.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z73.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z73.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z73.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z73.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z73.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z73.80000 E0.64704 F2400.00000
G1 X146.89301 Y155.64700 Z73.80000 E0.47045 F2400.00000
G1 X145.98801 Y160.92000 Z73.80000 E0.17655 F2400.00000
G1 X145.58022 Y161.05247 Z73.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z73.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z73.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z73.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z73.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z73.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z73.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z73.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z73.80000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z73.80000 E0.62825 F2400.00000
G1 X146.51897 Y155.58283 Z73.80000 E0.44508 F2400.00000
G1 X145.58022 Y161.05247 Z73.80000 E0.18314 F2400.00000
G1 X145.98801 Y160.92000 Z73.80000 E0.00707 F2400.00000
; Layers: 369
G0 X145.98801 Y160.92000 Z74.00000 F2400.00000
G1 X160.02800 Y174.60600 Z74.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z74.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z74.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z74.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z74.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z74.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z74.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z74.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z74.00000 E0.64704 F2400.00000
G1 X146.88600 Y155.68700 Z74.00000 E0.47179 F2400.00000
G1 X145.98801 Y160.92000 Z74.00000 E0.17521 F2400.00000
G1 X145.58023 Y161.05247 Z74.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z74.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z74.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z74.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z74.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z74.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z74.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z74.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z74.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z74.00000 E0.62825 F2400.00000
G1 X146.51197 Y155.62283 Z74.00000 E0.44642 F2400.00000
G1 X145.58023 Y161.05247 Z74.00000 E0.18180 F2400.00000
G1 X145.98801 Y160.92000 Z74.00000 E0.00707 F2400.00000
; Layers: 370
G0 X145.98801 Y160.92000 Z74.20000 F2400.00000
G1 X160.02800 Y174.60600 Z74.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z74.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z74.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z74.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z74.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z74.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z74.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z74.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z74.20000 E0.64704 F2400.00000
G1 X146.87900 Y155.72600 Z74.20000 E0.47310 F2400.00000
G1 X145.98801 Y160.92000 Z74.20000 E0.17391 F2400.00000
G1 X145.58024 Y161.05248 Z74.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z74.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z74.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z74.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z74.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z74.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z74.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z74.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z74.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z74.20000 E0.62825 F2400.00000
G1 X146.50496 Y155.66183 Z74.20000 E0.44773 F2400.00000
G1 X145.58024 Y161.05248 Z74.20000 E0.18049 F2400.00000
G1 X145.98801 Y160.92000 Z74.20000 E0.00707 F2400.00000
; Layers: 371
G0 X145.98801 Y160.92000 Z74.40000 F2400.00000
G1 X160.02800 Y174.60600 Z74.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z74.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z74.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z74.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z74.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z74.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z74.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z74.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z74.40000 E0.64704 F2400.00000
G1 X146.87199 Y155.76500 Z74.40000 E0.47441 F2400.00000
G1 X145.98801 Y160.92000 Z74.40000 E0.17260 F2400.00000
G1 X145.58025 Y161.05249 Z74.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z74.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z74.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z74.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z74.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z74.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z74.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z74.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z74.40000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z74.40000 E0.62825 F2400.00000
G1 X146.49796 Y155.70084 Z74.40000 E0.44903 F2400.00000
G1 X145.58025 Y161.05249 Z74.40000 E0.17918 F2400.00000
G1 X145.98801 Y160.92000 Z74.40000 E0.00707 F2400.00000
; Layers: 372
G0 X145.98801 Y160.92000 Z74.60000 F2400.00000
G1 X160.02800 Y174.60600 Z74.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z74.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z74.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z74.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z74.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z74.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z74.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z74.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z74.60000 E0.64704 F2400.00000
G1 X146.86600 Y155.80499 Z74.60000 E0.47574 F2400.00000
G1 X145.98801 Y160.92000 Z74.60000 E0.17126 F2400.00000
G1 X145.58022 Y161.05246 Z74.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z74.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z74.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z74.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z74.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z74.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z74.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z74.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z74.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z74.60000 E0.62825 F2400.00000
G1 X146.49196 Y155.74082 Z74.60000 E0.45037 F2400.00000
G1 X145.58022 Y161.05246 Z74.60000 E0.17785 F2400.00000
G1 X145.98801 Y160.92000 Z74.60000 E0.00707 F2400.00000
; Layers: 373
G0 X145.98801 Y160.92000 Z74.80000 F2400.00000
G1 X160.02800 Y174.60600 Z74.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z74.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z74.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z74.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z74.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z74.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z74.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z74.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z74.80000 E0.64704 F2400.00000
G1 X146.85899 Y155.84399 Z74.80000 E0.47705 F2400.00000
G1 X145.98801 Y160.92000 Z74.80000 E0.16996 F2400.00000
G1 X145.58023 Y161.05247 Z74.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z74.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z74.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z74.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z74.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z74.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z74.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z74.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z74.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z74.80000 E0.62825 F2400.00000
G1 X146.48496 Y155.77982 Z74.80000 E0.45167 F2400.00000
G1 X145.58023 Y161.05247 Z74.80000 E0.17654 F2400.00000
G1 X145.98801 Y160.92000 Z74.80000 E0.00707 F2400.00000
; Layers: 374
G0 X145.98801 Y160.92000 Z75.00000 F2400.00000
G1 X160.02800 Y174.60600 Z75.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z75.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z75.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z75.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z75.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z75.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z75.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z75.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z75.00000 E0.64704 F2400.00000
G1 X146.85201 Y155.88300 Z75.00000 E0.47836 F2400.00000
G1 X145.98801 Y160.92000 Z75.00000 E0.16865 F2400.00000
G1 X145.58024 Y161.05248 Z75.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z75.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z75.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z75.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z75.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z75.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z75.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z75.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z75.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z75.00000 E0.62825 F2400.00000
G1 X146.47797 Y155.81883 Z75.00000 E0.45298 F2400.00000
G1 X145.58024 Y161.05248 Z75.00000 E0.17523 F2400.00000
G1 X145.98801 Y160.92000 Z75.00000 E0.00707 F2400.00000
; Layers: 375
G0 X145.98801 Y160.92000 Z75.20000 F2400.00000
G1 X160.02800 Y174.60600 Z75.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z75.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z75.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z75.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z75.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z75.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z75.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z75.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z75.20000 E0.64704 F2400.00000
G1 X146.84500 Y155.92200 Z75.20000 E0.47967 F2400.00000
G1 X145.98801 Y160.92000 Z75.20000 E0.16734 F2400.00000
G1 X145.58025 Y161.05249 Z75.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z75.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z75.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z75.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z75.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z75.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z75.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z75.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z75.20000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z75.20000 E0.62825 F2400.00000
G1 X146.47096 Y155.85784 Z75.20000 E0.45429 F2400.00000
G1 X145.58025 Y161.05249 Z75.20000 E0.17393 F2400.00000
G1 X145.98801 Y160.92000 Z75.20000 E0.00707 F2400.00000
; Layers: 376
G0 X145.98801 Y160.92000 Z75.40000 F2400.00000
G1 X160.02800 Y174.60600 Z75.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z75.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z75.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z75.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z75.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z75.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z75.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z75.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z75.40000 E0.64704 F2400.00000
G1 X146.83900 Y155.96201 Z75.40000 E0.48100 F2400.00000
G1 X145.98801 Y160.92000 Z75.40000 E0.16601 F2400.00000
G1 X145.58022 Y161.05246 Z75.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z75.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z75.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z75.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z75.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z75.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z75.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z75.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z75.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z75.40000 E0.62825 F2400.00000
G1 X146.46497 Y155.89783 Z75.40000 E0.45562 F2400.00000
G1 X145.58022 Y161.05246 Z75.40000 E0.17259 F2400.00000
G1 X145.98801 Y160.92000 Z75.40000 E0.00707 F2400.00000
; Layers: 377
G0 X145.98801 Y160.92000 Z75.60000 F2400.00000
G1 X160.02800 Y174.60600 Z75.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z75.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z75.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z75.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z75.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z75.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z75.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z75.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z75.60000 E0.64704 F2400.00000
G1 X146.83200 Y156.00101 Z75.60000 E0.48231 F2400.00000
G1 X145.98801 Y160.92000 Z75.60000 E0.16470 F2400.00000
G1 X145.58023 Y161.05248 Z75.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z75.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z75.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z75.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z75.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z75.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z75.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z75.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z75.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z75.60000 E0.62825 F2400.00000
G1 X146.45797 Y155.93684 Z75.60000 E0.45693 F2400.00000
G1 X145.58023 Y161.05248 Z75.60000 E0.17128 F2400.00000
G1 X145.98801 Y160.92000 Z75.60000 E0.00707 F2400.00000
; Layers: 378
G0 X145.98801 Y160.92000 Z75.80000 F2400.00000
G1 X160.02800 Y174.60600 Z75.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z75.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z75.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z75.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z75.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z75.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z75.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z75.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z75.80000 E0.64704 F2400.00000
G1 X146.82500 Y156.03999 Z75.80000 E0.48362 F2400.00000
G1 X145.98801 Y160.92000 Z75.80000 E0.16339 F2400.00000
G1 X145.58024 Y161.05249 Z75.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z75.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z75.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z75.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z75.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z75.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z75.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z75.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z75.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z75.80000 E0.62825 F2400.00000
G1 X146.45096 Y155.97583 Z75.80000 E0.45824 F2400.00000
G1 X145.58024 Y161.05249 Z75.80000 E0.16998 F2400.00000
G1 X145.98801 Y160.92000 Z75.80000 E0.00707 F2400.00000
; Layers: 379
G0 X145.98801 Y160.92000 Z76.00000 F2400.00000
G1 X160.02800 Y174.60600 Z76.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z76.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z76.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z76.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z76.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z76.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z76.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z76.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z76.00000 E0.64704 F2400.00000
G1 X146.81900 Y156.07899 Z76.00000 E0.48492 F2400.00000
G1 X145.98801 Y160.92000 Z76.00000 E0.16209 F2400.00000
G1 X145.58022 Y161.05246 Z76.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z76.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z76.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z76.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z76.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z76.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z76.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z76.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z76.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z76.00000 E0.62825 F2400.00000
G1 X146.44497 Y156.01482 Z76.00000 E0.45954 F2400.00000
G1 X145.58022 Y161.05246 Z76.00000 E0.16867 F2400.00000
G1 X145.98801 Y160.92000 Z76.00000 E0.00707 F2400.00000
; Layers: 380
G0 X145.98801 Y160.92000 Z76.20000 F2400.00000
G1 X160.02800 Y174.60600 Z76.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z76.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z76.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z76.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z76.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z76.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z76.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z76.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z76.20000 E0.64704 F2400.00000
G1 X146.81200 Y156.11900 Z76.20000 E0.48626 F2400.00000
G1 X145.98801 Y160.92000 Z76.20000 E0.16075 F2400.00000
G1 X145.58022 Y161.05247 Z76.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z76.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z76.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z76.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z76.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z76.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z76.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z76.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z76.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z76.20000 E0.62825 F2400.00000
G1 X146.43796 Y156.05483 Z76.20000 E0.46088 F2400.00000
G1 X145.58022 Y161.05247 Z76.20000 E0.16733 F2400.00000
G1 X145.98801 Y160.92000 Z76.20000 E0.00707 F2400.00000
; Layers: 381
G0 X145.98801 Y160.92000 Z76.40000 F2400.00000
G1 X160.02800 Y174.60600 Z76.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z76.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z76.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z76.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z76.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z76.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z76.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z76.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z76.40000 E0.64704 F2400.00000
G1 X146.80499 Y156.15800 Z76.40000 E0.48757 F2400.00000
G1 X145.98801 Y160.92000 Z76.40000 E0.15944 F2400.00000
G1 X145.58023 Y161.05248 Z76.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z76.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z76.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z76.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z76.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z76.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z76.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z76.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z76.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z76.40000 E0.62825 F2400.00000
G1 X146.43096 Y156.09384 Z76.40000 E0.46219 F2400.00000
G1 X145.58023 Y161.05248 Z76.40000 E0.16603 F2400.00000
G1 X145.98801 Y160.92000 Z76.40000 E0.00707 F2400.00000
; Layers: 382
G0 X145.98801 Y160.92000 Z76.60000 F2400.00000
G1 X160.02800 Y174.60600 Z76.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z76.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z76.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z76.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z76.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z76.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z76.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z76.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z76.60000 E0.64704 F2400.00000
G1 X146.79800 Y156.19701 Z76.60000 E0.48887 F2400.00000
G1 X145.98801 Y160.92000 Z76.60000 E0.15813 F2400.00000
G1 X145.58024 Y161.05249 Z76.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z76.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z76.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z76.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z76.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z76.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z76.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z76.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z76.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z76.60000 E0.62825 F2400.00000
G1 X146.42397 Y156.13285 Z76.60000 E0.46350 F2400.00000
G1 X145.58024 Y161.05249 Z76.60000 E0.16472 F2400.00000
G1 X145.98801 Y160.92000 Z76.60000 E0.00707 F2400.00000
; Layers: 383
G0 X145.98801 Y160.92000 Z76.80000 F2400.00000
G1 X160.02800 Y174.60600 Z76.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z76.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z76.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z76.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z76.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z76.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z76.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z76.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z76.80000 E0.64704 F2400.00000
G1 X146.79201 Y156.23599 Z76.80000 E0.49017 F2400.00000
G1 X145.98801 Y160.92000 Z76.80000 E0.15683 F2400.00000
G1 X145.58022 Y161.05246 Z76.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z76.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z76.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z76.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z76.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z76.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z76.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z76.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z76.80000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z76.80000 E0.62825 F2400.00000
G1 X146.41797 Y156.17181 Z76.80000 E0.46480 F2400.00000
G1 X145.58022 Y161.05246 Z76.80000 E0.16342 F2400.00000
G1 X145.98801 Y160.92000 Z76.80000 E0.00707 F2400.00000
; Layers: 384
G0 X145.98801 Y160.92000 Z77.00000 F2400.00000
G1 X160.02800 Y174.60600 Z77.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z77.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z77.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z77.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z77.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z77.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z77.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z77.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z77.00000 E0.64704 F2400.00000
G1 X146.78500 Y156.27600 Z77.00000 E0.49151 F2400.00000
G1 X145.98801 Y160.92000 Z77.00000 E0.15549 F2400.00000
G1 X145.58022 Y161.05247 Z77.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z77.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z77.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z77.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z77.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z77.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z77.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z77.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z77.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z77.00000 E0.62825 F2400.00000
G1 X146.41097 Y156.21183 Z77.00000 E0.46614 F2400.00000
G1 X145.58022 Y161.05247 Z77.00000 E0.16208 F2400.00000
G1 X145.98801 Y160.92000 Z77.00000 E0.00707 F2400.00000
; Layers: 385
G0 X145.98801 Y160.92000 Z77.20000 F2400.00000
G1 X160.02800 Y174.60600 Z77.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z77.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z77.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z77.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z77.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z77.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z77.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z77.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z77.20000 E0.64704 F2400.00000
G1 X146.77800 Y156.31500 Z77.20000 E0.49282 F2400.00000
G1 X145.98801 Y160.92000 Z77.20000 E0.15418 F2400.00000
G1 X145.58024 Y161.05248 Z77.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z77.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z77.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z77.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z77.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z77.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z77.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z77.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z77.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z77.20000 E0.62825 F2400.00000
G1 X146.40396 Y156.25084 Z77.20000 E0.46745 F2400.00000
G1 X145.58024 Y161.05248 Z77.20000 E0.16077 F2400.00000
G1 X145.98801 Y160.92000 Z77.20000 E0.00707 F2400.00000
; Layers: 386
G0 X145.98801 Y160.92000 Z77.40000 F2400.00000
G1 X160.02800 Y174.60600 Z77.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z77.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z77.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z77.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z77.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z77.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z77.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z77.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z77.40000 E0.64704 F2400.00000
G1 X146.77100 Y156.35400 Z77.40000 E0.49413 F2400.00000
G1 X145.98801 Y160.92000 Z77.40000 E0.15288 F2400.00000
G1 X145.58025 Y161.05249 Z77.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z77.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z77.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z77.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z77.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z77.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z77.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z77.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z77.40000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z77.40000 E0.62825 F2400.00000
G1 X146.39696 Y156.28985 Z77.40000 E0.46875 F2400.00000
G1 X145.58025 Y161.05249 Z77.40000 E0.15946 F2400.00000
G1 X145.98801 Y160.92000 Z77.40000 E0.00707 F2400.00000
; Layers: 387
G0 X145.98801 Y160.92000 Z77.60000 F2400.00000
G1 X160.02800 Y174.60600 Z77.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z77.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z77.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z77.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z77.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z77.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z77.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z77.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z77.60000 E0.64704 F2400.00000
G1 X146.76500 Y156.39400 Z77.60000 E0.49546 F2400.00000
G1 X145.98801 Y160.92000 Z77.60000 E0.15154 F2400.00000
G1 X145.58021 Y161.05246 Z77.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z77.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z77.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z77.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z77.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z77.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z77.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z77.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z77.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z77.60000 E0.62825 F2400.00000
G1 X146.39097 Y156.32982 Z77.60000 E0.47009 F2400.00000
G1 X145.58021 Y161.05246 Z77.60000 E0.15813 F2400.00000
G1 X145.98801 Y160.92000 Z77.60000 E0.00707 F2400.00000
; Layers: 388
G0 X145.98801 Y160.92000 Z77.80000 F2400.00000
G1 X160.02800 Y174.60600 Z77.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z77.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z77.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z77.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z77.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z77.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z77.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z77.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z77.80000 E0.64704 F2400.00000
G1 X146.75800 Y156.43300 Z77.80000 E0.49677 F2400.00000
G1 X145.98801 Y160.92000 Z77.80000 E0.15024 F2400.00000
G1 X145.58023 Y161.05247 Z77.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z77.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z77.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z77.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z77.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z77.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z77.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z77.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z77.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z77.80000 E0.62825 F2400.00000
G1 X146.38396 Y156.36883 Z77.80000 E0.47140 F2400.00000
G1 X145.58023 Y161.05247 Z77.80000 E0.15682 F2400.00000
G1 X145.98801 Y160.92000 Z77.80000 E0.00707 F2400.00000
; Layers: 389
G0 X145.98801 Y160.92000 Z78.00000 F2400.00000
G1 X160.02800 Y174.60600 Z78.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z78.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z78.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z78.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z78.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z78.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z78.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z78.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z78.00000 E0.64704 F2400.00000
G1 X146.75101 Y156.47200 Z78.00000 E0.49808 F2400.00000
G1 X145.98801 Y160.92000 Z78.00000 E0.14893 F2400.00000
G1 X145.58024 Y161.05248 Z78.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z78.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z78.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z78.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z78.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z78.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z78.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z78.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z78.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z78.00000 E0.62825 F2400.00000
G1 X146.37697 Y156.40784 Z78.00000 E0.47270 F2400.00000
G1 X145.58024 Y161.05248 Z78.00000 E0.15551 F2400.00000
G1 X145.98801 Y160.92000 Z78.00000 E0.00707 F2400.00000
; Layers: 390
G0 X145.98801 Y160.92000 Z78.20000 F2400.00000
G1 X160.02800 Y174.60600 Z78.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z78.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z78.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z78.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z78.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z78.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z78.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z78.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z78.20000 E0.64704 F2400.00000
G1 X146.74400 Y156.51100 Z78.20000 E0.49939 F2400.00000
G1 X145.98801 Y160.92000 Z78.20000 E0.14762 F2400.00000
G1 X145.58025 Y161.05249 Z78.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z78.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z78.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z78.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z78.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z78.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z78.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z78.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z78.20000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z78.20000 E0.62825 F2400.00000
G1 X146.36997 Y156.44685 Z78.20000 E0.47401 F2400.00000
G1 X145.58025 Y161.05249 Z78.20000 E0.15420 F2400.00000
G1 X145.98801 Y160.92000 Z78.20000 E0.00707 F2400.00000
; Layers: 391
G0 X145.98801 Y160.92000 Z78.40000 F2400.00000
G1 X160.02800 Y174.60600 Z78.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z78.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z78.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z78.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z78.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z78.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z78.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z78.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z78.40000 E0.64704 F2400.00000
G1 X146.73801 Y156.55099 Z78.40000 E0.50072 F2400.00000
G1 X145.98801 Y160.92000 Z78.40000 E0.14629 F2400.00000
G1 X145.58022 Y161.05246 Z78.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z78.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z78.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z78.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z78.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z78.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z78.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z78.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z78.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z78.40000 E0.62825 F2400.00000
G1 X146.36397 Y156.48681 Z78.40000 E0.47535 F2400.00000
G1 X145.58022 Y161.05246 Z78.40000 E0.15287 F2400.00000
G1 X145.98801 Y160.92000 Z78.40000 E0.00707 F2400.00000
; Layers: 392
G0 X145.98801 Y160.92000 Z78.60000 F2400.00000
G1 X160.02800 Y174.60600 Z78.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z78.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z78.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z78.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z78.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z78.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z78.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z78.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z78.60000 E0.64704 F2400.00000
G1 X146.73100 Y156.59000 Z78.60000 E0.50203 F2400.00000
G1 X145.98801 Y160.92000 Z78.60000 E0.14498 F2400.00000
G1 X145.58023 Y161.05247 Z78.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z78.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z78.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z78.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z78.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z78.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z78.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z78.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z78.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z78.60000 E0.62825 F2400.00000
G1 X146.35697 Y156.52583 Z78.60000 E0.47665 F2400.00000
G1 X145.58023 Y161.05247 Z78.60000 E0.15156 F2400.00000
G1 X145.98801 Y160.92000 Z78.60000 E0.00707 F2400.00000
; Layers: 393
G0 X145.98801 Y160.92000 Z78.80000 F2400.00000
G1 X160.02800 Y174.60600 Z78.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z78.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z78.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z78.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z78.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z78.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z78.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z78.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z78.80000 E0.64704 F2400.00000
G1 X146.72400 Y156.62900 Z78.80000 E0.50334 F2400.00000
G1 X145.98801 Y160.92000 Z78.80000 E0.14367 F2400.00000
G1 X145.58024 Y161.05248 Z78.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z78.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z78.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z78.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z78.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z78.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z78.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z78.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z78.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z78.80000 E0.62825 F2400.00000
G1 X146.34996 Y156.56484 Z78.80000 E0.47796 F2400.00000
G1 X145.58024 Y161.05248 Z78.80000 E0.15025 F2400.00000
G1 X145.98801 Y160.92000 Z78.80000 E0.00707 F2400.00000
; Layers: 394
G0 X145.98801 Y160.92000 Z79.00000 F2400.00000
G1 X160.02800 Y174.60600 Z79.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z79.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z79.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z79.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z79.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z79.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z79.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z79.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z79.00000 E0.64704 F2400.00000
G1 X146.71800 Y156.66800 Z79.00000 E0.50464 F2400.00000
G1 X145.98801 Y160.92000 Z79.00000 E0.14237 F2400.00000
G1 X145.58021 Y161.05246 Z79.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z79.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z79.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z79.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z79.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z79.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z79.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z79.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z79.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z79.00000 E0.62825 F2400.00000
G1 X146.34397 Y156.60382 Z79.00000 E0.47926 F2400.00000
G1 X145.58021 Y161.05246 Z79.00000 E0.14895 F2400.00000
G1 X145.98801 Y160.92000 Z79.00000 E0.00707 F2400.00000
; Layers: 395
G0 X145.98801 Y160.92000 Z79.20000 F2400.00000
G1 X160.02800 Y174.60600 Z79.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z79.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z79.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z79.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z79.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z79.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z79.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z79.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z79.20000 E0.64704 F2400.00000
G1 X146.71100 Y156.70799 Z79.20000 E0.50598 F2400.00000
G1 X145.98801 Y160.92000 Z79.20000 E0.14103 F2400.00000
G1 X145.58022 Y161.05246 Z79.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z79.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z79.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z79.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z79.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z79.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z79.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z79.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z79.20000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z79.20000 E0.62825 F2400.00000
G1 X146.33696 Y156.64381 Z79.20000 E0.48060 F2400.00000
G1 X145.58022 Y161.05246 Z79.20000 E0.14761 F2400.00000
G1 X145.98801 Y160.92000 Z79.20000 E0.00707 F2400.00000
; Layers: 396
G0 X145.98801 Y160.92000 Z79.40000 F2400.00000
G1 X160.02800 Y174.60600 Z79.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z79.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z79.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z79.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z79.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z79.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z79.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z79.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z79.40000 E0.64704 F2400.00000
G1 X146.70399 Y156.74699 Z79.40000 E0.50729 F2400.00000
G1 X145.98801 Y160.92000 Z79.40000 E0.13972 F2400.00000
G1 X145.58023 Y161.05248 Z79.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z79.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z79.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z79.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z79.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z79.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z79.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z79.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z79.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z79.40000 E0.62825 F2400.00000
G1 X146.32996 Y156.68283 Z79.40000 E0.48191 F2400.00000
G1 X145.58023 Y161.05248 Z79.40000 E0.14631 F2400.00000
G1 X145.98801 Y160.92000 Z79.40000 E0.00707 F2400.00000
; Layers: 397
G0 X145.98801 Y160.92000 Z79.60000 F2400.00000
G1 X160.02800 Y174.60600 Z79.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z79.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z79.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z79.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z79.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z79.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z79.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z79.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z79.60000 E0.64704 F2400.00000
G1 X146.69701 Y156.78600 Z79.60000 E0.50859 F2400.00000
G1 X145.98801 Y160.92000 Z79.60000 E0.13841 F2400.00000
G1 X145.58024 Y161.05249 Z79.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z79.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z79.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z79.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z79.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z79.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z79.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z79.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z79.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z79.60000 E0.62825 F2400.00000
G1 X146.32297 Y156.72184 Z79.60000 E0.48322 F2400.00000
G1 X145.58024 Y161.05249 Z79.60000 E0.14500 F2400.00000
G1 X145.98801 Y160.92000 Z79.60000 E0.00707 F2400.00000
; Layers: 398
G0 X145.98801 Y160.92000 Z79.80000 F2400.00000
G1 X160.02800 Y174.60600 Z79.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z79.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z79.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z79.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z79.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z79.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z79.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z79.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z79.80000 E0.64704 F2400.00000
G1 X146.69099 Y156.82600 Z79.80000 E0.50993 F2400.00000
G1 X145.98801 Y160.92000 Z79.80000 E0.13708 F2400.00000
G1 X145.58021 Y161.05245 Z79.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z79.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z79.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z79.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z79.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z79.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z79.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z79.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z79.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z79.80000 E0.62825 F2400.00000
G1 X146.31696 Y156.76182 Z79.80000 E0.48455 F2400.00000
G1 X145.58021 Y161.05245 Z79.80000 E0.14366 F2400.00000
G1 X145.98801 Y160.92000 Z79.80000 E0.00707 F2400.00000
; Layers: 399
G0 X145.98801 Y160.92000 Z80.00000 F2400.00000
G1 X160.02800 Y174.60600 Z80.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z80.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z80.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z80.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z80.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z80.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z80.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z80.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z80.00000 E0.64704 F2400.00000
G1 X146.68401 Y156.86501 Z80.00000 E0.51124 F2400.00000
G1 X145.98801 Y160.92000 Z80.00000 E0.13577 F2400.00000
G1 X145.58022 Y161.05246 Z80.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z80.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z80.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z80.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z80.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z80.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z80.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z80.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z80.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z80.00000 E0.62825 F2400.00000
G1 X146.30997 Y156.80083 Z80.00000 E0.48586 F2400.00000
G1 X145.58022 Y161.05246 Z80.00000 E0.14236 F2400.00000
G1 X145.98801 Y160.92000 Z80.00000 E0.00707 F2400.00000
; Layers: 400
G0 X145.98801 Y160.92000 Z80.20000 F2400.00000
G1 X160.02800 Y174.60600 Z80.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z80.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z80.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z80.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z80.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z80.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z80.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z80.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z80.20000 E0.64704 F2400.00000
G1 X146.67700 Y156.90401 Z80.20000 E0.51254 F2400.00000
G1 X145.98801 Y160.92000 Z80.20000 E0.13446 F2400.00000
G1 X145.58023 Y161.05248 Z80.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z80.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z80.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z80.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z80.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z80.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z80.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z80.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z80.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z80.20000 E0.62825 F2400.00000
G1 X146.30297 Y156.83984 Z80.20000 E0.48717 F2400.00000
G1 X145.58023 Y161.05248 Z80.20000 E0.14105 F2400.00000
G1 X145.98801 Y160.92000 Z80.20000 E0.00707 F2400.00000
; Layers: 401
G0 X145.98801 Y160.92000 Z80.40000 F2400.00000
G1 X160.02800 Y174.60600 Z80.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z80.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z80.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z80.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z80.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z80.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z80.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z80.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z80.40000 E0.64704 F2400.00000
G1 X146.67000 Y156.94299 Z80.40000 E0.51385 F2400.00000
G1 X145.98801 Y160.92000 Z80.40000 E0.13316 F2400.00000
G1 X145.58025 Y161.05249 Z80.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z80.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z80.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z80.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z80.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z80.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z80.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z80.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z80.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z80.40000 E0.62825 F2400.00000
G1 X146.29596 Y156.87884 Z80.40000 E0.48847 F2400.00000
G1 X145.58025 Y161.05249 Z80.40000 E0.13974 F2400.00000
G1 X145.98801 Y160.92000 Z80.40000 E0.00707 F2400.00000
; Layers: 402
G0 X145.98801 Y160.92000 Z80.60000 F2400.00000
G1 X160.02800 Y174.60600 Z80.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z80.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z80.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z80.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z80.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z80.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z80.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z80.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z80.60000 E0.64704 F2400.00000
G1 X146.66400 Y156.98300 Z80.60000 E0.51519 F2400.00000
G1 X145.98801 Y160.92000 Z80.60000 E0.13182 F2400.00000
G1 X145.58021 Y161.05245 Z80.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z80.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z80.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z80.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z80.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z80.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z80.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z80.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z80.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z80.60000 E0.62825 F2400.00000
G1 X146.28997 Y156.91882 Z80.60000 E0.48981 F2400.00000
G1 X145.58021 Y161.05245 Z80.60000 E0.13841 F2400.00000
G1 X145.98801 Y160.92000 Z80.60000 E0.00707 F2400.00000
; Layers: 403
G0 X145.98801 Y160.92000 Z80.80000 F2400.00000
G1 X160.02800 Y174.60600 Z80.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z80.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z80.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z80.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z80.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z80.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z80.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z80.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z80.80000 E0.64704 F2400.00000
G1 X146.65700 Y157.02200 Z80.80000 E0.51649 F2400.00000
G1 X145.98801 Y160.92000 Z80.80000 E0.13051 F2400.00000
G1 X145.58022 Y161.05247 Z80.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z80.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z80.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z80.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z80.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z80.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z80.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z80.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z80.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z80.80000 E0.62825 F2400.00000
G1 X146.28296 Y156.95783 Z80.80000 E0.49112 F2400.00000
G1 X145.58022 Y161.05247 Z80.80000 E0.13710 F2400.00000
G1 X145.98801 Y160.92000 Z80.80000 E0.00707 F2400.00000
; Layers: 404
G0 X145.98801 Y160.92000 Z81.00000 F2400.00000
G1 X160.02800 Y174.60600 Z81.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z81.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z81.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z81.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z81.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z81.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z81.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z81.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z81.00000 E0.64704 F2400.00000
G1 X146.64999 Y157.06100 Z81.00000 E0.51780 F2400.00000
G1 X145.98801 Y160.92000 Z81.00000 E0.12921 F2400.00000
G1 X145.58024 Y161.05248 Z81.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z81.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z81.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z81.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z81.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z81.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z81.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z81.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z81.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z81.00000 E0.62825 F2400.00000
G1 X146.27596 Y156.99684 Z81.00000 E0.49242 F2400.00000
G1 X145.58024 Y161.05248 Z81.00000 E0.13579 F2400.00000
G1 X145.98801 Y160.92000 Z81.00000 E0.00707 F2400.00000
; Layers: 405
G0 X145.98801 Y160.92000 Z81.20000 F2400.00000
G1 X160.02800 Y174.60600 Z81.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z81.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z81.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z81.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z81.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z81.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z81.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z81.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z81.20000 E0.64704 F2400.00000
G1 X146.64301 Y157.10001 Z81.20000 E0.51911 F2400.00000
G1 X145.98801 Y160.92000 Z81.20000 E0.12790 F2400.00000
G1 X145.58025 Y161.05249 Z81.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z81.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z81.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z81.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z81.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z81.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z81.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z81.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z81.20000 E0.62825 F2400.00000
G1 X148.79892 Y142.28975 Z81.20000 E0.62825 F2400.00000
G1 X146.26897 Y157.03585 Z81.20000 E0.49373 F2400.00000
G1 X145.58025 Y161.05249 Z81.20000 E0.13448 F2400.00000
G1 X145.98801 Y160.92000 Z81.20000 E0.00707 F2400.00000
; Layers: 406
G0 X145.98801 Y160.92000 Z81.40000 F2400.00000
G1 X160.02800 Y174.60600 Z81.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z81.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z81.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z81.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z81.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z81.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z81.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z81.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z81.40000 E0.64704 F2400.00000
G1 X146.63699 Y157.14000 Z81.40000 E0.52044 F2400.00000
G1 X145.98801 Y160.92000 Z81.40000 E0.12657 F2400.00000
G1 X145.58021 Y161.05246 Z81.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z81.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z81.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z81.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z81.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z81.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z81.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z81.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z81.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z81.40000 E0.62825 F2400.00000
G1 X146.26296 Y157.07581 Z81.40000 E0.49507 F2400.00000
G1 X145.58021 Y161.05246 Z81.40000 E0.13315 F2400.00000
G1 X145.98801 Y160.92000 Z81.40000 E0.00707 F2400.00000
; Layers: 407
G0 X145.98801 Y160.92000 Z81.60000 F2400.00000
G1 X160.02800 Y174.60600 Z81.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z81.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z81.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z81.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z81.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z81.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z81.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z81.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z81.60000 E0.64704 F2400.00000
G1 X146.63000 Y157.17900 Z81.60000 E0.52175 F2400.00000
G1 X145.98801 Y160.92000 Z81.60000 E0.12526 F2400.00000
G1 X145.58023 Y161.05247 Z81.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z81.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z81.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z81.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z81.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z81.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z81.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z81.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z81.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z81.60000 E0.62825 F2400.00000
G1 X146.25597 Y157.11483 Z81.60000 E0.49637 F2400.00000
G1 X145.58023 Y161.05247 Z81.60000 E0.13184 F2400.00000
G1 X145.98801 Y160.92000 Z81.60000 E0.00707 F2400.00000
; Layers: 408
G0 X145.98801 Y160.92000 Z81.80000 F2400.00000
G1 X160.02800 Y174.60600 Z81.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z81.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z81.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z81.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z81.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z81.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z81.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z81.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z81.80000 E0.64704 F2400.00000
G1 X146.62300 Y157.21800 Z81.80000 E0.52306 F2400.00000
G1 X145.98801 Y160.92000 Z81.80000 E0.12395 F2400.00000
G1 X145.58024 Y161.05248 Z81.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z81.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z81.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z81.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z81.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z81.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z81.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z81.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z81.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z81.80000 E0.62825 F2400.00000
G1 X146.24896 Y157.15384 Z81.80000 E0.49768 F2400.00000
G1 X145.58024 Y161.05248 Z81.80000 E0.13053 F2400.00000
G1 X145.98801 Y160.92000 Z81.80000 E0.00707 F2400.00000
; Layers: 409
G0 X145.98801 Y160.92000 Z82.00000 F2400.00000
G1 X160.02800 Y174.60600 Z82.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z82.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z82.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z82.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z82.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z82.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z82.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z82.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z82.00000 E0.64704 F2400.00000
G1 X146.61600 Y157.25800 Z82.00000 E0.52440 F2400.00000
G1 X145.98801 Y160.92000 Z82.00000 E0.12261 F2400.00000
G1 X145.58025 Y161.05249 Z82.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z82.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z82.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z82.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z82.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z82.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z82.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z82.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z82.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z82.00000 E0.62825 F2400.00000
G1 X146.24196 Y157.19384 Z82.00000 E0.49902 F2400.00000
G1 X145.58025 Y161.05249 Z82.00000 E0.12919 F2400.00000
G1 X145.98801 Y160.92000 Z82.00000 E0.00707 F2400.00000
; Layers: 410
G0 X145.98801 Y160.92000 Z82.20000 F2400.00000
G1 X160.02800 Y174.60600 Z82.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z82.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z82.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z82.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z82.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z82.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z82.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z82.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z82.20000 E0.64704 F2400.00000
G1 X146.61000 Y157.29700 Z82.20000 E0.52570 F2400.00000
G1 X145.98801 Y160.92000 Z82.20000 E0.12131 F2400.00000
G1 X145.58021 Y161.05246 Z82.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z82.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z82.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z82.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z82.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z82.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z82.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z82.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z82.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z82.20000 E0.62825 F2400.00000
G1 X146.23597 Y157.23281 Z82.20000 E0.50032 F2400.00000
G1 X145.58021 Y161.05246 Z82.20000 E0.12789 F2400.00000
G1 X145.98801 Y160.92000 Z82.20000 E0.00707 F2400.00000
; Layers: 411
G0 X145.98801 Y160.92000 Z82.40000 F2400.00000
G1 X160.02800 Y174.60600 Z82.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z82.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z82.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z82.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z82.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z82.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z82.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z82.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z82.40000 E0.64704 F2400.00000
G1 X146.60300 Y157.33600 Z82.40000 E0.52701 F2400.00000
G1 X145.98801 Y160.92000 Z82.40000 E0.12000 F2400.00000
G1 X145.58023 Y161.05247 Z82.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z82.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z82.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z82.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z82.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z82.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z82.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z82.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z82.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z82.40000 E0.62825 F2400.00000
G1 X146.22896 Y157.27183 Z82.40000 E0.50163 F2400.00000
G1 X145.58023 Y161.05247 Z82.40000 E0.12658 F2400.00000
G1 X145.98801 Y160.92000 Z82.40000 E0.00707 F2400.00000
; Layers: 412
G0 X145.98801 Y160.92000 Z82.60000 F2400.00000
G1 X160.02800 Y174.60600 Z82.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z82.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z82.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z82.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z82.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z82.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z82.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z82.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z82.60000 E0.64704 F2400.00000
G1 X146.59599 Y157.37500 Z82.60000 E0.52831 F2400.00000
G1 X145.98801 Y160.92000 Z82.60000 E0.11869 F2400.00000
G1 X145.58024 Y161.05249 Z82.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z82.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z82.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z82.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z82.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z82.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z82.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z82.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z82.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z82.60000 E0.62825 F2400.00000
G1 X146.22196 Y157.31084 Z82.60000 E0.50294 F2400.00000
G1 X145.58024 Y161.05249 Z82.60000 E0.12528 F2400.00000
G1 X145.98801 Y160.92000 Z82.60000 E0.00707 F2400.00000
; Layers: 413
G0 X145.98801 Y160.92000 Z82.80000 F2400.00000
G1 X160.02800 Y174.60600 Z82.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z82.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z82.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z82.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z82.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z82.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z82.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z82.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z82.80000 E0.64704 F2400.00000
G1 X146.59000 Y157.41499 Z82.80000 E0.52965 F2400.00000
G1 X145.98801 Y160.92000 Z82.80000 E0.11736 F2400.00000
G1 X145.58020 Y161.05245 Z82.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z82.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z82.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z82.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z82.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z82.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z82.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z82.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z82.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z82.80000 E0.62825 F2400.00000
G1 X146.21597 Y157.35080 Z82.80000 E0.50427 F2400.00000
G1 X145.58020 Y161.05245 Z82.80000 E0.12394 F2400.00000
G1 X145.98801 Y160.92000 Z82.80000 E0.00707 F2400.00000
; Layers: 414
G0 X145.98801 Y160.92000 Z83.00000 F2400.00000
G1 X160.02800 Y174.60600 Z83.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z83.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z83.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z83.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z83.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z83.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z83.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z83.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z83.00000 E0.64704 F2400.00000
G1 X146.58299 Y157.45399 Z83.00000 E0.53096 F2400.00000
G1 X145.98801 Y160.92000 Z83.00000 E0.11605 F2400.00000
G1 X145.58022 Y161.05246 Z83.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z83.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z83.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z83.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z83.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z83.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z83.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z83.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z83.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z83.00000 E0.62825 F2400.00000
G1 X146.20896 Y157.38981 Z83.00000 E0.50558 F2400.00000
G1 X145.58022 Y161.05246 Z83.00000 E0.12264 F2400.00000
G1 X145.98801 Y160.92000 Z83.00000 E0.00707 F2400.00000
; Layers: 415
G0 X145.98801 Y160.92000 Z83.20000 F2400.00000
G1 X160.02800 Y174.60600 Z83.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z83.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z83.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z83.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z83.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z83.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z83.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z83.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z83.20000 E0.64704 F2400.00000
G1 X146.57600 Y157.49300 Z83.20000 E0.53226 F2400.00000
G1 X145.98801 Y160.92000 Z83.20000 E0.11474 F2400.00000
G1 X145.58023 Y161.05248 Z83.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z83.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z83.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z83.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z83.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z83.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z83.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z83.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z83.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z83.20000 E0.62825 F2400.00000
G1 X146.20197 Y157.42883 Z83.20000 E0.50689 F2400.00000
G1 X145.58023 Y161.05248 Z83.20000 E0.12133 F2400.00000
G1 X145.98801 Y160.92000 Z83.20000 E0.00707 F2400.00000
; Layers: 416
G0 X145.98801 Y160.92000 Z83.40000 F2400.00000
G1 X160.02800 Y174.60600 Z83.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z83.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z83.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z83.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z83.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z83.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z83.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z83.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z83.40000 E0.64704 F2400.00000
G1 X146.56900 Y157.53200 Z83.40000 E0.53357 F2400.00000
G1 X145.98801 Y160.92000 Z83.40000 E0.11344 F2400.00000
G1 X145.58025 Y161.05249 Z83.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z83.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z83.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z83.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z83.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z83.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z83.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z83.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z83.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z83.40000 E0.62825 F2400.00000
G1 X146.19496 Y157.46784 Z83.40000 E0.50819 F2400.00000
G1 X145.58025 Y161.05249 Z83.40000 E0.12002 F2400.00000
G1 X145.98801 Y160.92000 Z83.40000 E0.00707 F2400.00000
; Layers: 417
G0 X145.98801 Y160.92000 Z83.60000 F2400.00000
G1 X160.02800 Y174.60600 Z83.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z83.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z83.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z83.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z83.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z83.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z83.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z83.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z83.60000 E0.64704 F2400.00000
G1 X146.56300 Y157.57201 Z83.60000 E0.53491 F2400.00000
G1 X145.98801 Y160.92000 Z83.60000 E0.11210 F2400.00000
G1 X145.58020 Y161.05245 Z83.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z83.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z83.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z83.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z83.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z83.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z83.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z83.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z83.60000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z83.60000 E0.62825 F2400.00000
G1 X146.18897 Y157.50781 Z83.60000 E0.50953 F2400.00000
G1 X145.58020 Y161.05245 Z83.60000 E0.11869 F2400.00000
G1 X145.98801 Y160.92000 Z83.60000 E0.00707 F2400.00000
; Layers: 418
G0 X145.98801 Y160.92000 Z83.80000 F2400.00000
G1 X160.02800 Y174.60600 Z83.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z83.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z83.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z83.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z83.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z83.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z83.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z83.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z83.80000 E0.64704 F2400.00000
G1 X146.55600 Y157.61099 Z83.80000 E0.53621 F2400.00000
G1 X145.98801 Y160.92000 Z83.80000 E0.11079 F2400.00000
G1 X145.58022 Y161.05246 Z83.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z83.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z83.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z83.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z83.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z83.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z83.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z83.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z83.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z83.80000 E0.62825 F2400.00000
G1 X146.18197 Y157.54681 Z83.80000 E0.51084 F2400.00000
G1 X145.58022 Y161.05246 Z83.80000 E0.11738 F2400.00000
G1 X145.98801 Y160.92000 Z83.80000 E0.00707 F2400.00000
; Layers: 419
G0 X145.98801 Y160.92000 Z84.00000 F2400.00000
G1 X160.02800 Y174.60600 Z84.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z84.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z84.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z84.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z84.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z84.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z84.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z84.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z84.00000 E0.64704 F2400.00000
G1 X146.54900 Y157.64999 Z84.00000 E0.53752 F2400.00000
G1 X145.98801 Y160.92000 Z84.00000 E0.10949 F2400.00000
G1 X145.58023 Y161.05248 Z84.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z84.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z84.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z84.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z84.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z84.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z84.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z84.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z84.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z84.00000 E0.62825 F2400.00000
G1 X146.17496 Y157.58583 Z84.00000 E0.51214 F2400.00000
G1 X145.58023 Y161.05248 Z84.00000 E0.11607 F2400.00000
G1 X145.98801 Y160.92000 Z84.00000 E0.00707 F2400.00000
; Layers: 420
G0 X145.98801 Y160.92000 Z84.20000 F2400.00000
G1 X160.02800 Y174.60600 Z84.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z84.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z84.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z84.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z84.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z84.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z84.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z84.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z84.20000 E0.64704 F2400.00000
G1 X146.54201 Y157.68900 Z84.20000 E0.53883 F2400.00000
G1 X145.98801 Y160.92000 Z84.20000 E0.10818 F2400.00000
G1 X145.58025 Y161.05249 Z84.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z84.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z84.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z84.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z84.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z84.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z84.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z84.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z84.20000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z84.20000 E0.62825 F2400.00000
G1 X146.16797 Y157.62484 Z84.20000 E0.51345 F2400.00000
G1 X145.58025 Y161.05249 Z84.20000 E0.11476 F2400.00000
G1 X145.98801 Y160.92000 Z84.20000 E0.00707 F2400.00000
; Layers: 421
G0 X145.98801 Y160.92000 Z84.40000 F2400.00000
G1 X160.02800 Y174.60600 Z84.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z84.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z84.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z84.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z84.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z84.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z84.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z84.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z84.40000 E0.64704 F2400.00000
G1 X146.53600 Y157.72900 Z84.40000 E0.54016 F2400.00000
G1 X145.98801 Y160.92000 Z84.40000 E0.10684 F2400.00000
G1 X145.58021 Y161.05245 Z84.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z84.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z84.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z84.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z84.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z84.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z84.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z84.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z84.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z84.40000 E0.62825 F2400.00000
G1 X146.16196 Y157.66481 Z84.40000 E0.51479 F2400.00000
G1 X145.58021 Y161.05245 Z84.40000 E0.11343 F2400.00000
G1 X145.98801 Y160.92000 Z84.40000 E0.00707 F2400.00000
; Layers: 422
G0 X145.98801 Y160.92000 Z84.60000 F2400.00000
G1 X160.02800 Y174.60600 Z84.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z84.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z84.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z84.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z84.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z84.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z84.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z84.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z84.60000 E0.64704 F2400.00000
G1 X146.52901 Y157.76801 Z84.60000 E0.54147 F2400.00000
G1 X145.98801 Y160.92000 Z84.60000 E0.10554 F2400.00000
G1 X145.58022 Y161.05247 Z84.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z84.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z84.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z84.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z84.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z84.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z84.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z84.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z84.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z84.60000 E0.62825 F2400.00000
G1 X146.15497 Y157.70383 Z84.60000 E0.51609 F2400.00000
G1 X145.58022 Y161.05247 Z84.60000 E0.11212 F2400.00000
G1 X145.98801 Y160.92000 Z84.60000 E0.00707 F2400.00000
; Layers: 423
G0 X145.98801 Y160.92000 Z84.80000 F2400.00000
G1 X160.02800 Y174.60600 Z84.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z84.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z84.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z84.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z84.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z84.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z84.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z84.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z84.80000 E0.64704 F2400.00000
G1 X146.52200 Y157.80701 Z84.80000 E0.54278 F2400.00000
G1 X145.98801 Y160.92000 Z84.80000 E0.10423 F2400.00000
G1 X145.58024 Y161.05248 Z84.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z84.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z84.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z84.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z84.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z84.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z84.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z84.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z84.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z84.80000 E0.62825 F2400.00000
G1 X146.14797 Y157.74284 Z84.80000 E0.51740 F2400.00000
G1 X145.58024 Y161.05248 Z84.80000 E0.11081 F2400.00000
G1 X145.98801 Y160.92000 Z84.80000 E0.00707 F2400.00000
; Layers: 424
G0 X145.98801 Y160.92000 Z85.00000 F2400.00000
G1 X160.02800 Y174.60600 Z85.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z85.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z85.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z85.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z85.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z85.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z85.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z85.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z85.00000 E0.64704 F2400.00000
G1 X146.51500 Y157.84700 Z85.00000 E0.54412 F2400.00000
G1 X145.98801 Y160.92000 Z85.00000 E0.10289 F2400.00000
G1 X145.58025 Y161.05249 Z85.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z85.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z85.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z85.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z85.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z85.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z85.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z85.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z85.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z85.00000 E0.62825 F2400.00000
G1 X146.14096 Y157.78284 Z85.00000 E0.51874 F2400.00000
G1 X145.58025 Y161.05249 Z85.00000 E0.10947 F2400.00000
G1 X145.98801 Y160.92000 Z85.00000 E0.00707 F2400.00000
; Layers: 425
G0 X145.98801 Y160.92000 Z85.20000 F2400.00000
G1 X160.02800 Y174.60600 Z85.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z85.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z85.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z85.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z85.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z85.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z85.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z85.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z85.20000 E0.64704 F2400.00000
G1 X146.50900 Y157.88600 Z85.20000 E0.54542 F2400.00000
G1 X145.98801 Y160.92000 Z85.20000 E0.10159 F2400.00000
G1 X145.58021 Y161.05245 Z85.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z85.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z85.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z85.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z85.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z85.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z85.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z85.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z85.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z85.20000 E0.62825 F2400.00000
G1 X146.13497 Y157.82181 Z85.20000 E0.52004 F2400.00000
G1 X145.58021 Y161.05245 Z85.20000 E0.10817 F2400.00000
G1 X145.98801 Y160.92000 Z85.20000 E0.00707 F2400.00000
; Layers: 426
G0 X145.98801 Y160.92000 Z85.40000 F2400.00000
G1 X160.02800 Y174.60600 Z85.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z85.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z85.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z85.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z85.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z85.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z85.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z85.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z85.40000 E0.64704 F2400.00000
G1 X146.50200 Y157.92500 Z85.40000 E0.54673 F2400.00000
G1 X145.98801 Y160.92000 Z85.40000 E0.10028 F2400.00000
G1 X145.58022 Y161.05247 Z85.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z85.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z85.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z85.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z85.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z85.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z85.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z85.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z85.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z85.40000 E0.62825 F2400.00000
G1 X146.12796 Y157.86083 Z85.40000 E0.52135 F2400.00000
G1 X145.58022 Y161.05247 Z85.40000 E0.10686 F2400.00000
G1 X145.98801 Y160.92000 Z85.40000 E0.00707 F2400.00000
; Layers: 427
G0 X145.98801 Y160.92000 Z85.60000 F2400.00000
G1 X160.02800 Y174.60600 Z85.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z85.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z85.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z85.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z85.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z85.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z85.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z85.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z85.60000 E0.64704 F2400.00000
G1 X146.49500 Y157.96400 Z85.60000 E0.54804 F2400.00000
G1 X145.98801 Y160.92000 Z85.60000 E0.09897 F2400.00000
G1 X145.58024 Y161.05249 Z85.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z85.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z85.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z85.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z85.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z85.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z85.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z85.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z85.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z85.60000 E0.62825 F2400.00000
G1 X146.12096 Y157.89984 Z85.60000 E0.52266 F2400.00000
G1 X145.58024 Y161.05249 Z85.60000 E0.10556 F2400.00000
G1 X145.98801 Y160.92000 Z85.60000 E0.00707 F2400.00000
; Layers: 428
G0 X145.98801 Y160.92000 Z85.80000 F2400.00000
G1 X160.02800 Y174.60600 Z85.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z85.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z85.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z85.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z85.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z85.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z85.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z85.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z85.80000 E0.64704 F2400.00000
G1 X146.48900 Y158.00400 Z85.80000 E0.54937 F2400.00000
G1 X145.98801 Y160.92000 Z85.80000 E0.09764 F2400.00000
G1 X145.58019 Y161.05244 Z85.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z85.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z85.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z85.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z85.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z85.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z85.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z85.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z85.80000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z85.80000 E0.62825 F2400.00000
G1 X146.11497 Y157.93979 Z85.80000 E0.52399 F2400.00000
G1 X145.58019 Y161.05244 Z85.80000 E0.10422 F2400.00000
G1 X145.98801 Y160.92000 Z85.80000 E0.00707 F2400.00000
; Layers: 429
G0 X145.98801 Y160.92000 Z86.00000 F2400.00000
G1 X160.02800 Y174.60600 Z86.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z86.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z86.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z86.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z86.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z86.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z86.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z86.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z86.00000 E0.64704 F2400.00000
G1 X146.48199 Y158.04300 Z86.00000 E0.55068 F2400.00000
G1 X145.98801 Y160.92000 Z86.00000 E0.09633 F2400.00000
G1 X145.58021 Y161.05245 Z86.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z86.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z86.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z86.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z86.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z86.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z86.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z86.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z86.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z86.00000 E0.62825 F2400.00000
G1 X146.10796 Y157.97881 Z86.00000 E0.52530 F2400.00000
G1 X145.58021 Y161.05245 Z86.00000 E0.10291 F2400.00000
G1 X145.98801 Y160.92000 Z86.00000 E0.00707 F2400.00000
; Layers: 430
G0 X145.98801 Y160.92000 Z86.20000 F2400.00000
G1 X160.02800 Y174.60600 Z86.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z86.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z86.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z86.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z86.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z86.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z86.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z86.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z86.20000 E0.64704 F2400.00000
G1 X146.47501 Y158.08200 Z86.20000 E0.55198 F2400.00000
G1 X145.98801 Y160.92000 Z86.20000 E0.09502 F2400.00000
G1 X145.58023 Y161.05247 Z86.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z86.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z86.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z86.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z86.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z86.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z86.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z86.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z86.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z86.20000 E0.62825 F2400.00000
G1 X146.10097 Y158.01783 Z86.20000 E0.52661 F2400.00000
G1 X145.58023 Y161.05247 Z86.20000 E0.10161 F2400.00000
G1 X145.98801 Y160.92000 Z86.20000 E0.00707 F2400.00000
; Layers: 431
G0 X145.98801 Y160.92000 Z86.40000 F2400.00000
G1 X160.02800 Y174.60600 Z86.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z86.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z86.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z86.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z86.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z86.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z86.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z86.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z86.40000 E0.64704 F2400.00000
G1 X146.46800 Y158.12100 Z86.40000 E0.55329 F2400.00000
G1 X145.98801 Y160.92000 Z86.40000 E0.09372 F2400.00000
G1 X145.58025 Y161.05249 Z86.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z86.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z86.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z86.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z86.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z86.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z86.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z86.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z86.40000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z86.40000 E0.62825 F2400.00000
G1 X146.09396 Y158.05685 Z86.40000 E0.52792 F2400.00000
G1 X145.58025 Y161.05249 Z86.40000 E0.10030 F2400.00000
G1 X145.98801 Y160.92000 Z86.40000 E0.00707 F2400.00000
; Layers: 432
G0 X145.98801 Y160.92000 Z86.60000 F2400.00000
G1 X160.02800 Y174.60600 Z86.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z86.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z86.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z86.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z86.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z86.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z86.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z86.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z86.60000 E0.64704 F2400.00000
G1 X146.46201 Y158.16100 Z86.60000 E0.55463 F2400.00000
G1 X145.98801 Y160.92000 Z86.60000 E0.09238 F2400.00000
G1 X145.58019 Y161.05244 Z86.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z86.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z86.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z86.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z86.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z86.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z86.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z86.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z86.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z86.60000 E0.62825 F2400.00000
G1 X146.08798 Y158.09679 Z86.60000 E0.52925 F2400.00000
G1 X145.58019 Y161.05244 Z86.60000 E0.09897 F2400.00000
G1 X145.98801 Y160.92000 Z86.60000 E0.00707 F2400.00000
; Layers: 433
G0 X145.98801 Y160.92000 Z86.80000 F2400.00000
G1 X160.02800 Y174.60600 Z86.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z86.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z86.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z86.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z86.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z86.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z86.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z86.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z86.80000 E0.64704 F2400.00000
G1 X146.45500 Y158.20000 Z86.80000 E0.55593 F2400.00000
G1 X145.98801 Y160.92000 Z86.80000 E0.09107 F2400.00000
G1 X145.58021 Y161.05246 Z86.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z86.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z86.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z86.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z86.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z86.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z86.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z86.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z86.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z86.80000 E0.62825 F2400.00000
G1 X146.08097 Y158.13581 Z86.80000 E0.53056 F2400.00000
G1 X145.58021 Y161.05246 Z86.80000 E0.09766 F2400.00000
G1 X145.98801 Y160.92000 Z86.80000 E0.00707 F2400.00000
; Layers: 434
G0 X145.98801 Y160.92000 Z87.00000 F2400.00000
G1 X160.02800 Y174.60600 Z87.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z87.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z87.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z87.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z87.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z87.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z87.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z87.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z87.00000 E0.64704 F2400.00000
G1 X146.44800 Y158.23900 Z87.00000 E0.55724 F2400.00000
G1 X145.98801 Y160.92000 Z87.00000 E0.08977 F2400.00000
G1 X145.58023 Y161.05248 Z87.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z87.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z87.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z87.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z87.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z87.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z87.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z87.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z87.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z87.00000 E0.62825 F2400.00000
G1 X146.07396 Y158.17483 Z87.00000 E0.53187 F2400.00000
G1 X145.58023 Y161.05248 Z87.00000 E0.09635 F2400.00000
G1 X145.98801 Y160.92000 Z87.00000 E0.00707 F2400.00000
; Layers: 435
G0 X145.98801 Y160.92000 Z87.20000 F2400.00000
G1 X160.02800 Y174.60600 Z87.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z87.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z87.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z87.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z87.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z87.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z87.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z87.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z87.20000 E0.64704 F2400.00000
G1 X146.44099 Y158.27901 Z87.20000 E0.55858 F2400.00000
G1 X145.98801 Y160.92000 Z87.20000 E0.08843 F2400.00000
G1 X145.58024 Y161.05248 Z87.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z87.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z87.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z87.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z87.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z87.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z87.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z87.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z87.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z87.20000 E0.62825 F2400.00000
G1 X146.06696 Y158.21485 Z87.20000 E0.53321 F2400.00000
G1 X145.58024 Y161.05248 Z87.20000 E0.09501 F2400.00000
G1 X145.98801 Y160.92000 Z87.20000 E0.00707 F2400.00000
; Layers: 436
G0 X145.98801 Y160.92000 Z87.40000 F2400.00000
G1 X160.02800 Y174.60600 Z87.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z87.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z87.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z87.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z87.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z87.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z87.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z87.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z87.40000 E0.64704 F2400.00000
G1 X146.43500 Y158.31799 Z87.40000 E0.55988 F2400.00000
G1 X145.98801 Y160.92000 Z87.40000 E0.08712 F2400.00000
G1 X145.58020 Y161.05244 Z87.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z87.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z87.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z87.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z87.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z87.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z87.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z87.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z87.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z87.40000 E0.62825 F2400.00000
G1 X146.06097 Y158.25379 Z87.40000 E0.53451 F2400.00000
G1 X145.58020 Y161.05244 Z87.40000 E0.09371 F2400.00000
G1 X145.98801 Y160.92000 Z87.40000 E0.00707 F2400.00000
; Layers: 437
G0 X145.98801 Y160.92000 Z87.60000 F2400.00000
G1 X160.02800 Y174.60600 Z87.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z87.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z87.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z87.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z87.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z87.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z87.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z87.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z87.60000 E0.64704 F2400.00000
G1 X146.42799 Y158.35699 Z87.60000 E0.56119 F2400.00000
G1 X145.98801 Y160.92000 Z87.60000 E0.08582 F2400.00000
G1 X145.58022 Y161.05246 Z87.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z87.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z87.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z87.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z87.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z87.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z87.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z87.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z87.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z87.60000 E0.62825 F2400.00000
G1 X146.05396 Y158.29281 Z87.60000 E0.53581 F2400.00000
G1 X145.58022 Y161.05246 Z87.60000 E0.09240 F2400.00000
G1 X145.98801 Y160.92000 Z87.60000 E0.00707 F2400.00000
; Layers: 438
G0 X145.98801 Y160.92000 Z87.80000 F2400.00000
G1 X160.02800 Y174.60600 Z87.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z87.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z87.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z87.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z87.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z87.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z87.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z87.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z87.80000 E0.64704 F2400.00000
G1 X146.42101 Y158.39600 Z87.80000 E0.56250 F2400.00000
G1 X145.98801 Y160.92000 Z87.80000 E0.08451 F2400.00000
G1 X145.58024 Y161.05248 Z87.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z87.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z87.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z87.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z87.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z87.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z87.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z87.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z87.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z87.80000 E0.62825 F2400.00000
G1 X146.04697 Y158.33183 Z87.80000 E0.53712 F2400.00000
G1 X145.58024 Y161.05248 Z87.80000 E0.09109 F2400.00000
G1 X145.98801 Y160.92000 Z87.80000 E0.00707 F2400.00000
; Layers: 439
G0 X145.98801 Y160.92000 Z88.00000 F2400.00000
G1 X160.02800 Y174.60600 Z88.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z88.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z88.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z88.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z88.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z88.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z88.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z88.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z88.00000 E0.64704 F2400.00000
G1 X146.41400 Y158.43600 Z88.00000 E0.56384 F2400.00000
G1 X145.98801 Y160.92000 Z88.00000 E0.08317 F2400.00000
G1 X145.58024 Y161.05249 Z88.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z88.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z88.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z88.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z88.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z88.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z88.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z88.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z88.00000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z88.00000 E0.62825 F2400.00000
G1 X146.03996 Y158.37185 Z88.00000 E0.53846 F2400.00000
G1 X145.58024 Y161.05249 Z88.00000 E0.08975 F2400.00000
G1 X145.98801 Y160.92000 Z88.00000 E0.00707 F2400.00000
; Layers: 440
G0 X145.98801 Y160.92000 Z88.20000 F2400.00000
G1 X160.02800 Y174.60600 Z88.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z88.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z88.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z88.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z88.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z88.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z88.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z88.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z88.20000 E0.64704 F2400.00000
G1 X146.40800 Y158.47501 Z88.20000 E0.56514 F2400.00000
G1 X145.98801 Y160.92000 Z88.20000 E0.08187 F2400.00000
G1 X145.58020 Y161.05244 Z88.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z88.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z88.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z88.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z88.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z88.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z88.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z88.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z88.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z88.20000 E0.62825 F2400.00000
G1 X146.03397 Y158.41081 Z88.20000 E0.53976 F2400.00000
G1 X145.58020 Y161.05244 Z88.20000 E0.08845 F2400.00000
G1 X145.98801 Y160.92000 Z88.20000 E0.00707 F2400.00000
; Layers: 441
G0 X145.98801 Y160.92000 Z88.40000 F2400.00000
G1 X160.02800 Y174.60600 Z88.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z88.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z88.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z88.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z88.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z88.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z88.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z88.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z88.40000 E0.64704 F2400.00000
G1 X146.40100 Y158.51401 Z88.40000 E0.56645 F2400.00000
G1 X145.98801 Y160.92000 Z88.40000 E0.08056 F2400.00000
G1 X145.58022 Y161.05246 Z88.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z88.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z88.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z88.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z88.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z88.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z88.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z88.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z88.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z88.40000 E0.62825 F2400.00000
G1 X146.02697 Y158.44983 Z88.40000 E0.54107 F2400.00000
G1 X145.58022 Y161.05246 Z88.40000 E0.08714 F2400.00000
G1 X145.98801 Y160.92000 Z88.40000 E0.00707 F2400.00000
; Layers: 442
G0 X145.98801 Y160.92000 Z88.60000 F2400.00000
G1 X160.02800 Y174.60600 Z88.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z88.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z88.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z88.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z88.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z88.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z88.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z88.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z88.60000 E0.64704 F2400.00000
G1 X146.39400 Y158.55299 Z88.60000 E0.56776 F2400.00000
G1 X145.98801 Y160.92000 Z88.60000 E0.07925 F2400.00000
G1 X145.58024 Y161.05248 Z88.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z88.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z88.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z88.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z88.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z88.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z88.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z88.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z88.60000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z88.60000 E0.62825 F2400.00000
G1 X146.01996 Y158.48883 Z88.60000 E0.54238 F2400.00000
G1 X145.58024 Y161.05248 Z88.60000 E0.08584 F2400.00000
G1 X145.98801 Y160.92000 Z88.60000 E0.00707 F2400.00000
; Layers: 443
G0 X145.98801 Y160.92000 Z88.80000 F2400.00000
G1 X160.02800 Y174.60600 Z88.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z88.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z88.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z88.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z88.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z88.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z88.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z88.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z88.80000 E0.64704 F2400.00000
G1 X146.38699 Y158.59300 Z88.80000 E0.56910 F2400.00000
G1 X145.98801 Y160.92000 Z88.80000 E0.07791 F2400.00000
G1 X145.58025 Y161.05249 Z88.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z88.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z88.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z88.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z88.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z88.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z88.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z88.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z88.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z88.80000 E0.62825 F2400.00000
G1 X146.01295 Y158.52885 Z88.80000 E0.54372 F2400.00000
G1 X145.58025 Y161.05249 Z88.80000 E0.08450 F2400.00000
G1 X145.98801 Y160.92000 Z88.80000 E0.00707 F2400.00000
; Layers: 444
G0 X145.98801 Y160.92000 Z89.00000 F2400.00000
G1 X160.02800 Y174.60600 Z89.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z89.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z89.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z89.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z89.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z89.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z89.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z89.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z89.00000 E0.64704 F2400.00000
G1 X146.38100 Y158.63200 Z89.00000 E0.57040 F2400.00000
G1 X145.98801 Y160.92000 Z89.00000 E0.07661 F2400.00000
G1 X145.58020 Y161.05244 Z89.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z89.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z89.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z89.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z89.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z89.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z89.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z89.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z89.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z89.00000 E0.62825 F2400.00000
G1 X146.00697 Y158.56781 Z89.00000 E0.54502 F2400.00000
G1 X145.58020 Y161.05244 Z89.00000 E0.08319 F2400.00000
G1 X145.98801 Y160.92000 Z89.00000 E0.00707 F2400.00000
; Layers: 445
G0 X145.98801 Y160.92000 Z89.20000 F2400.00000
G1 X160.02800 Y174.60600 Z89.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z89.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z89.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z89.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z89.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z89.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z89.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z89.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z89.20000 E0.64704 F2400.00000
G1 X146.37399 Y158.67101 Z89.20000 E0.57171 F2400.00000
G1 X145.98801 Y160.92000 Z89.20000 E0.07530 F2400.00000
G1 X145.58022 Y161.05247 Z89.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z89.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z89.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z89.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z89.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z89.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z89.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z89.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z89.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z89.20000 E0.62825 F2400.00000
G1 X145.99996 Y158.60683 Z89.20000 E0.54633 F2400.00000
G1 X145.58022 Y161.05247 Z89.20000 E0.08189 F2400.00000
G1 X145.98801 Y160.92000 Z89.20000 E0.00707 F2400.00000
; Layers: 446
G0 X145.98801 Y160.92000 Z89.40000 F2400.00000
G1 X160.02800 Y174.60600 Z89.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z89.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z89.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z89.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z89.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z89.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z89.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z89.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z89.40000 E0.64704 F2400.00000
G1 X146.36700 Y158.71100 Z89.40000 E0.57305 F2400.00000
G1 X145.98801 Y160.92000 Z89.40000 E0.07396 F2400.00000
G1 X145.58023 Y161.05248 Z89.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z89.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z89.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z89.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z89.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z89.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z89.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z89.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z89.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z89.40000 E0.62825 F2400.00000
G1 X145.99297 Y158.64683 Z89.40000 E0.54767 F2400.00000
G1 X145.58023 Y161.05248 Z89.40000 E0.08055 F2400.00000
G1 X145.98801 Y160.92000 Z89.40000 E0.00707 F2400.00000
; Layers: 447
G0 X145.98801 Y160.92000 Z89.60000 F2400.00000
G1 X160.02800 Y174.60600 Z89.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z89.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z89.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z89.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z89.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z89.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z89.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z89.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z89.60000 E0.64704 F2400.00000
G1 X146.36099 Y158.75000 Z89.60000 E0.57435 F2400.00000
G1 X145.98801 Y160.92000 Z89.60000 E0.07266 F2400.00000
G1 X145.58018 Y161.05243 Z89.60000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z89.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z89.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z89.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z89.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z89.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z89.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z89.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z89.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z89.60000 E0.62825 F2400.00000
G1 X145.98697 Y158.68578 Z89.60000 E0.54897 F2400.00000
G1 X145.58018 Y161.05243 Z89.60000 E0.07924 F2400.00000
G1 X145.98801 Y160.92000 Z89.60000 E0.00708 F2400.00000
; Layers: 448
G0 X145.98801 Y160.92000 Z89.80000 F2400.00000
G1 X160.02800 Y174.60600 Z89.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z89.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z89.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z89.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z89.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z89.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z89.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z89.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z89.80000 E0.64704 F2400.00000
G1 X146.35400 Y158.78900 Z89.80000 E0.57565 F2400.00000
G1 X145.98801 Y160.92000 Z89.80000 E0.07135 F2400.00000
G1 X145.58020 Y161.05245 Z89.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z89.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z89.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z89.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z89.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z89.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z89.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z89.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z89.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z89.80000 E0.62825 F2400.00000
G1 X145.97997 Y158.72480 Z89.80000 E0.55028 F2400.00000
G1 X145.58020 Y161.05245 Z89.80000 E0.07794 F2400.00000
G1 X145.98801 Y160.92000 Z89.80000 E0.00707 F2400.00000
; Layers: 449
G0 X145.98801 Y160.92000 Z90.00000 F2400.00000
G1 X160.02800 Y174.60600 Z90.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z90.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z90.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z90.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z90.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z90.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z90.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z90.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z90.00000 E0.64704 F2400.00000
G1 X146.34700 Y158.82800 Z90.00000 E0.57696 F2400.00000
G1 X145.98801 Y160.92000 Z90.00000 E0.07004 F2400.00000
G1 X145.58023 Y161.05247 Z90.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z90.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z90.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z90.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z90.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z90.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z90.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z90.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z90.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z90.00000 E0.62825 F2400.00000
G1 X145.97297 Y158.76383 Z90.00000 E0.55159 F2400.00000
G1 X145.58023 Y161.05247 Z90.00000 E0.07663 F2400.00000
G1 X145.98801 Y160.92000 Z90.00000 E0.00707 F2400.00000
; Layers: 450
G0 X145.98801 Y160.92000 Z90.20000 F2400.00000
G1 X160.02800 Y174.60600 Z90.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z90.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z90.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z90.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z90.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z90.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z90.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z90.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z90.20000 E0.64704 F2400.00000
G1 X146.34000 Y158.86800 Z90.20000 E0.57830 F2400.00000
G1 X145.98801 Y160.92000 Z90.20000 E0.06871 F2400.00000
G1 X145.58024 Y161.05248 Z90.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z90.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z90.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z90.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z90.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z90.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z90.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z90.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z90.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z90.20000 E0.62825 F2400.00000
G1 X145.96596 Y158.80383 Z90.20000 E0.55293 F2400.00000
G1 X145.58024 Y161.05248 Z90.20000 E0.07529 F2400.00000
G1 X145.98801 Y160.92000 Z90.20000 E0.00707 F2400.00000
; Layers: 451
G0 X145.98801 Y160.92000 Z90.40000 F2400.00000
G1 X160.02800 Y174.60600 Z90.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z90.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z90.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z90.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z90.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z90.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z90.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z90.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z90.40000 E0.64704 F2400.00000
G1 X146.33400 Y158.90700 Z90.40000 E0.57960 F2400.00000
G1 X145.98801 Y160.92000 Z90.40000 E0.06740 F2400.00000
G1 X145.58018 Y161.05243 Z90.40000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z90.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z90.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z90.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z90.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z90.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z90.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z90.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z90.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z90.40000 E0.62825 F2400.00000
G1 X145.95997 Y158.84278 Z90.40000 E0.55423 F2400.00000
G1 X145.58018 Y161.05243 Z90.40000 E0.07399 F2400.00000
G1 X145.98801 Y160.92000 Z90.40000 E0.00708 F2400.00000
; Layers: 452
G0 X145.98801 Y160.92000 Z90.60000 F2400.00000
G1 X160.02800 Y174.60600 Z90.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z90.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z90.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z90.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z90.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z90.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z90.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z90.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z90.60000 E0.64704 F2400.00000
G1 X146.32700 Y158.94600 Z90.60000 E0.58091 F2400.00000
G1 X145.98801 Y160.92000 Z90.60000 E0.06610 F2400.00000
G1 X145.58021 Y161.05245 Z90.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z90.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z90.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z90.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z90.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z90.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z90.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z90.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z90.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z90.60000 E0.62825 F2400.00000
G1 X145.95296 Y158.88181 Z90.60000 E0.55553 F2400.00000
G1 X145.58021 Y161.05245 Z90.60000 E0.07268 F2400.00000
G1 X145.98801 Y160.92000 Z90.60000 E0.00707 F2400.00000
; Layers: 453
G0 X145.98801 Y160.92000 Z90.80000 F2400.00000
G1 X160.02800 Y174.60600 Z90.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z90.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z90.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z90.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z90.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z90.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z90.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z90.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z90.80000 E0.64704 F2400.00000
G1 X146.32001 Y158.98500 Z90.80000 E0.58222 F2400.00000
G1 X145.98801 Y160.92000 Z90.80000 E0.06479 F2400.00000
G1 X145.58023 Y161.05248 Z90.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z90.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z90.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z90.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z90.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z90.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z90.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z90.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z90.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z90.80000 E0.62825 F2400.00000
G1 X145.94597 Y158.92083 Z90.80000 E0.55684 F2400.00000
G1 X145.58023 Y161.05248 Z90.80000 E0.07137 F2400.00000
G1 X145.98801 Y160.92000 Z90.80000 E0.00707 F2400.00000
; Layers: 454
G0 X145.98801 Y160.92000 Z91.00000 F2400.00000
G1 X160.02800 Y174.60600 Z91.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z91.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z91.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z91.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z91.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z91.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z91.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z91.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z91.00000 E0.64704 F2400.00000
G1 X146.31300 Y159.02499 Z91.00000 E0.58356 F2400.00000
G1 X145.98801 Y160.92000 Z91.00000 E0.06345 F2400.00000
G1 X145.58024 Y161.05249 Z91.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z91.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z91.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z91.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z91.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z91.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z91.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z91.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z91.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z91.00000 E0.62825 F2400.00000
G1 X145.93897 Y158.96084 Z91.00000 E0.55818 F2400.00000
G1 X145.58024 Y161.05249 Z91.00000 E0.07003 F2400.00000
G1 X145.98801 Y160.92000 Z91.00000 E0.00707 F2400.00000
; Layers: 455
G0 X145.98801 Y160.92000 Z91.20000 F2400.00000
G1 X160.02800 Y174.60600 Z91.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z91.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z91.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z91.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z91.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z91.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z91.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z91.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z91.20000 E0.64704 F2400.00000
G1 X146.30701 Y159.06400 Z91.20000 E0.58486 F2400.00000
G1 X145.98801 Y160.92000 Z91.20000 E0.06215 F2400.00000
G1 X145.58018 Y161.05243 Z91.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z91.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z91.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z91.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z91.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z91.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z91.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z91.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z91.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z91.20000 E0.62825 F2400.00000
G1 X145.93298 Y158.99978 Z91.20000 E0.55948 F2400.00000
G1 X145.58018 Y161.05243 Z91.20000 E0.06873 F2400.00000
G1 X145.98801 Y160.92000 Z91.20000 E0.00707 F2400.00000
; Layers: 456
G0 X145.98801 Y160.92000 Z91.40000 F2400.00000
G1 X160.02800 Y174.60600 Z91.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z91.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z91.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z91.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z91.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z91.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z91.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z91.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z91.40000 E0.64704 F2400.00000
G1 X146.30000 Y159.10300 Z91.40000 E0.58617 F2400.00000
G1 X145.98801 Y160.92000 Z91.40000 E0.06084 F2400.00000
G1 X145.58021 Y161.05245 Z91.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z91.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z91.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z91.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z91.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z91.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z91.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z91.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z91.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z91.40000 E0.62825 F2400.00000
G1 X145.92597 Y159.03881 Z91.40000 E0.56079 F2400.00000
G1 X145.58021 Y161.05245 Z91.40000 E0.06742 F2400.00000
G1 X145.98801 Y160.92000 Z91.40000 E0.00707 F2400.00000
; Layers: 457
G0 X145.98801 Y160.92000 Z91.60000 F2400.00000
G1 X160.02800 Y174.60600 Z91.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z91.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z91.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z91.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z91.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z91.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z91.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z91.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z91.60000 E0.64704 F2400.00000
G1 X146.29300 Y159.14301 Z91.60000 E0.58751 F2400.00000
G1 X145.98801 Y160.92000 Z91.60000 E0.05950 F2400.00000
G1 X145.58022 Y161.05247 Z91.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z91.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z91.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z91.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z91.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z91.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z91.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z91.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z91.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z91.60000 E0.62825 F2400.00000
G1 X145.91897 Y159.07883 Z91.60000 E0.56213 F2400.00000
G1 X145.58022 Y161.05247 Z91.60000 E0.06608 F2400.00000
G1 X145.98801 Y160.92000 Z91.60000 E0.00707 F2400.00000
; Layers: 458
G0 X145.98801 Y160.92000 Z91.80000 F2400.00000
G1 X160.02800 Y174.60600 Z91.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z91.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z91.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z91.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z91.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z91.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z91.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z91.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z91.80000 E0.64704 F2400.00000
G1 X146.28600 Y159.18201 Z91.80000 E0.58882 F2400.00000
G1 X145.98801 Y160.92000 Z91.80000 E0.05819 F2400.00000
G1 X145.58025 Y161.05250 Z91.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z91.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z91.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z91.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z91.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z91.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z91.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z91.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z91.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z91.80000 E0.62825 F2400.00000
G1 X145.91196 Y159.11786 Z91.80000 E0.56344 F2400.00000
G1 X145.58025 Y161.05250 Z91.80000 E0.06477 F2400.00000
G1 X145.98801 Y160.92000 Z91.80000 E0.00707 F2400.00000
; Layers: 459
G0 X145.98801 Y160.92000 Z92.00000 F2400.00000
G1 X160.02800 Y174.60600 Z92.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z92.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z92.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z92.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z92.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z92.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z92.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z92.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z92.00000 E0.64704 F2400.00000
G1 X146.28000 Y159.22099 Z92.00000 E0.59012 F2400.00000
G1 X145.98801 Y160.92000 Z92.00000 E0.05689 F2400.00000
G1 X145.58018 Y161.05243 Z92.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z92.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z92.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z92.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z92.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z92.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z92.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z92.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z92.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z92.00000 E0.62825 F2400.00000
G1 X145.90597 Y159.15678 Z92.00000 E0.56474 F2400.00000
G1 X145.58018 Y161.05243 Z92.00000 E0.06347 F2400.00000
G1 X145.98801 Y160.92000 Z92.00000 E0.00707 F2400.00000
; Layers: 460
G0 X145.98801 Y160.92000 Z92.20000 F2400.00000
G1 X160.02800 Y174.60600 Z92.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z92.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z92.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z92.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z92.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z92.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z92.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z92.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z92.20000 E0.64704 F2400.00000
G1 X146.27299 Y159.25999 Z92.20000 E0.59143 F2400.00000
G1 X145.98801 Y160.92000 Z92.20000 E0.05558 F2400.00000
G1 X145.58021 Y161.05246 Z92.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z92.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z92.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z92.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z92.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z92.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z92.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z92.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z92.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z92.20000 E0.62825 F2400.00000
G1 X145.89896 Y159.19581 Z92.20000 E0.56605 F2400.00000
G1 X145.58021 Y161.05246 Z92.20000 E0.06217 F2400.00000
G1 X145.98801 Y160.92000 Z92.20000 E0.00707 F2400.00000
; Layers: 461
G0 X145.98801 Y160.92000 Z92.40000 F2400.00000
G1 X160.02800 Y174.60600 Z92.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z92.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z92.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z92.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z92.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z92.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z92.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z92.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z92.40000 E0.64704 F2400.00000
G1 X146.26601 Y159.30000 Z92.40000 E0.59277 F2400.00000
G1 X145.98801 Y160.92000 Z92.40000 E0.05424 F2400.00000
G1 X145.58023 Y161.05247 Z92.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z92.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z92.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z92.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z92.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z92.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z92.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z92.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z92.40000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z92.40000 E0.62825 F2400.00000
G1 X145.89197 Y159.23583 Z92.40000 E0.56739 F2400.00000
G1 X145.58023 Y161.05247 Z92.40000 E0.06083 F2400.00000
G1 X145.98801 Y160.92000 Z92.40000 E0.00707 F2400.00000
; Layers: 462
G0 X145.98801 Y160.92000 Z92.60000 F2400.00000
G1 X160.02800 Y174.60600 Z92.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z92.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z92.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z92.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z92.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z92.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z92.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z92.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z92.60000 E0.64704 F2400.00000
G1 X146.25999 Y159.33900 Z92.60000 E0.59407 F2400.00000
G1 X145.98801 Y160.92000 Z92.60000 E0.05294 F2400.00000
G1 X145.58015 Y161.05240 Z92.60000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z92.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z92.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z92.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z92.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z92.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z92.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z92.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z92.60000 E0.62825 F2400.00000
G1 X148.79898 Y142.28972 Z92.60000 E0.62825 F2400.00000
G1 X145.88597 Y159.27476 Z92.60000 E0.56869 F2400.00000
G1 X145.58015 Y161.05240 Z92.60000 E0.05952 F2400.00000
G1 X145.98801 Y160.92000 Z92.60000 E0.00708 F2400.00000
; Layers: 463
G0 X145.98801 Y160.92000 Z92.80000 F2400.00000
G1 X160.02800 Y174.60600 Z92.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z92.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z92.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z92.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z92.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z92.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z92.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z92.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z92.80000 E0.64704 F2400.00000
G1 X146.25301 Y159.37801 Z92.80000 E0.59538 F2400.00000
G1 X145.98801 Y160.92000 Z92.80000 E0.05163 F2400.00000
G1 X145.58018 Y161.05243 Z92.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z92.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z92.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z92.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z92.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z92.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z92.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z92.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z92.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z92.80000 E0.62825 F2400.00000
G1 X145.87898 Y159.31379 Z92.80000 E0.57000 F2400.00000
G1 X145.58018 Y161.05243 Z92.80000 E0.05822 F2400.00000
G1 X145.98801 Y160.92000 Z92.80000 E0.00707 F2400.00000
; Layers: 464
G0 X145.98801 Y160.92000 Z93.00000 F2400.00000
G1 X160.02800 Y174.60600 Z93.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z93.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z93.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z93.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z93.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z93.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z93.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z93.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z93.00000 E0.64704 F2400.00000
G1 X146.24600 Y159.41701 Z93.00000 E0.59668 F2400.00000
G1 X145.98801 Y160.92000 Z93.00000 E0.05032 F2400.00000
G1 X145.58022 Y161.05246 Z93.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z93.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z93.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z93.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z93.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z93.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z93.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z93.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z93.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z93.00000 E0.62825 F2400.00000
G1 X145.87197 Y159.35282 Z93.00000 E0.57131 F2400.00000
G1 X145.58022 Y161.05246 Z93.00000 E0.05691 F2400.00000
G1 X145.98801 Y160.92000 Z93.00000 E0.00707 F2400.00000
; Layers: 465
G0 X145.98801 Y160.92000 Z93.20000 F2400.00000
G1 X160.02800 Y174.60600 Z93.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z93.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z93.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z93.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z93.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z93.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z93.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z93.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z93.20000 E0.64704 F2400.00000
G1 X146.23900 Y159.45700 Z93.20000 E0.59802 F2400.00000
G1 X145.98801 Y160.92000 Z93.20000 E0.04898 F2400.00000
G1 X145.58023 Y161.05248 Z93.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z93.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z93.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z93.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z93.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z93.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z93.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z93.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z93.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z93.20000 E0.62825 F2400.00000
G1 X145.86496 Y159.39283 Z93.20000 E0.57265 F2400.00000
G1 X145.58023 Y161.05248 Z93.20000 E0.05557 F2400.00000
G1 X145.98801 Y160.92000 Z93.20000 E0.00707 F2400.00000
; Layers: 466
G0 X145.98801 Y160.92000 Z93.40000 F2400.00000
G1 X160.02800 Y174.60600 Z93.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z93.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z93.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z93.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z93.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z93.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z93.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z93.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z93.40000 E0.64704 F2400.00000
G1 X146.23300 Y159.49600 Z93.40000 E0.59933 F2400.00000
G1 X145.98801 Y160.92000 Z93.40000 E0.04768 F2400.00000
G1 X145.58015 Y161.05240 Z93.40000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z93.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z93.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z93.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z93.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z93.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z93.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z93.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z93.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z93.40000 E0.62825 F2400.00000
G1 X145.85898 Y159.43175 Z93.40000 E0.57395 F2400.00000
G1 X145.58015 Y161.05240 Z93.40000 E0.05427 F2400.00000
G1 X145.98801 Y160.92000 Z93.40000 E0.00708 F2400.00000
; Layers: 467
G0 X145.98801 Y160.92000 Z93.60000 F2400.00000
G1 X160.02800 Y174.60600 Z93.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z93.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z93.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z93.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z93.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z93.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z93.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z93.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z93.60000 E0.64704 F2400.00000
G1 X146.22600 Y159.53500 Z93.60000 E0.60063 F2400.00000
G1 X145.98801 Y160.92000 Z93.60000 E0.04637 F2400.00000
G1 X145.58019 Y161.05243 Z93.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z93.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z93.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z93.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z93.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z93.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z93.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z93.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z93.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z93.60000 E0.62825 F2400.00000
G1 X145.85197 Y159.47079 Z93.60000 E0.57526 F2400.00000
G1 X145.58019 Y161.05243 Z93.60000 E0.05296 F2400.00000
G1 X145.98801 Y160.92000 Z93.60000 E0.00707 F2400.00000
; Layers: 468
G0 X145.98801 Y160.92000 Z93.80000 F2400.00000
G1 X160.02800 Y174.60600 Z93.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z93.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z93.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z93.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z93.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z93.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z93.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z93.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z93.80000 E0.64704 F2400.00000
G1 X146.21899 Y159.57401 Z93.80000 E0.60194 F2400.00000
G1 X145.98801 Y160.92000 Z93.80000 E0.04507 F2400.00000
G1 X145.58023 Y161.05247 Z93.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z93.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z93.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z93.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z93.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z93.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z93.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z93.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z93.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z93.80000 E0.62825 F2400.00000
G1 X145.84496 Y159.50983 Z93.80000 E0.57656 F2400.00000
G1 X145.58023 Y161.05247 Z93.80000 E0.05165 F2400.00000
G1 X145.98801 Y160.92000 Z93.80000 E0.00707 F2400.00000
; Layers: 469
G0 X145.98801 Y160.92000 Z94.00000 F2400.00000
G1 X160.02800 Y174.60600 Z94.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z94.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z94.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z94.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z94.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z94.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z94.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z94.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z94.00000 E0.64704 F2400.00000
G1 X146.21201 Y159.61400 Z94.00000 E0.60328 F2400.00000
G1 X145.98801 Y160.92000 Z94.00000 E0.04373 F2400.00000
G1 X145.58024 Y161.05249 Z94.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z94.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z94.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z94.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z94.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z94.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z94.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z94.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z94.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z94.00000 E0.62825 F2400.00000
G1 X145.83797 Y159.54984 Z94.00000 E0.57790 F2400.00000
G1 X145.58024 Y161.05249 Z94.00000 E0.05031 F2400.00000
G1 X145.98801 Y160.92000 Z94.00000 E0.00707 F2400.00000
; Layers: 470
G0 X145.98801 Y160.92000 Z94.20000 F2400.00000
G1 X160.02800 Y174.60600 Z94.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z94.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z94.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z94.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z94.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z94.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z94.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z94.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z94.20000 E0.64704 F2400.00000
G1 X146.20599 Y159.65300 Z94.20000 E0.60458 F2400.00000
G1 X145.98801 Y160.92000 Z94.20000 E0.04243 F2400.00000
G1 X145.58015 Y161.05240 Z94.20000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z94.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z94.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z94.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z94.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z94.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z94.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z94.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z94.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z94.20000 E0.62825 F2400.00000
G1 X145.83197 Y159.58875 Z94.20000 E0.57920 F2400.00000
G1 X145.58015 Y161.05240 Z94.20000 E0.04901 F2400.00000
G1 X145.98801 Y160.92000 Z94.20000 E0.00708 F2400.00000
; Layers: 471
G0 X145.98801 Y160.92000 Z94.40000 F2400.00000
G1 X160.02800 Y174.60600 Z94.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z94.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z94.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z94.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z94.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z94.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z94.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z94.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z94.40000 E0.64704 F2400.00000
G1 X146.19901 Y159.69200 Z94.40000 E0.60589 F2400.00000
G1 X145.98801 Y160.92000 Z94.40000 E0.04112 F2400.00000
G1 X145.58019 Y161.05243 Z94.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z94.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z94.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z94.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z94.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z94.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z94.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z94.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z94.40000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z94.40000 E0.62825 F2400.00000
G1 X145.82498 Y159.62779 Z94.40000 E0.58051 F2400.00000
G1 X145.58019 Y161.05243 Z94.40000 E0.04770 F2400.00000
G1 X145.98801 Y160.92000 Z94.40000 E0.00707 F2400.00000
; Layers: 472
G0 X145.98801 Y160.92000 Z94.60000 F2400.00000
G1 X160.02800 Y174.60600 Z94.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z94.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z94.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z94.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z94.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z94.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z94.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z94.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z94.60000 E0.64704 F2400.00000
G1 X146.19200 Y159.73199 Z94.60000 E0.60723 F2400.00000
G1 X145.98801 Y160.92000 Z94.60000 E0.03978 F2400.00000
G1 X145.58021 Y161.05245 Z94.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z94.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z94.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z94.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z94.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z94.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z94.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z94.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z94.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z94.60000 E0.62825 F2400.00000
G1 X145.81797 Y159.66780 Z94.60000 E0.58185 F2400.00000
G1 X145.58021 Y161.05245 Z94.60000 E0.04636 F2400.00000
G1 X145.98801 Y160.92000 Z94.60000 E0.00707 F2400.00000
; Layers: 473
G0 X145.98801 Y160.92000 Z94.80000 F2400.00000
G1 X160.02800 Y174.60600 Z94.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z94.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z94.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z94.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z94.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z94.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z94.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z94.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z94.80000 E0.64704 F2400.00000
G1 X146.18500 Y159.77100 Z94.80000 E0.60854 F2400.00000
G1 X145.98801 Y160.92000 Z94.80000 E0.03847 F2400.00000
G1 X145.58025 Y161.05250 Z94.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z94.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z94.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z94.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z94.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z94.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z94.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z94.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z94.80000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z94.80000 E0.62825 F2400.00000
G1 X145.81096 Y159.70685 Z94.80000 E0.58316 F2400.00000
G1 X145.58025 Y161.05250 Z94.80000 E0.04505 F2400.00000
G1 X145.98801 Y160.92000 Z94.80000 E0.00707 F2400.00000
; Layers: 474
G0 X145.98801 Y160.92000 Z95.00000 F2400.00000
G1 X160.02800 Y174.60600 Z95.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z95.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z95.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z95.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z95.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z95.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z95.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z95.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z95.00000 E0.64704 F2400.00000
G1 X146.17900 Y159.81000 Z95.00000 E0.60984 F2400.00000
G1 X145.98801 Y160.92000 Z95.00000 E0.03717 F2400.00000
G1 X145.58015 Y161.05239 Z95.00000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z95.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z95.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z95.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z95.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z95.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z95.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z95.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z95.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z95.00000 E0.62825 F2400.00000
G1 X145.80498 Y159.74574 Z95.00000 E0.58446 F2400.00000
G1 X145.58015 Y161.05239 Z95.00000 E0.04375 F2400.00000
G1 X145.98801 Y160.92000 Z95.00000 E0.00708 F2400.00000
; Layers: 475
G0 X145.98801 Y160.92000 Z95.20000 F2400.00000
G1 X160.02800 Y174.60600 Z95.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z95.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z95.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z95.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z95.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z95.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z95.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z95.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z95.20000 E0.64704 F2400.00000
G1 X146.17200 Y159.84900 Z95.20000 E0.61115 F2400.00000
G1 X145.98801 Y160.92000 Z95.20000 E0.03586 F2400.00000
G1 X145.58019 Y161.05244 Z95.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z95.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z95.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z95.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z95.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z95.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z95.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z95.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z95.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z95.20000 E0.62825 F2400.00000
G1 X145.79797 Y159.78479 Z95.20000 E0.58577 F2400.00000
G1 X145.58019 Y161.05244 Z95.20000 E0.04245 F2400.00000
G1 X145.98801 Y160.92000 Z95.20000 E0.00707 F2400.00000
; Layers: 476
G0 X145.98801 Y160.92000 Z95.40000 F2400.00000
G1 X160.02800 Y174.60600 Z95.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z95.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z95.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z95.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z95.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z95.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z95.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z95.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z95.40000 E0.64704 F2400.00000
G1 X146.16499 Y159.88901 Z95.40000 E0.61249 F2400.00000
G1 X145.98801 Y160.92000 Z95.40000 E0.03452 F2400.00000
G1 X145.58022 Y161.05246 Z95.40000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z95.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z95.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z95.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z95.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z95.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z95.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z95.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z95.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z95.40000 E0.62825 F2400.00000
G1 X145.79096 Y159.82482 Z95.40000 E0.58711 F2400.00000
G1 X145.58022 Y161.05246 Z95.40000 E0.04110 F2400.00000
G1 X145.98801 Y160.92000 Z95.40000 E0.00707 F2400.00000
; Layers: 477
G0 X145.98801 Y160.92000 Z95.60000 F2400.00000
G1 X160.02800 Y174.60600 Z95.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z95.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z95.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z95.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z95.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z95.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z95.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z95.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z95.60000 E0.64704 F2400.00000
G1 X146.15800 Y159.92799 Z95.60000 E0.61379 F2400.00000
G1 X145.98801 Y160.92000 Z95.60000 E0.03321 F2400.00000
G1 X145.58027 Y161.05251 Z95.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z95.60000 E0.62823 F2400.00000
G1 X140.37298 Y177.07914 Z95.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z95.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z95.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z95.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z95.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z95.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z95.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z95.60000 E0.62825 F2400.00000
G1 X145.78396 Y159.86386 Z95.60000 E0.58842 F2400.00000
G1 X145.58027 Y161.05251 Z95.60000 E0.03980 F2400.00000
G1 X145.98801 Y160.92000 Z95.60000 E0.00707 F2400.00000
; Layers: 478
G0 X145.98801 Y160.92000 Z95.80000 F2400.00000
G1 X160.02800 Y174.60600 Z95.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z95.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z95.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z95.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z95.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z95.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z95.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z95.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z95.80000 E0.64704 F2400.00000
G1 X146.15199 Y159.96700 Z95.80000 E0.61510 F2400.00000
G1 X145.98801 Y160.92000 Z95.80000 E0.03191 F2400.00000
G1 X145.58015 Y161.05239 Z95.80000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z95.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z95.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z95.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z95.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z95.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z95.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z95.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z95.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z95.80000 E0.62825 F2400.00000
G1 X145.77797 Y159.90274 Z95.80000 E0.58972 F2400.00000
G1 X145.58015 Y161.05239 Z95.80000 E0.03850 F2400.00000
G1 X145.98801 Y160.92000 Z95.80000 E0.00708 F2400.00000
; Layers: 479
G0 X145.98801 Y160.92000 Z96.00000 F2400.00000
G1 X160.02800 Y174.60600 Z96.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z96.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z96.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z96.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z96.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z96.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z96.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z96.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z96.00000 E0.64704 F2400.00000
G1 X146.14500 Y160.00600 Z96.00000 E0.61640 F2400.00000
G1 X145.98801 Y160.92000 Z96.00000 E0.03060 F2400.00000
G1 X145.58020 Y161.05244 Z96.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z96.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z96.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z96.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z96.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z96.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z96.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z96.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z96.00000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z96.00000 E0.62825 F2400.00000
G1 X145.77097 Y159.94179 Z96.00000 E0.59103 F2400.00000
G1 X145.58020 Y161.05244 Z96.00000 E0.03719 F2400.00000
G1 X145.98801 Y160.92000 Z96.00000 E0.00707 F2400.00000
; Layers: 480
G0 X145.98801 Y160.92000 Z96.20000 F2400.00000
G1 X160.02800 Y174.60600 Z96.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z96.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z96.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z96.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z96.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z96.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z96.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z96.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z96.20000 E0.64704 F2400.00000
G1 X146.13800 Y160.04601 Z96.20000 E0.61774 F2400.00000
G1 X145.98801 Y160.92000 Z96.20000 E0.02926 F2400.00000
G1 X145.58022 Y161.05247 Z96.20000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z96.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z96.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z96.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z96.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z96.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z96.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z96.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z96.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z96.20000 E0.62825 F2400.00000
G1 X145.76397 Y159.98183 Z96.20000 E0.59237 F2400.00000
G1 X145.58022 Y161.05247 Z96.20000 E0.03585 F2400.00000
G1 X145.98801 Y160.92000 Z96.20000 E0.00707 F2400.00000
; Layers: 481
G0 X145.98801 Y160.92000 Z96.40000 F2400.00000
G1 X160.02800 Y174.60600 Z96.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z96.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z96.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z96.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z96.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z96.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z96.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z96.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z96.40000 E0.64704 F2400.00000
G1 X146.13200 Y160.08501 Z96.40000 E0.61905 F2400.00000
G1 X145.98801 Y160.92000 Z96.40000 E0.02796 F2400.00000
G1 X145.58008 Y161.05233 Z96.40000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z96.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z96.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z96.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z96.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z96.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z96.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z96.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z96.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z96.40000 E0.62825 F2400.00000
G1 X145.75799 Y160.02068 Z96.40000 E0.59367 F2400.00000
G1 X145.58008 Y161.05233 Z96.40000 E0.03455 F2400.00000
G1 X145.98801 Y160.92000 Z96.40000 E0.00708 F2400.00000
; Layers: 482
G0 X145.98801 Y160.92000 Z96.60000 F2400.00000
G1 X160.02800 Y174.60600 Z96.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z96.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z96.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z96.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z96.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z96.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z96.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z96.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z96.60000 E0.64704 F2400.00000
G1 X146.12500 Y160.12399 Z96.60000 E0.62035 F2400.00000
G1 X145.98801 Y160.92000 Z96.60000 E0.02665 F2400.00000
G1 X145.58014 Y161.05239 Z96.60000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z96.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z96.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z96.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z96.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z96.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z96.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z96.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z96.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z96.60000 E0.62825 F2400.00000
G1 X145.75098 Y160.05973 Z96.60000 E0.59497 F2400.00000
G1 X145.58014 Y161.05239 Z96.60000 E0.03324 F2400.00000
G1 X145.98801 Y160.92000 Z96.60000 E0.00708 F2400.00000
; Layers: 483
G0 X145.98801 Y160.92000 Z96.80000 F2400.00000
G1 X160.02800 Y174.60600 Z96.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z96.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z96.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z96.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z96.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z96.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z96.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z96.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z96.80000 E0.64704 F2400.00000
G1 X146.11800 Y160.16400 Z96.80000 E0.62169 F2400.00000
G1 X145.98801 Y160.92000 Z96.80000 E0.02531 F2400.00000
G1 X145.58017 Y161.05241 Z96.80000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z96.80000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z96.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z96.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z96.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z96.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z96.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z96.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z96.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z96.80000 E0.62825 F2400.00000
G1 X145.74397 Y160.09977 Z96.80000 E0.59631 F2400.00000
G1 X145.58017 Y161.05241 Z96.80000 E0.03190 F2400.00000
G1 X145.98801 Y160.92000 Z96.80000 E0.00708 F2400.00000
; Layers: 484
G0 X145.98801 Y160.92000 Z97.00000 F2400.00000
G1 X160.02800 Y174.60600 Z97.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z97.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z97.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z97.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z97.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z97.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z97.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z97.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z97.00000 E0.64704 F2400.00000
G1 X146.11099 Y160.20300 Z97.00000 E0.62300 F2400.00000
G1 X145.98801 Y160.92000 Z97.00000 E0.02401 F2400.00000
G1 X145.58024 Y161.05248 Z97.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z97.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z97.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z97.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z97.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z97.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z97.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z97.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z97.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z97.00000 E0.62825 F2400.00000
G1 X145.73696 Y160.13884 Z97.00000 E0.59762 F2400.00000
G1 X145.58024 Y161.05248 Z97.00000 E0.03059 F2400.00000
G1 X145.98801 Y160.92000 Z97.00000 E0.00707 F2400.00000
; Layers: 485
G0 X145.98801 Y160.92000 Z97.20000 F2400.00000
G1 X160.02800 Y174.60600 Z97.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z97.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z97.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z97.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z97.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z97.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z97.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z97.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z97.20000 E0.64704 F2400.00000
G1 X146.10500 Y160.24200 Z97.20000 E0.62430 F2400.00000
G1 X145.98801 Y160.92000 Z97.20000 E0.02270 F2400.00000
G1 X145.58007 Y161.05232 Z97.20000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z97.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z97.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z97.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z97.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z97.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z97.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z97.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z97.20000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z97.20000 E0.62825 F2400.00000
G1 X145.73099 Y160.17766 Z97.20000 E0.59892 F2400.00000
G1 X145.58007 Y161.05232 Z97.20000 E0.02929 F2400.00000
G1 X145.98801 Y160.92000 Z97.20000 E0.00708 F2400.00000
; Layers: 486
G0 X145.98801 Y160.92000 Z97.40000 F2400.00000
G1 X160.02800 Y174.60600 Z97.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z97.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z97.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z97.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z97.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z97.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z97.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z97.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z97.40000 E0.64704 F2400.00000
G1 X146.09801 Y160.28101 Z97.40000 E0.62561 F2400.00000
G1 X145.98801 Y160.92000 Z97.40000 E0.02140 F2400.00000
G1 X145.58014 Y161.05238 Z97.40000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z97.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z97.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z97.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z97.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z97.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z97.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z97.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z97.40000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z97.40000 E0.62825 F2400.00000
G1 X145.72399 Y160.21674 Z97.40000 E0.60023 F2400.00000
G1 X145.58014 Y161.05238 Z97.40000 E0.02798 F2400.00000
G1 X145.98801 Y160.92000 Z97.40000 E0.00708 F2400.00000
; Layers: 487
G0 X145.98801 Y160.92000 Z97.60000 F2400.00000
G1 X160.02800 Y174.60600 Z97.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z97.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z97.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z97.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z97.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z97.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z97.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z97.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z97.60000 E0.64704 F2400.00000
G1 X146.09100 Y160.32100 Z97.60000 E0.62695 F2400.00000
G1 X145.98801 Y160.92000 Z97.60000 E0.02006 F2400.00000
G1 X145.58017 Y161.05241 Z97.60000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z97.60000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z97.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z97.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z97.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z97.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z97.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z97.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z97.60000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z97.60000 E0.62825 F2400.00000
G1 X145.71698 Y160.25676 Z97.60000 E0.60157 F2400.00000
G1 X145.58017 Y161.05241 Z97.60000 E0.02664 F2400.00000
G1 X145.98801 Y160.92000 Z97.60000 E0.00708 F2400.00000
; Layers: 488
G0 X145.98801 Y160.92000 Z97.80000 F2400.00000
G1 X160.02800 Y174.60600 Z97.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z97.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z97.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z97.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z97.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z97.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z97.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z97.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z97.80000 E0.64704 F2400.00000
G1 X146.08400 Y160.36000 Z97.80000 E0.62826 F2400.00000
G1 X145.98801 Y160.92000 Z97.80000 E0.01875 F2400.00000
G1 X145.58026 Y161.05250 Z97.80000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z97.80000 E0.62823 F2400.00000
G1 X140.37298 Y177.07914 Z97.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z97.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z97.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z97.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z97.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z97.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z97.80000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z97.80000 E0.62825 F2400.00000
G1 X145.70996 Y160.29586 Z97.80000 E0.60288 F2400.00000
G1 X145.58026 Y161.05250 Z97.80000 E0.02533 F2400.00000
G1 X145.98801 Y160.92000 Z97.80000 E0.00707 F2400.00000
; Layers: 489
G0 X145.98801 Y160.92000 Z98.00000 F2400.00000
G1 X160.02800 Y174.60600 Z98.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z98.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z98.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z98.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z98.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z98.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z98.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z98.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z98.00000 E0.64704 F2400.00000
G1 X146.07800 Y160.39900 Z98.00000 E0.62956 F2400.00000
G1 X145.98801 Y160.92000 Z98.00000 E0.01745 F2400.00000
G1 X145.58004 Y161.05228 Z98.00000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z98.00000 E0.62825 F2400.00000
G1 X140.37298 Y177.07914 Z98.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z98.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z98.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z98.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z98.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z98.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z98.00000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z98.00000 E0.62825 F2400.00000
G1 X145.70400 Y160.33463 Z98.00000 E0.60418 F2400.00000
G1 X145.58004 Y161.05228 Z98.00000 E0.02403 F2400.00000
G1 X145.98801 Y160.92000 Z98.00000 E0.00708 F2400.00000
; Layers: 490
G0 X145.98801 Y160.92000 Z98.20000 F2400.00000
G1 X160.02800 Y174.60600 Z98.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z98.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z98.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z98.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z98.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z98.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z98.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z98.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z98.20000 E0.64704 F2400.00000
G1 X146.07100 Y160.43800 Z98.20000 E0.63087 F2400.00000
G1 X145.98801 Y160.92000 Z98.20000 E0.01614 F2400.00000
G1 X145.58013 Y161.05238 Z98.20000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z98.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z98.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z98.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z98.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z98.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z98.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z98.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z98.20000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z98.20000 E0.62825 F2400.00000
G1 X145.69698 Y160.37373 Z98.20000 E0.60549 F2400.00000
G1 X145.58013 Y161.05238 Z98.20000 E0.02273 F2400.00000
G1 X145.98801 Y160.92000 Z98.20000 E0.00708 F2400.00000
; Layers: 491
G0 X145.98801 Y160.92000 Z98.40000 F2400.00000
G1 X160.02800 Y174.60600 Z98.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z98.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z98.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z98.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z98.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z98.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z98.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z98.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z98.40000 E0.64704 F2400.00000
G1 X146.06400 Y160.47800 Z98.40000 E0.63221 F2400.00000
G1 X145.98801 Y160.92000 Z98.40000 E0.01480 F2400.00000
G1 X145.58017 Y161.05242 Z98.40000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z98.40000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z98.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z98.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z98.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z98.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z98.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z98.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z98.40000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z98.40000 E0.62825 F2400.00000
G1 X145.68997 Y160.41377 Z98.40000 E0.60683 F2400.00000
G1 X145.58017 Y161.05242 Z98.40000 E0.02138 F2400.00000
G1 X145.98801 Y160.92000 Z98.40000 E0.00708 F2400.00000
; Layers: 492
G0 X145.98801 Y160.92000 Z98.60000 F2400.00000
G1 X160.02800 Y174.60600 Z98.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z98.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z98.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z98.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z98.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z98.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z98.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z98.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z98.60000 E0.64704 F2400.00000
G1 X146.05701 Y160.51700 Z98.60000 E0.63351 F2400.00000
G1 X145.98801 Y160.92000 Z98.60000 E0.01349 F2400.00000
G1 X145.58029 Y161.05253 Z98.60000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z98.60000 E0.62823 F2400.00000
G1 X140.37298 Y177.07914 Z98.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z98.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z98.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z98.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z98.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z98.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z98.60000 E0.62825 F2400.00000
G1 X148.79893 Y142.28974 Z98.60000 E0.62825 F2400.00000
G1 X145.68296 Y160.45289 Z98.60000 E0.60814 F2400.00000
G1 X145.58029 Y161.05253 Z98.60000 E0.02008 F2400.00000
G1 X145.98801 Y160.92000 Z98.60000 E0.00707 F2400.00000
; Layers: 493
G0 X145.98801 Y160.92000 Z98.80000 F2400.00000
G1 X160.02800 Y174.60600 Z98.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z98.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z98.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z98.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z98.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z98.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z98.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z98.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z98.80000 E0.64704 F2400.00000
G1 X146.05099 Y160.55600 Z98.80000 E0.63482 F2400.00000
G1 X145.98801 Y160.92000 Z98.80000 E0.01219 F2400.00000
G1 X145.57998 Y161.05223 Z98.80000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z98.80000 E0.62825 F2400.00000
G1 X140.37298 Y177.07914 Z98.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z98.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z98.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z98.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z98.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z98.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z98.80000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z98.80000 E0.62825 F2400.00000
G1 X145.67700 Y160.49157 Z98.80000 E0.60943 F2400.00000
G1 X145.57998 Y161.05223 Z98.80000 E0.01878 F2400.00000
G1 X145.98801 Y160.92000 Z98.80000 E0.00708 F2400.00000
; Layers: 494
G0 X145.98801 Y160.92000 Z99.00000 F2400.00000
G1 X160.02800 Y174.60600 Z99.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z99.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z99.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z99.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z99.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z99.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z99.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z99.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z99.00000 E0.64704 F2400.00000
G1 X146.04401 Y160.59599 Z99.00000 E0.63616 F2400.00000
G1 X145.98801 Y160.92000 Z99.00000 E0.01085 F2400.00000
G1 X145.58002 Y161.05227 Z99.00000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z99.00000 E0.62825 F2400.00000
G1 X140.37298 Y177.07914 Z99.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z99.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z99.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z99.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z99.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z99.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z99.00000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z99.00000 E0.62825 F2400.00000
G1 X145.67001 Y160.53160 Z99.00000 E0.61077 F2400.00000
G1 X145.58002 Y161.05227 Z99.00000 E0.01744 F2400.00000
G1 X145.98801 Y160.92000 Z99.00000 E0.00708 F2400.00000
; Layers: 495
G0 X145.98801 Y160.92000 Z99.20000 F2400.00000
G1 X160.02800 Y174.60600 Z99.20000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z99.20000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z99.20000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z99.20000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z99.20000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z99.20000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z99.20000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z99.20000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z99.20000 E0.64704 F2400.00000
G1 X146.03700 Y160.63499 Z99.20000 E0.63746 F2400.00000
G1 X145.98801 Y160.92000 Z99.20000 E0.00954 F2400.00000
G1 X145.58017 Y161.05242 Z99.20000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z99.20000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z99.20000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z99.20000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z99.20000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z99.20000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z99.20000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z99.20000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z99.20000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z99.20000 E0.62825 F2400.00000
G1 X145.66298 Y160.57076 Z99.20000 E0.61209 F2400.00000
G1 X145.58017 Y161.05242 Z99.20000 E0.01613 F2400.00000
G1 X145.98801 Y160.92000 Z99.20000 E0.00708 F2400.00000
; Layers: 496
G0 X145.98801 Y160.92000 Z99.40000 F2400.00000
G1 X160.02800 Y174.60600 Z99.40000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z99.40000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z99.40000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z99.40000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z99.40000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z99.40000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z99.40000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z99.40000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z99.40000 E0.64704 F2400.00000
G1 X146.03101 Y160.67400 Z99.40000 E0.63877 F2400.00000
G1 X145.98801 Y160.92000 Z99.40000 E0.00824 F2400.00000
G1 X145.57969 Y161.05195 Z99.40000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z99.40000 E0.62826 F2400.00000
G1 X140.37298 Y177.07914 Z99.40000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z99.40000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z99.40000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z99.40000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z99.40000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z99.40000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z99.40000 E0.62825 F2400.00000
G1 X148.79897 Y142.28972 Z99.40000 E0.62825 F2400.00000
G1 X145.65707 Y160.60925 Z99.40000 E0.61337 F2400.00000
G1 X145.57969 Y161.05195 Z99.40000 E0.01483 F2400.00000
G1 X145.98801 Y160.92000 Z99.40000 E0.00708 F2400.00000
; Layers: 497
G0 X145.98801 Y160.92000 Z99.60000 F2400.00000
G1 X160.02800 Y174.60600 Z99.60000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z99.60000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z99.60000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z99.60000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z99.60000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z99.60000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z99.60000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z99.60000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z99.60000 E0.64704 F2400.00000
G1 X146.02400 Y160.71300 Z99.60000 E0.64007 F2400.00000
G1 X145.98801 Y160.92000 Z99.60000 E0.00693 F2400.00000
G1 X145.57984 Y161.05210 Z99.60000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z99.60000 E0.62825 F2400.00000
G1 X140.37298 Y177.07914 Z99.60000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z99.60000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z99.60000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z99.60000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z99.60000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z99.60000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z99.60000 E0.62825 F2400.00000
G1 X148.79896 Y142.28973 Z99.60000 E0.62825 F2400.00000
G1 X145.65004 Y160.64841 Z99.60000 E0.61468 F2400.00000
G1 X145.57984 Y161.05210 Z99.60000 E0.01352 F2400.00000
G1 X145.98801 Y160.92000 Z99.60000 E0.00708 F2400.00000
; Layers: 498
G0 X145.98801 Y160.92000 Z99.80000 F2400.00000
G1 X160.02800 Y174.60600 Z99.80000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z99.80000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z99.80000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z99.80000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z99.80000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z99.80000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z99.80000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z99.80000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z99.80000 E0.64704 F2400.00000
G1 X146.01700 Y160.75301 Z99.80000 E0.64141 F2400.00000
G1 X145.98801 Y160.92000 Z99.80000 E0.00559 F2400.00000
G1 X145.57989 Y161.05214 Z99.80000 E0.00708 F2400.00000
G1 X159.21250 Y174.34104 Z99.80000 E0.62825 F2400.00000
G1 X140.37298 Y177.07914 Z99.80000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z99.80000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z99.80000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z99.80000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z99.80000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z99.80000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z99.80000 E0.62825 F2400.00000
G1 X148.79895 Y142.28973 Z99.80000 E0.62825 F2400.00000
G1 X145.64303 Y160.68847 Z99.80000 E0.61603 F2400.00000
G1 X145.57989 Y161.05214 Z99.80000 E0.01218 F2400.00000
G1 X145.98801 Y160.92000 Z99.80000 E0.00708 F2400.00000
; Layers: 499
G0 X145.98801 Y160.92000 Z100.00000 F2400.00000
G1 X160.02800 Y174.60600 Z100.00000 E0.64703 F2400.00000
G1 X140.62500 Y177.42599 Z100.00000 E0.64703 F2400.00000
G1 X131.94800 Y195.00800 Z100.00000 E0.64702 F2400.00000
G1 X123.27100 Y177.42599 Z100.00000 E0.64702 F2400.00000
G1 X103.86800 Y174.60600 Z100.00000 E0.64703 F2400.00000
G1 X117.90800 Y160.92000 Z100.00000 E0.64703 F2400.00000
G1 X114.59300 Y141.59599 Z100.00000 E0.64701 F2400.00000
G1 X131.94800 Y150.72000 Z100.00000 E0.64704 F2400.00000
G1 X149.30299 Y141.59599 Z100.00000 E0.64704 F2400.00000
G1 X145.98801 Y160.92000 Z100.00000 E0.64701 F2400.00000
G1 X145.58024 Y161.05248 Z100.00000 E0.00707 F2400.00000
G1 X159.21250 Y174.34104 Z100.00000 E0.62824 F2400.00000
G1 X140.37298 Y177.07914 Z100.00000 E0.62824 F2400.00000
G1 X131.94800 Y194.15048 Z100.00000 E0.62822 F2400.00000
G1 X123.52302 Y177.07914 Z100.00000 E0.62822 F2400.00000
G1 X104.68349 Y174.34104 Z100.00000 E0.62824 F2400.00000
G1 X118.31577 Y161.05248 Z100.00000 E0.62824 F2400.00000
G1 X115.09706 Y142.28974 Z100.00000 E0.62822 F2400.00000
G1 X131.94800 Y151.14875 Z100.00000 E0.62825 F2400.00000
G1 X148.79894 Y142.28974 Z100.00000 E0.62825 F2400.00000
G1 X145.58024 Y161.05248 Z100.00000 E0.62822 F2400.00000
G1 X145.98801 Y160.92000 Z100.00000 E0.00707 F2400.00000
G1 X147.92818 Y162.81125 Z100.00000 E-0.76000 F2400.00000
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
