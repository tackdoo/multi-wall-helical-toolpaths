; Pipeline: multi-wall with local infill, no helical, no reordering
; Source input: SquareLattice(GenBambu).gcode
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

M73 P0 R133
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
M73 P0 R132
G1 E50 F2400
M400
M104 S220
G92 E0
M73 P3 R128
G1 E50 F2400
M400
M106 P1 S255
G92 E0
G1 E5 F2400
M109 S200 
G92 E0
M73 P3 R127
G1 E-0.5 F2400

M73 P4 R127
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
    G29 A X80.8293 Y80.8293 I94.3414 J94.3414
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
G1 X82.426 Y80.297
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X82.919 Y79.886 E.0239
G1 X83.464 Y79.553 E.0238
G1 X84.25 Y79.242 E.03148
G1 X84.93 Y79.096 E.02589
G1 X85.508 Y79.058 E.02157
G1 X98.236 Y79.058 E.47408
G1 X98.884 Y79.106 E.02422
G1 X99.507 Y79.246 E.02377
G1 X100.35 Y79.603 E.0341
G1 X100.969 Y80 E.02737
G1 X101.447 Y80.426 E.02386
G1 X101.858 Y80.919 E.0239
G1 X102.191 Y81.464 E.0238
G1 X102.502 Y82.25 E.03148
G1 X102.648 Y82.93 E.02589
G1 X102.686 Y83.508 E.02157
G1 X102.686 Y96.236 E.47407
G1 X102.638 Y96.884 E.02422
G1 X102.498 Y97.507 E.02377
G1 X102.141 Y98.35 E.03412
G1 X101.744 Y98.969 E.02737
G1 X101.318 Y99.447 E.02386
G1 X100.825 Y99.859 E.0239
G1 X100.28 Y100.191 E.02378
G1 X99.443 Y100.517 E.03348
G1 X98.815 Y100.648 E.02386
G1 X98.237 Y100.686 E.02161
G1 X85.509 Y100.686 E.47407
G1 X84.86 Y100.638 E.02422
G1 X84.237 Y100.498 E.02377
G1 X83.394 Y100.141 E.03412
G1 X82.775 Y99.744 E.02737
G1 X82.297 Y99.318 E.02386
G1 X81.886 Y98.825 E.0239
G1 X81.553 Y98.28 E.02378
G1 X81.227 Y97.443 E.03348
G1 X81.096 Y96.815 E.02386
G1 X81.058 Y96.237 E.0216
G1 X81.058 Y83.508 E.47408
M73 P4 R126
G1 X81.106 Y82.86 E.02422
G1 X81.246 Y82.237 E.02377
G1 X81.603 Y81.394 E.0341
G1 X82 Y80.776 E.02737
G1 X82.386 Y80.342 E.02163
G1 X82.728 Y80.648 F20000
G1 F2400
G1 X82.753 Y80.62 E.00139
G1 X83.178 Y80.265 E.02062
G1 X83.659 Y79.97 E.02102
G1 X84.372 Y79.685 E.02862
G1 X85.003 Y79.549 E.02403
G1 X85.527 Y79.515 E.01956
G1 X98.224 Y79.515 E.47291
G1 X98.827 Y79.561 E.02251
G1 X99.378 Y79.688 E.02105
G1 X100.125 Y80.005 E.03024
G1 X100.7 Y80.373 E.02541
G1 X101.124 Y80.753 E.02123
G1 X101.479 Y81.178 E.02062
G1 X101.774 Y81.659 E.02102
G1 X102.059 Y82.372 E.02862
G1 X102.192 Y82.983 E.02329
G1 X102.229 Y83.527 E.02031
G1 X102.229 Y96.224 E.4729
G1 X102.183 Y96.827 E.02252
G1 X102.056 Y97.378 E.02105
G1 X101.739 Y98.126 E.03026
G1 X101.372 Y98.7 E.02541
G1 X100.991 Y99.125 E.02123
G1 X100.566 Y99.479 E.02062
G1 X100.066 Y99.784 E.02184
G1 X99.301 Y100.08 E.03053
G1 X98.763 Y100.192 E.02048
G1 X98.226 Y100.229 E.02003
G1 X85.52 Y100.229 E.47324
G1 X84.918 Y100.183 E.02252
G1 X84.367 Y100.056 E.02105
G1 X83.619 Y99.739 E.03026
G1 X83.044 Y99.372 E.02541
G1 X82.62 Y98.991 E.02123
G1 X82.265 Y98.566 E.02062
G1 X81.96 Y98.066 E.02184
G1 X81.665 Y97.301 E.03053
G1 X81.552 Y96.763 E.02048
G1 X81.515 Y96.226 E.02003
G1 X81.515 Y83.52 E.47325
G1 X81.561 Y82.918 E.02251
G1 X81.688 Y82.367 E.02105
G1 X82.005 Y81.619 E.03024
G1 X82.373 Y81.045 E.02541
G1 X82.688 Y80.692 E.0176
G1 X83.028 Y80.999 F20000
G1 F2400
G1 X83.079 Y80.943 E.00281
G1 X83.453 Y80.632 E.01814
G1 X83.854 Y80.386 E.01752
G1 X84.496 Y80.128 E.02574
G1 X85.077 Y80.003 E.02214
G1 X85.547 Y79.972 E.01755
G1 X98.201 Y79.972 E.47133
G1 X98.747 Y80.014 E.0204
G1 X99.247 Y80.129 E.01911
G1 X99.901 Y80.406 E.02643
G1 X100.43 Y80.745 E.02343
G1 X100.801 Y81.079 E.01859
G1 X101.112 Y81.453 E.01814
G1 X101.358 Y81.854 E.01752
G1 X101.616 Y82.496 E.02577
G1 X101.736 Y83.038 E.02067
G1 X101.772 Y83.548 E.01902
G1 X101.772 Y96.212 E.47169
G1 X101.731 Y96.747 E.02001
G1 X101.615 Y97.247 E.01911
G1 X101.338 Y97.901 E.02644
G1 X100.999 Y98.431 E.02343
G1 X100.68 Y98.788 E.01784
G1 X100.308 Y99.1 E.0181
G1 X99.851 Y99.377 E.01987
G1 X99.16 Y99.642 E.02758
G1 X98.691 Y99.739 E.01785
G1 X98.206 Y99.772 E.0181
G1 X85.533 Y99.772 E.47203
G1 X84.997 Y99.731 E.02001
G1 X84.497 Y99.615 E.01911
G1 X83.843 Y99.338 E.02644
G1 X83.314 Y98.999 E.02343
G1 X82.957 Y98.68 E.01784
G1 X82.644 Y98.308 E.0181
G1 X82.367 Y97.851 E.01987
G1 X82.102 Y97.16 E.02758
G1 X82.005 Y96.691 E.01785
G1 X81.972 Y96.206 E.01809
G1 X81.973 Y83.533 E.47204
G1 X82.014 Y82.997 E.02001
G1 X82.129 Y82.497 E.01911
G1 X82.406 Y81.844 E.02643
G1 X82.745 Y81.314 E.02343
G1 X82.988 Y81.044 E.01354
G1 X83.328 Y81.351 F20000
G1 F2400
G1 X83.404 Y81.267 E.00423
G1 X83.713 Y81.011 E.01495
G1 X84.051 Y80.802 E.0148
G1 X84.619 Y80.571 E.02285
G1 X85.15 Y80.456 E.02024
G1 X85.566 Y80.429 E.01552
G1 X98.179 Y80.429 E.46978
G1 X98.668 Y80.466 E.01827
M73 P5 R126
G1 X99.117 Y80.57 E.01716
G1 X99.676 Y80.807 E.02263
G1 X100.161 Y81.117 E.02143
G1 X100.477 Y81.404 E.0159
G1 X100.734 Y81.713 E.01495
G1 X100.943 Y82.051 E.0148
G1 X101.174 Y82.621 E.02294
G1 X101.284 Y83.114 E.0188
G1 X101.315 Y83.569 E.01697
G1 X101.314 Y96.199 E.47045
G1 X101.275 Y96.688 E.01827
G1 X101.174 Y97.117 E.01639
G1 X100.937 Y97.676 E.02264
G1 X100.627 Y98.162 E.02145
G1 X100.353 Y98.465 E.0152
G1 X100.049 Y98.721 E.01483
G1 X99.638 Y98.969 E.01788
G1 X99.02 Y99.204 E.02462
G1 X98.619 Y99.286 E.01523
G1 X98.186 Y99.315 E.01619
G1 X85.545 Y99.314 E.47082
G1 X85.056 Y99.275 E.01826
G1 X84.628 Y99.174 E.0164
G1 X84.068 Y98.937 E.02264
G1 X83.583 Y98.627 E.02145
G1 X83.279 Y98.353 E.0152
G1 X83.023 Y98.049 E.01483
G1 X82.775 Y97.638 E.01788
G1 X82.54 Y97.02 E.02462
G1 X82.458 Y96.619 E.01524
G1 X82.429 Y96.186 E.01618
G1 X82.43 Y83.545 E.47083
G1 X82.469 Y83.056 E.01826
G1 X82.57 Y82.628 E.01639
G1 X82.807 Y82.068 E.02263
G1 X83.117 Y81.583 E.02143
G1 X83.287 Y81.396 E.00944
G1 X83.625 Y81.704 F20000
G1 F2400
G1 X83.728 Y81.592 E.00568
G1 X83.973 Y81.389 E.01184
G1 X84.248 Y81.217 E.0121
G1 X84.744 Y81.014 E.01994
G1 X85.224 Y80.909 E.0183
G1 X85.585 Y80.886 E.01348
G1 X98.157 Y80.886 E.46824
G1 X98.588 Y80.919 E.01613
G1 X98.986 Y81.011 E.0152
G1 X99.472 Y81.219 E.01971
G1 X99.891 Y81.489 E.01856
G1 X100.152 Y81.728 E.0132
G1 X100.355 Y81.973 E.01184
G1 X100.527 Y82.248 E.0121
G1 X100.732 Y82.747 E.02008
G1 X100.831 Y83.19 E.0169
G1 X100.858 Y83.589 E.0149
G1 X100.857 Y96.176 E.46879
G1 X100.823 Y96.607 E.01611
G1 X100.734 Y96.985 E.01446
G1 X100.525 Y97.472 E.01976
G1 X100.254 Y97.892 E.0186
G1 X100.041 Y98.128 E.01184
G1 X99.79 Y98.341 E.01228
G1 X99.425 Y98.561 E.01586
G1 X98.881 Y98.766 E.02164
G1 X98.549 Y98.832 E.01262
G1 X98.166 Y98.858 E.01431
G1 X85.558 Y98.857 E.4696
G1 X85.138 Y98.823 E.01569
G1 X84.76 Y98.734 E.01447
G1 X84.272 Y98.525 E.01976
G1 X83.852 Y98.254 E.0186
G1 X83.616 Y98.041 E.01184
G1 X83.403 Y97.79 E.01228
G1 X83.183 Y97.425 E.01586
G1 X82.978 Y96.881 E.02164
G1 X82.912 Y96.549 E.01263
G1 X82.886 Y96.166 E.0143
G1 X82.888 Y83.558 E.46961
G1 X82.921 Y83.137 E.0157
G1 X83.011 Y82.76 E.01446
G1 X83.219 Y82.272 E.01975
G1 X83.489 Y81.853 E.01856
G1 X83.585 Y81.749 E.00528
G1 X83.944 Y82.063 F20000
G1 F2400
G1 X84.066 Y81.924 E.00689
G1 X84.434 Y81.65 E.0171
G1 X84.777 Y81.486 E.01413
G1 X85.149 Y81.384 E.01439
G1 X85.535 Y81.343 E.01444
G1 X98.204 Y81.343 E.47187
G1 X98.649 Y81.399 E.01671
G1 X99.118 Y81.549 E.01835
G1 X99.464 Y81.754 E.01499
G1 X99.74 Y81.982 E.01333
G1 X99.876 Y82.122 E.00727
G1 X100.107 Y82.455 E.01511
G1 X100.26 Y82.779 E.01332
G1 X100.36 Y83.147 E.01422
G1 X100.401 Y83.535 E.01453
G1 X100.401 Y96.211 E.47213
G1 X100.334 Y96.703 E.01852
G1 X100.161 Y97.188 E.01914
G1 X99.985 Y97.472 E.01244
G1 X99.761 Y97.741 E.01306
G1 X99.622 Y97.876 E.00722
G1 X99.289 Y98.107 E.0151
G1 X98.966 Y98.26 E.01332
G1 X98.597 Y98.36 E.01421
G1 X98.21 Y98.401 E.01453
G1 X85.534 Y98.401 E.47213
G1 X85.041 Y98.334 E.01852
G1 X84.557 Y98.161 E.01914
G1 X84.273 Y97.985 E.01244
G1 X84.003 Y97.761 E.01306
G1 X83.868 Y97.622 E.00722
G1 X83.637 Y97.289 E.01511
G1 X83.484 Y96.966 E.01331
G1 X83.384 Y96.597 E.01422
G1 X83.343 Y96.209 E.01452
G1 X83.359 Y83.355 E.47879
G1 X83.453 Y82.878 E.01811
G1 X83.601 Y82.517 E.0145
G1 X83.751 Y82.284 E.01035
G1 X83.905 Y82.108 E.00868
G1 X84.251 Y82.396 F20000
G1 F2400
G1 X84.339 Y82.291 E.0051
G1 X84.631 Y82.062 E.01382
G1 X84.898 Y81.927 E.01116
G1 X85.192 Y81.839 E.01143
G1 X85.527 Y81.8 E.01256
G1 X98.212 Y81.8 E.47246
G1 X98.598 Y81.853 E.0145
G1 X98.98 Y81.985 E.01507
G1 X99.164 Y82.099 E.00805
G1 X99.454 Y82.339 E.01401
G1 X99.546 Y82.438 E.00506
G1 X99.732 Y82.717 E.01248
G1 X99.846 Y82.973 E.01042
G1 X99.905 Y83.19 E.0084
G1 X99.944 Y83.527 E.01264
G1 X99.944 Y96.22 E.47275
G1 X99.903 Y96.551 E.01241
G1 X99.773 Y96.946 E.0155
G1 X99.64 Y97.172 E.00975
G1 X99.405 Y97.454 E.0137
G1 X99.306 Y97.546 E.00502
G1 X99.027 Y97.732 E.0125
G1 X98.772 Y97.846 E.01042
G1 X98.554 Y97.905 E.0084
G1 X98.217 Y97.944 E.01264
G1 X85.524 Y97.944 E.47275
G1 X85.194 Y97.903 E.01241
G1 X84.798 Y97.773 E.0155
G1 X84.573 Y97.64 E.00975
G1 X84.29 Y97.405 E.01369
G1 X84.198 Y97.306 E.00502
G1 X84.012 Y97.027 E.0125
G1 X83.898 Y96.772 E.01042
G1 X83.839 Y96.554 E.0084
G1 X83.8 Y96.217 E.01263
G1 X83.807 Y83.445 E.47572
G1 X83.877 Y83.048 E.01499
G1 X83.984 Y82.766 E.01124
G1 X84.099 Y82.58 E.00812
G1 X84.213 Y82.442 E.00668
G1 X84.565 Y82.734 F20000
G1 F2400
G1 X84.696 Y82.576 E.00767
G1 X84.903 Y82.429 E.00943
G1 X85.1 Y82.337 E.0081
G1 X85.242 Y82.294 E.00552
G1 X85.519 Y82.257 E.01043
G1 X98.221 Y82.257 E.4731
G1 X98.539 Y82.306 E.01198
G1 X98.747 Y82.378 E.00819
G1 X98.865 Y82.444 E.00504
G1 X99.169 Y82.696 E.0147
G1 X99.315 Y82.903 E.00943
G1 X99.407 Y83.1 E.0081
G1 X99.451 Y83.242 E.00552
G1 X99.487 Y83.519 E.01044
G1 X99.487 Y96.229 E.47337
G1 X99.468 Y96.41 E.00679
G1 X99.374 Y96.724 E.01222
G1 X99.296 Y96.871 E.00617
G1 X99.048 Y97.169 E.01445
G1 X98.841 Y97.315 E.00944
G1 X98.644 Y97.407 E.0081
G1 X98.503 Y97.451 E.00551
G1 X98.225 Y97.487 E.01044
G1 X85.516 Y97.487 E.47337
G1 X85.334 Y97.468 E.00679
G1 X85.02 Y97.374 E.01222
G1 X84.874 Y97.296 E.00617
G1 X84.576 Y97.048 E.01445
G1 X84.429 Y96.841 E.00944
G1 X84.337 Y96.644 E.0081
G1 X84.294 Y96.503 E.00551
G1 X84.257 Y96.225 E.01044
G1 X84.257 Y83.523 E.4731
G1 X84.306 Y83.205 E.01198
G1 X84.378 Y82.997 E.00819
G1 X84.444 Y82.879 E.00504
G1 X84.527 Y82.78 E.0048
G1 X84.886 Y83.053 F20000
G1 F2400
G1 X84.973 Y82.939 E.00534
G1 X85.086 Y82.848 E.00541
G1 X85.303 Y82.746 E.00893
G1 X85.511 Y82.714 E.00782
G1 X98.232 Y82.714 E.47382
G1 X98.465 Y82.757 E.00884
G1 X98.584 Y82.804 E.00475
G1 X98.806 Y82.973 E.01037
G1 X98.896 Y83.086 E.00541
G1 X98.998 Y83.303 E.00892
G1 X99.03 Y83.511 E.00782
G1 X99.03 Y96.236 E.47396
G1 X99.014 Y96.362 E.00475
G1 X98.938 Y96.587 E.00885
G1 X98.772 Y96.806 E.01023
G1 X98.658 Y96.896 E.00541
G1 X98.441 Y96.998 E.00892
G1 X98.234 Y97.03 E.00782
G1 X85.509 Y97.03 E.47396
G1 X85.382 Y97.014 E.00475
G1 X85.157 Y96.938 E.00885
G1 X84.939 Y96.772 E.01023
G1 X84.848 Y96.658 E.00541
G1 X84.746 Y96.441 E.00892
G1 X84.714 Y96.234 E.00782
G1 X84.714 Y83.512 E.47382
G1 X84.757 Y83.279 E.00884
G1 X84.804 Y83.161 E.00475
G1 X84.85 Y83.101 E.00279
G1 X85.24 Y83.317 F20000
G1 F2400
G1 X85.247 Y83.305 E.00052
G1 X85.384 Y83.196 E.00651
G1 X85.5 Y83.171 E.00442
G1 X98.244 Y83.171 E.47468
G1 X98.355 Y83.2 E.00426
G1 X98.44 Y83.247 E.00361
G1 X98.549 Y83.384 E.00651
G1 X98.573 Y83.5 E.00442
G1 X98.573 Y96.244 E.47468
G1 X98.544 Y96.355 E.00426
G1 X98.497 Y96.44 E.00361
G1 X98.361 Y96.549 E.00651
G1 X98.244 Y96.573 E.00442
G1 X85.5 Y96.573 E.47468
G1 X85.389 Y96.544 E.00426
G1 X85.305 Y96.497 E.00361
G1 X85.196 Y96.361 E.00651
G1 X85.171 Y96.244 E.00442
G1 X85.171 Y83.5 E.47468
G1 X85.2 Y83.389 E.00426
G1 X85.211 Y83.369 E.00085
G1 X85.247 Y83.305 E-.02808
G1 X85.384 Y83.196 E-.06647
G1 X85.5 Y83.171 E-.04514
G1 X87.132 Y83.171 E-.62031
G1 E-.04 F2400
G1 X94.765 Y83.21 Z.6 F20000
G1 X153.314 Y83.508 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X153.362 Y82.86 E.02422
G1 X153.502 Y82.237 E.02377
G1 X153.859 Y81.394 E.03412
G1 X154.256 Y80.775 E.02737
G1 X154.682 Y80.297 E.02386
G1 X155.175 Y79.886 E.0239
G1 X155.72 Y79.553 E.0238
G1 X156.506 Y79.242 E.03146
G1 X157.185 Y79.096 E.02589
G1 X157.763 Y79.058 E.02158
G1 X170.492 Y79.058 E.47408
G1 X171.14 Y79.106 E.02422
G1 X171.763 Y79.246 E.02377
G1 X172.606 Y79.603 E.0341
G1 X173.224 Y80 E.02737
G1 X173.703 Y80.426 E.02386
G1 X174.114 Y80.919 E.0239
G1 X174.447 Y81.464 E.0238
G1 X174.758 Y82.25 E.03148
G1 X174.904 Y82.93 E.02589
G1 X174.942 Y83.508 E.02157
G1 X174.942 Y96.236 E.47407
G1 X174.894 Y96.884 E.02422
G1 X174.754 Y97.507 E.02377
G1 X174.397 Y98.35 E.0341
G1 X174 Y98.969 E.02737
G1 X173.574 Y99.447 E.02386
G1 X173.081 Y99.858 E.0239
G1 X172.536 Y100.191 E.02378
G1 X171.698 Y100.517 E.03351
G1 X171.071 Y100.648 E.02386
G1 X170.492 Y100.686 E.0216
G1 X157.764 Y100.686 E.47407
G1 X157.116 Y100.638 E.02422
G1 X156.493 Y100.498 E.02377
G1 X155.65 Y100.141 E.03412
G1 X155.031 Y99.744 E.02737
G1 X154.553 Y99.318 E.02386
G1 X154.141 Y98.825 E.0239
G1 X153.809 Y98.28 E.02378
G1 X153.483 Y97.443 E.03348
G1 X153.352 Y96.815 E.02386
G1 X153.314 Y96.237 E.0216
G1 X153.314 Y83.568 E.47185
G1 X153.771 Y83.568 F20000
G1 F2400
G1 X153.771 Y83.52 E.00179
G1 X153.817 Y82.918 E.02251
G1 X153.944 Y82.367 E.02105
G1 X154.26 Y81.619 E.03026
G1 X154.628 Y81.044 E.02541
G1 X155.009 Y80.62 E.02123
G1 X155.434 Y80.265 E.02062
G1 X155.915 Y79.97 E.02102
G1 X156.628 Y79.685 E.0286
G1 X157.259 Y79.549 E.02402
G1 X157.783 Y79.515 E.01957
G1 X170.48 Y79.515 E.47291
G1 X171.082 Y79.561 E.02251
G1 X171.633 Y79.688 E.02105
G1 X172.381 Y80.005 E.03024
G1 X172.955 Y80.373 E.02541
G1 X173.38 Y80.753 E.02123
G1 X173.735 Y81.178 E.02062
G1 X174.03 Y81.659 E.02102
G1 X174.315 Y82.372 E.02862
G1 X174.448 Y82.983 E.02329
G1 X174.485 Y83.527 E.02031
G1 X174.485 Y96.224 E.4729
G1 X174.439 Y96.827 E.02252
G1 X174.312 Y97.378 E.02105
G1 X173.995 Y98.125 E.03024
G1 X173.627 Y98.7 E.02541
G1 X173.247 Y99.124 E.02123
G1 X172.822 Y99.479 E.02062
G1 X172.322 Y99.784 E.02183
G1 X171.556 Y100.08 E.03056
G1 X171.018 Y100.192 E.02048
G1 X170.482 Y100.229 E.02003
G1 X157.776 Y100.229 E.47323
G1 X157.173 Y100.183 E.02252
G1 X156.622 Y100.056 E.02105
G1 X155.874 Y99.739 E.03026
G1 X155.3 Y99.372 E.02541
G1 X154.875 Y98.991 E.02123
G1 X154.521 Y98.566 E.02062
G1 X154.216 Y98.066 E.02184
G1 X153.92 Y97.301 E.03053
G1 X153.808 Y96.763 E.02048
G1 X153.771 Y96.226 E.02003
G1 X153.771 Y83.628 E.46922
G1 X154.228 Y83.628 F20000
G1 F2400
G1 X154.228 Y83.533 E.00357
G1 X154.269 Y82.997 E.02001
G1 X154.385 Y82.497 E.01911
G1 X154.662 Y81.843 E.02644
G1 X155.001 Y81.314 E.02343
G1 X155.335 Y80.943 E.01858
G1 X155.709 Y80.632 E.01814
G1 X156.11 Y80.386 E.01752
G1 X156.751 Y80.128 E.02573
G1 X157.332 Y80.003 E.02214
G1 X157.802 Y79.972 E.01755
G1 X170.457 Y79.972 E.47134
G1 X171.003 Y80.014 E.0204
G1 X171.503 Y80.129 E.01911
G1 X172.156 Y80.406 E.02643
G1 X172.686 Y80.745 E.02343
G1 X173.057 Y81.079 E.01859
G1 X173.368 Y81.453 E.01814
G1 X173.614 Y81.854 E.01752
G1 X173.872 Y82.496 E.02577
G1 X173.992 Y83.038 E.02067
G1 X174.028 Y83.548 E.01902
G1 X174.027 Y96.212 E.47169
G1 X173.986 Y96.747 E.02001
G1 X173.871 Y97.247 E.01911
G1 X173.594 Y97.901 E.02643
G1 X173.255 Y98.43 E.02343
G1 X172.936 Y98.788 E.01785
G1 X172.564 Y99.1 E.01809
G1 X172.107 Y99.377 E.01987
G1 X171.415 Y99.642 E.02761
G1 X170.946 Y99.739 E.01785
G1 X170.461 Y99.772 E.0181
G1 X157.788 Y99.772 E.47202
G1 X157.253 Y99.731 E.02001
G1 X156.753 Y99.615 E.01911
G1 X156.099 Y99.338 E.02644
G1 X155.569 Y98.999 E.02343
G1 X155.212 Y98.68 E.01784
G1 X154.9 Y98.308 E.0181
G1 X154.623 Y97.851 E.01987
G1 X154.358 Y97.16 E.02758
G1 X154.261 Y96.691 E.01785
G1 X154.228 Y96.206 E.01809
G1 X154.228 Y83.688 E.46623
G1 X154.686 Y83.688 F20000
G1 F2400
G1 X154.686 Y83.545 E.00535
G1 X154.725 Y83.056 E.01826
G1 X154.826 Y82.628 E.0164
G1 X155.063 Y82.068 E.02264
G1 X155.373 Y81.583 E.02143
G1 X155.66 Y81.267 E.01589
G1 X155.969 Y81.011 E.01495
G1 X156.307 Y80.802 E.0148
G1 X156.875 Y80.571 E.02284
G1 X157.406 Y80.456 E.02023
G1 X157.822 Y80.429 E.01552
G1 X170.434 Y80.429 E.46978
G1 X170.924 Y80.466 E.01827
G1 X171.372 Y80.57 E.01716
G1 X171.932 Y80.807 E.02263
G1 X172.417 Y81.117 E.02143
G1 X172.733 Y81.404 E.0159
G1 X172.989 Y81.713 E.01495
G1 X173.198 Y82.051 E.0148
G1 X173.43 Y82.621 E.02294
G1 X173.539 Y83.114 E.0188
G1 X173.571 Y83.569 E.01697
G1 X173.57 Y96.199 E.47045
G1 X173.531 Y96.688 E.01827
G1 X173.43 Y97.117 E.01639
G1 X173.193 Y97.676 E.02263
G1 X172.883 Y98.161 E.02145
G1 X172.609 Y98.465 E.01521
G1 X172.304 Y98.721 E.01482
G1 X171.894 Y98.969 E.01788
G1 X171.276 Y99.204 E.02464
G1 X170.875 Y99.286 E.01523
G1 X170.441 Y99.315 E.01619
G1 X157.801 Y99.314 E.47081
G1 X157.312 Y99.275 E.01826
G1 X156.883 Y99.174 E.0164
G1 X156.324 Y98.937 E.02264
G1 X155.838 Y98.627 E.02145
G1 X155.535 Y98.353 E.0152
G1 X155.279 Y98.049 E.01483
G1 X155.031 Y97.638 E.01788
G1 X154.796 Y97.02 E.02462
G1 X154.714 Y96.619 E.01524
G1 X154.685 Y96.186 E.01618
G1 X154.686 Y83.748 E.46324
G1 X155.143 Y83.748 F20000
G1 F2400
G1 X155.143 Y83.558 E.00711
G1 X155.177 Y83.138 E.01569
G1 X155.266 Y82.76 E.01447
G1 X155.475 Y82.272 E.01976
G1 X155.745 Y81.853 E.01856
G1 X155.984 Y81.592 E.01319
G1 X156.229 Y81.389 E.01184
G1 X156.504 Y81.217 E.01211
G1 X156.999 Y81.014 E.01993
G1 X157.48 Y80.909 E.0183
G1 X157.841 Y80.886 E.01348
G1 X170.412 Y80.886 E.46824
G1 X170.844 Y80.919 E.01613
G1 X171.241 Y81.011 E.0152
G1 X171.728 Y81.219 E.01971
G1 X172.147 Y81.489 E.01856
G1 X172.408 Y81.728 E.0132
G1 X172.611 Y81.973 E.01184
G1 X172.783 Y82.248 E.0121
G1 X172.988 Y82.747 E.02008
G1 X173.086 Y83.19 E.0169
G1 X173.114 Y83.589 E.0149
G1 X173.113 Y96.176 E.46879
G1 X173.079 Y96.607 E.01611
G1 X172.989 Y96.985 E.01446
G1 X172.781 Y97.472 E.01975
G1 X172.51 Y97.892 E.01859
G1 X172.297 Y98.128 E.01185
G1 X172.046 Y98.341 E.01228
G1 X171.681 Y98.561 E.01586
G1 X171.137 Y98.766 E.02166
G1 X170.805 Y98.832 E.01262
G1 X170.421 Y98.858 E.01432
G1 X157.813 Y98.857 E.46959
G1 X157.393 Y98.823 E.01569
G1 X157.015 Y98.734 E.01447
G1 X156.528 Y98.525 E.01976
G1 X156.108 Y98.254 E.0186
G1 X155.872 Y98.041 E.01184
G1 X155.659 Y97.79 E.01228
G1 X155.439 Y97.425 E.01586
G1 X155.234 Y96.881 E.02164
G1 X155.168 Y96.549 E.01263
G1 X155.142 Y96.166 E.0143
G1 X155.143 Y83.808 E.46027
G1 X155.614 Y83.809 F20000
G1 F2400
G1 X155.615 Y83.355 E.01692
G1 X155.709 Y82.877 E.01812
G1 X155.856 Y82.517 E.0145
G1 X156.007 Y82.283 E.01035
G1 X156.322 Y81.924 E.01779
G1 X156.69 Y81.65 E.0171
G1 X157.033 Y81.486 E.01414
G1 X157.405 Y81.384 E.01438
G1 X157.79 Y81.343 E.01444
G1 X170.459 Y81.343 E.47187
G1 X170.904 Y81.399 E.01671
G1 X171.373 Y81.549 E.01835
G1 X171.72 Y81.754 E.01499
G1 X171.995 Y81.982 E.01333
G1 X172.131 Y82.122 E.00727
G1 X172.363 Y82.455 E.01511
G1 X172.516 Y82.779 E.01332
G1 X172.615 Y83.147 E.01422
G1 X172.657 Y83.535 E.01453
G1 X172.657 Y96.211 E.47213
G1 X172.589 Y96.703 E.01852
G1 X172.417 Y97.187 E.01914
G1 X172.241 Y97.471 E.01243
G1 X172.017 Y97.741 E.01307
G1 X171.878 Y97.876 E.00722
G1 X171.545 Y98.107 E.0151
G1 X171.221 Y98.26 E.01332
G1 X170.853 Y98.36 E.01422
G1 X170.465 Y98.401 E.01453
G1 X157.789 Y98.401 E.47213
G1 X157.297 Y98.334 E.01852
G1 X156.812 Y98.161 E.01914
G1 X156.528 Y97.985 E.01244
G1 X156.259 Y97.761 E.01306
G1 X156.124 Y97.622 E.00722
G1 X155.893 Y97.289 E.01511
G1 X155.74 Y96.966 E.01331
G1 X155.64 Y96.597 E.01422
G1 X155.599 Y96.209 E.01452
G1 X155.614 Y83.869 E.45963
G1 X156.063 Y83.869 F20000
G1 F2400
G1 X156.063 Y83.445 E.01582
G1 X156.133 Y83.048 E.015
G1 X156.24 Y82.766 E.01125
G1 X156.354 Y82.58 E.00812
G1 X156.595 Y82.291 E.014
G1 X156.887 Y82.062 E.01381
G1 X157.154 Y81.927 E.01117
G1 X157.448 Y81.839 E.01142
G1 X157.783 Y81.8 E.01256
G1 X170.468 Y81.8 E.47246
G1 X170.853 Y81.853 E.0145
G1 X171.236 Y81.985 E.01507
G1 X171.42 Y82.099 E.00805
G1 X171.709 Y82.339 E.01401
G1 X171.802 Y82.438 E.00506
G1 X171.988 Y82.717 E.01248
G1 X172.102 Y82.973 E.01042
G1 X172.16 Y83.19 E.0084
G1 X172.2 Y83.527 E.01264
G1 X172.2 Y96.22 E.47275
G1 X172.159 Y96.551 E.01241
G1 X172.029 Y96.946 E.01549
G1 X171.896 Y97.171 E.00975
G1 X171.661 Y97.454 E.0137
G1 X171.562 Y97.546 E.00502
G1 X171.283 Y97.732 E.01249
G1 X171.027 Y97.846 E.01042
G1 X170.81 Y97.905 E.0084
G1 X170.473 Y97.944 E.01264
G1 X157.78 Y97.944 E.47275
G1 X157.449 Y97.903 E.01241
G1 X157.054 Y97.773 E.0155
G1 X156.828 Y97.64 E.00975
G1 X156.546 Y97.405 E.01369
G1 X156.454 Y97.306 E.00502
G1 X156.268 Y97.027 E.0125
G1 X156.154 Y96.772 E.01042
G1 X156.095 Y96.554 E.0084
G1 X156.056 Y96.217 E.01263
G1 X156.063 Y83.929 E.45767
G1 X156.513 Y83.929 F20000
G1 F2400
G1 X156.513 Y83.523 E.01513
G1 X156.562 Y83.205 E.01198
G1 X156.634 Y82.997 E.00819
G1 X156.7 Y82.879 E.00504
G1 X156.952 Y82.576 E.01469
G1 X157.159 Y82.429 E.00943
G1 X157.356 Y82.337 E.0081
G1 X157.497 Y82.294 E.00551
G1 X157.775 Y82.257 E.01044
G1 X170.477 Y82.257 E.4731
G1 X170.795 Y82.306 E.01198
G1 X171.003 Y82.378 E.00819
G1 X171.121 Y82.444 E.00504
G1 X171.424 Y82.696 E.0147
G1 X171.571 Y82.903 E.00943
G1 X171.663 Y83.1 E.0081
G1 X171.706 Y83.242 E.00552
G1 X171.743 Y83.519 E.01044
G1 X171.743 Y96.229 E.47337
G1 X171.724 Y96.41 E.00679
G1 X171.63 Y96.724 E.01222
G1 X171.552 Y96.871 E.00617
G1 X171.304 Y97.169 E.01445
G1 X171.097 Y97.315 E.00943
G1 X170.9 Y97.407 E.0081
G1 X170.758 Y97.451 E.00552
G1 X170.481 Y97.487 E.01044
G1 X157.771 Y97.487 E.47337
G1 X157.59 Y97.468 E.00679
G1 X157.276 Y97.374 E.01222
G1 X157.129 Y97.296 E.00617
G1 X156.831 Y97.048 E.01445
G1 X156.685 Y96.841 E.00944
G1 X156.593 Y96.644 E.0081
G1 X156.549 Y96.503 E.00551
G1 X156.513 Y96.225 E.01044
G1 X156.513 Y83.989 E.45573
G1 X156.97 Y83.989 F20000
G1 F2400
G1 X156.97 Y83.512 E.01776
G1 X157.013 Y83.279 E.00884
G1 X157.06 Y83.16 E.00475
G1 X157.228 Y82.939 E.01037
G1 X157.342 Y82.848 E.00541
G1 X157.559 Y82.746 E.00892
G1 X157.766 Y82.714 E.00782
G1 X170.488 Y82.714 E.47382
G1 X170.721 Y82.757 E.00884
G1 X170.839 Y82.804 E.00475
G1 X171.061 Y82.973 E.01037
G1 X171.152 Y83.086 E.00541
G1 X171.254 Y83.303 E.00892
G1 X171.286 Y83.511 E.00782
G1 X171.286 Y96.236 E.47396
G1 X171.27 Y96.362 E.00475
G1 X171.194 Y96.587 E.00884
G1 X171.027 Y96.806 E.01023
G1 X170.914 Y96.896 E.00541
G1 X170.697 Y96.998 E.00892
G1 X170.489 Y97.03 E.00782
G1 X157.764 Y97.03 E.47396
G1 X157.638 Y97.014 E.00475
G1 X157.413 Y96.938 E.00885
G1 X157.194 Y96.772 E.01023
G1 X157.104 Y96.658 E.00541
G1 X157.002 Y96.441 E.00892
G1 X156.97 Y96.234 E.00782
G1 X156.97 Y84.049 E.45383
G1 X157.427 Y84.049 F20000
G1 F2400
G1 X157.427 Y83.5 E.02046
G1 X157.456 Y83.389 E.00426
G1 X157.503 Y83.305 E.00361
G1 X157.639 Y83.196 E.00651
G1 X157.756 Y83.171 E.00442
G1 X170.5 Y83.171 E.47468
G1 X170.611 Y83.2 E.00426
G1 X170.695 Y83.247 E.00361
G1 X170.804 Y83.384 E.00651
G1 X170.829 Y83.5 E.00442
G1 X170.829 Y96.244 E.47468
G1 X170.8 Y96.355 E.00426
G1 X170.753 Y96.44 E.00361
G1 X170.616 Y96.549 E.00651
G1 X170.5 Y96.573 E.00442
G1 X157.756 Y96.573 E.47468
G1 X157.645 Y96.544 E.00426
G1 X157.56 Y96.497 E.00361
G1 X157.451 Y96.361 E.00651
G1 X157.427 Y96.244 E.00442
G1 X157.427 Y84.109 E.45199
G1 X157.427 Y83.5 E-.23151
G1 X157.456 Y83.389 E-.04343
G1 X157.503 Y83.305 E-.03679
G1 X157.639 Y83.196 E-.06645
G1 X157.756 Y83.171 E-.04514
G1 X158.642 Y83.171 E-.33667
G1 E-.04 F2400
G1 X158.543 Y90.803 Z.6 F20000
G1 X157.763 Y151.314 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X170.492 Y151.314 E.47408
G1 X171.14 Y151.362 E.02422
G1 X171.763 Y151.502 E.02377
G1 X172.606 Y151.859 E.03412
G1 X173.225 Y152.256 E.02737
G1 X173.703 Y152.682 E.02386
G1 X174.114 Y153.175 E.0239
G1 X174.447 Y153.72 E.0238
G1 X174.758 Y154.506 E.03146
G1 X174.904 Y155.185 E.02589
G1 X174.942 Y155.763 E.02158
G1 X174.942 Y168.491 E.47407
G1 X174.894 Y169.14 E.02422
G1 X174.754 Y169.763 E.02377
G1 X174.397 Y170.606 E.0341
G1 X174 Y171.224 E.02737
G1 X173.574 Y171.703 E.02386
G1 X173.081 Y172.114 E.0239
G1 X172.536 Y172.447 E.02378
G1 X171.698 Y172.773 E.03351
G1 X171.071 Y172.904 E.02386
G1 X170.492 Y172.942 E.0216
G1 X157.764 Y172.942 E.47407
G1 X157.116 Y172.894 E.02422
G1 X156.493 Y172.754 E.02377
G1 X155.65 Y172.397 E.0341
G1 X155.031 Y172 E.02737
G1 X154.553 Y171.574 E.02386
G1 X154.142 Y171.081 E.0239
G1 X153.809 Y170.536 E.02378
G1 X153.483 Y169.698 E.03351
G1 X153.352 Y169.071 E.02386
G1 X153.314 Y168.492 E.02159
G1 X153.314 Y155.764 E.47408
G1 X153.362 Y155.116 E.02422
G1 X153.502 Y154.493 E.02377
G1 X153.859 Y153.65 E.03412
G1 X154.256 Y153.031 E.02737
G1 X154.682 Y152.553 E.02386
G1 X155.175 Y152.141 E.0239
G1 X155.72 Y151.809 E.0238
G1 X156.506 Y151.498 E.03146
G1 X157.185 Y151.352 E.02589
G1 X157.703 Y151.317 E.01934
G1 X157.733 Y151.774 F20000
G1 F2400
G1 X157.783 Y151.771 E.00185
G1 X170.48 Y151.771 E.47291
G1 X171.082 Y151.817 E.02251
G1 X171.633 Y151.944 E.02105
G1 X172.381 Y152.26 E.03026
G1 X172.956 Y152.628 E.02541
G1 X173.38 Y153.009 E.02123
G1 X173.735 Y153.434 E.02062
M73 P5 R125
G1 X174.03 Y153.915 E.02102
G1 X174.315 Y154.628 E.0286
G1 X174.448 Y155.239 E.02328
G1 X174.485 Y155.783 E.02031
G1 X174.485 Y168.48 E.4729
G1 X174.439 Y169.082 E.02252
G1 X174.312 Y169.633 E.02105
G1 X173.995 Y170.381 E.03024
G1 X173.627 Y170.955 E.02541
G1 X173.247 Y171.38 E.02123
G1 X172.822 Y171.735 E.02062
G1 X172.322 Y172.04 E.02183
G1 X171.556 Y172.335 E.03056
G1 X171.018 Y172.448 E.02048
G1 X170.482 Y172.485 E.02003
G1 X157.776 Y172.485 E.47323
G1 X157.173 Y172.439 E.02252
G1 X156.622 Y172.312 E.02105
G1 X155.875 Y171.995 E.03024
G1 X155.3 Y171.627 E.02541
G1 X154.876 Y171.247 E.02123
G1 X154.521 Y170.822 E.02062
G1 X154.216 Y170.322 E.02183
G1 X153.92 Y169.556 E.03056
G1 X153.808 Y169.018 E.02048
G1 X153.771 Y168.482 E.02003
G1 X153.771 Y155.776 E.47324
G1 X153.817 Y155.173 E.02251
G1 X153.944 Y154.622 E.02105
G1 X154.26 Y153.874 E.03026
G1 X154.628 Y153.3 E.02541
G1 X155.009 Y152.875 E.02123
G1 X155.434 Y152.521 E.02062
G1 X155.915 Y152.225 E.02102
G1 X156.628 Y151.941 E.0286
G1 X157.259 Y151.805 E.02402
G1 X157.673 Y151.778 E.01548
G1 X157.703 Y152.234 F20000
G1 F2400
G1 X157.802 Y152.228 E.00371
G1 X170.457 Y152.228 E.47134
G1 X171.003 Y152.269 E.0204
G1 X171.503 Y152.385 E.01911
G1 X172.157 Y152.662 E.02644
G1 X172.686 Y153.001 E.02343
G1 X173.057 Y153.335 E.01858
G1 X173.368 Y153.709 E.01814
G1 X173.614 Y154.11 E.01752
G1 X173.872 Y154.752 E.02575
G1 X173.992 Y155.294 E.02067
G1 X174.028 Y155.803 E.01903
G1 X174.027 Y168.467 E.47169
G1 X173.986 Y169.003 E.02001
G1 X173.871 Y169.503 E.01911
G1 X173.594 Y170.156 E.02643
G1 X173.255 Y170.686 E.02343
G1 X172.936 Y171.043 E.01785
G1 X172.564 Y171.356 E.01809
G1 X172.107 Y171.632 E.01987
G1 X171.415 Y171.898 E.02761
G1 X170.946 Y171.995 E.01785
G1 X170.461 Y172.028 E.0181
G1 X157.788 Y172.027 E.47202
G1 X157.253 Y171.986 E.02001
G1 X156.753 Y171.871 E.01911
G1 X156.099 Y171.594 E.02643
G1 X155.57 Y171.255 E.02343
G1 X155.212 Y170.936 E.01785
G1 X154.9 Y170.564 E.01809
G1 X154.623 Y170.107 E.01987
G1 X154.358 Y169.415 E.02761
G1 X154.261 Y168.946 E.01785
G1 X154.228 Y168.461 E.0181
G1 X154.228 Y155.788 E.47203
G1 X154.269 Y155.253 E.02001
G1 X154.385 Y154.753 E.01911
G1 X154.662 Y154.099 E.02644
G1 X155.001 Y153.569 E.02343
G1 X155.335 Y153.198 E.01858
G1 X155.709 Y152.888 E.01814
G1 X156.11 Y152.642 E.01752
G1 X156.751 Y152.384 E.02573
G1 X157.332 Y152.258 E.02214
G1 X157.643 Y152.238 E.01161
G1 X157.672 Y152.694 F20000
G1 F2400
G1 X157.822 Y152.685 E.00557
G1 X170.434 Y152.685 E.46978
G1 X170.924 Y152.722 E.01827
G1 X171.372 Y152.826 E.01716
G1 X171.932 Y153.063 E.02264
G1 X172.417 Y153.373 E.02143
G1 X172.733 Y153.66 E.01589
G1 X172.989 Y153.969 E.01495
G1 X173.198 Y154.307 E.0148
G1 X173.43 Y154.877 E.02292
G1 X173.539 Y155.37 E.01879
G1 X173.571 Y155.824 E.01698
G1 X173.57 Y168.455 E.47045
G1 X173.531 Y168.944 E.01827
G1 X173.43 Y169.372 E.01639
G1 X173.193 Y169.932 E.02263
G1 X172.883 Y170.417 E.02145
G1 X172.609 Y170.72 E.01521
G1 X172.304 Y170.976 E.01482
G1 X171.894 Y171.225 E.01788
G1 X171.276 Y171.46 E.02464
G1 X170.875 Y171.541 E.01523
G1 X170.441 Y171.571 E.01619
G1 X157.801 Y171.57 E.47081
G1 X157.312 Y171.531 E.01827
G1 X156.883 Y171.43 E.01639
G1 X156.324 Y171.193 E.02263
G1 X155.839 Y170.883 E.02145
G1 X155.535 Y170.609 E.01521
G1 X155.279 Y170.304 E.01482
G1 X155.031 Y169.894 E.01788
G1 X154.796 Y169.276 E.02464
G1 X154.714 Y168.875 E.01523
G1 X154.685 Y168.441 E.01619
G1 X154.686 Y155.8 E.47082
G1 X154.725 Y155.312 E.01826
G1 X154.826 Y154.883 E.0164
G1 X155.063 Y154.324 E.02264
G1 X155.373 Y153.839 E.02143
G1 X155.66 Y153.523 E.01589
G1 X155.969 Y153.266 E.01495
G1 X156.307 Y153.057 E.0148
G1 X156.875 Y152.827 E.02284
G1 X157.406 Y152.711 E.02023
G1 X157.613 Y152.698 E.00772
G1 X157.642 Y153.154 F20000
G1 F2400
G1 X157.841 Y153.142 E.00743
G1 X170.412 Y153.142 E.46824
G1 X170.844 Y153.174 E.01613
G1 X171.241 Y153.267 E.0152
G1 X171.728 Y153.475 E.01972
G1 X172.147 Y153.745 E.01856
G1 X172.408 Y153.984 E.01319
G1 X172.611 Y154.229 E.01184
G1 X172.783 Y154.504 E.0121
G1 X172.988 Y155.003 E.02006
G1 X173.086 Y155.446 E.0169
G1 X173.114 Y155.845 E.01491
G1 X173.113 Y168.431 E.46879
G1 X173.079 Y168.862 E.01611
G1 X172.989 Y169.24 E.01446
G1 X172.781 Y169.728 E.01975
G1 X172.51 Y170.147 E.01859
G1 X172.297 Y170.384 E.01185
G1 X172.046 Y170.597 E.01228
G1 X171.681 Y170.817 E.01586
G1 X171.137 Y171.022 E.02166
G1 X170.805 Y171.088 E.01262
G1 X170.421 Y171.114 E.01432
G1 X157.813 Y171.112 E.46959
G1 X157.393 Y171.079 E.0157
G1 X157.015 Y170.989 E.01446
G1 X156.528 Y170.781 E.01975
G1 X156.108 Y170.51 E.01859
G1 X155.872 Y170.297 E.01185
G1 X155.659 Y170.046 E.01228
G1 X155.439 Y169.681 E.01586
G1 X155.234 Y169.137 E.02166
G1 X155.168 Y168.805 E.01262
G1 X155.142 Y168.421 E.01431
G1 X155.143 Y155.813 E.4696
G1 X155.177 Y155.393 E.01569
G1 X155.266 Y155.015 E.01447
G1 X155.475 Y154.528 E.01976
G1 X155.745 Y154.109 E.01856
G1 X155.984 Y153.847 E.01319
G1 X156.229 Y153.644 E.01184
G1 X156.504 Y153.472 E.01211
G1 X156.999 Y153.27 E.01993
G1 X157.48 Y153.165 E.0183
G1 X157.582 Y153.158 E.00381
G1 X157.63 Y153.616 F20000
G1 F2400
G1 X157.79 Y153.599 E.00599
G1 X170.459 Y153.599 E.47187
G1 X170.904 Y153.654 E.0167
G1 X171.374 Y153.805 E.01836
G1 X171.72 Y154.01 E.01499
G1 X171.996 Y154.238 E.01332
G1 X172.131 Y154.378 E.00726
G1 X172.363 Y154.711 E.01512
G1 X172.516 Y155.034 E.01331
G1 X172.615 Y155.403 E.01421
G1 X172.657 Y155.79 E.01453
G1 X172.657 Y168.466 E.47213
G1 X172.589 Y168.959 E.01852
G1 X172.417 Y169.443 E.01914
G1 X172.241 Y169.727 E.01243
G1 X172.017 Y169.997 E.01307
G1 X171.878 Y170.132 E.00722
G1 X171.545 Y170.363 E.0151
G1 X171.221 Y170.516 E.01332
G1 X170.853 Y170.615 E.01422
G1 X170.465 Y170.657 E.01453
G1 X157.789 Y170.657 E.47213
G1 X157.297 Y170.589 E.01852
G1 X156.813 Y170.417 E.01914
G1 X156.529 Y170.241 E.01244
G1 X156.259 Y170.017 E.01307
G1 X156.124 Y169.878 E.00722
G1 X155.893 Y169.545 E.0151
G1 X155.74 Y169.221 E.01332
G1 X155.64 Y168.853 E.01423
G1 X155.599 Y168.465 E.01452
G1 X155.615 Y155.61 E.47879
G1 X155.709 Y155.133 E.01812
G1 X155.856 Y154.773 E.0145
G1 X156.007 Y154.539 E.01035
G1 X156.322 Y154.18 E.01779
G1 X156.69 Y153.905 E.0171
G1 X157.033 Y153.742 E.01414
G1 X157.405 Y153.64 E.01438
G1 X157.571 Y153.622 E.00621
G1 X157.623 Y154.075 F20000
G1 F2400
G1 X157.783 Y154.056 E.00599
G1 X170.468 Y154.056 E.47246
G1 X170.853 Y154.109 E.0145
G1 X171.236 Y154.241 E.01508
G1 X171.42 Y154.354 E.00805
G1 X171.709 Y154.595 E.01401
G1 X171.802 Y154.694 E.00505
G1 X171.988 Y154.973 E.01249
G1 X172.102 Y155.228 E.01042
G1 X172.16 Y155.446 E.0084
G1 X172.2 Y155.783 E.01264
G1 X172.2 Y168.476 E.47275
G1 X172.159 Y168.806 E.01241
G1 X172.029 Y169.202 E.01549
G1 X171.896 Y169.427 E.00975
G1 X171.661 Y169.71 E.0137
G1 X171.562 Y169.801 E.00502
G1 X171.283 Y169.988 E.01249
G1 X171.027 Y170.102 E.01042
G1 X170.81 Y170.16 E.0084
G1 X170.473 Y170.2 E.01264
G1 X157.78 Y170.2 E.47275
G1 X157.449 Y170.159 E.01241
G1 X157.054 Y170.029 E.01549
G1 X156.828 Y169.896 E.00975
G1 X156.546 Y169.661 E.0137
G1 X156.454 Y169.562 E.00503
G1 X156.268 Y169.283 E.01249
G1 X156.154 Y169.027 E.01042
G1 X156.095 Y168.809 E.00841
G1 X156.056 Y168.473 E.01263
G1 X156.063 Y155.7 E.47572
G1 X156.133 Y155.304 E.015
G1 X156.24 Y155.021 E.01125
G1 X156.354 Y154.836 E.00812
G1 X156.595 Y154.546 E.014
G1 X156.887 Y154.318 E.01381
G1 X157.154 Y154.183 E.01117
G1 X157.448 Y154.095 E.01142
G1 X157.564 Y154.081 E.00434
G1 X157.623 Y154.533 F20000
G1 F2400
G1 X157.775 Y154.513 E.00572
G1 X170.477 Y154.513 E.4731
G1 X170.795 Y154.562 E.01198
G1 X171.003 Y154.634 E.00819
G1 X171.121 Y154.7 E.00504
G1 X171.424 Y154.952 E.01469
G1 X171.571 Y155.159 E.00943
G1 X171.663 Y155.356 E.0081
G1 X171.706 Y155.497 E.00551
G1 X171.743 Y155.775 E.01044
G1 X171.743 Y168.484 E.47337
G1 X171.724 Y168.666 E.00679
G1 X171.63 Y168.98 E.01222
G1 X171.552 Y169.126 E.00617
G1 X171.304 Y169.424 E.01445
G1 X171.097 Y169.571 E.00943
G1 X170.9 Y169.663 E.0081
G1 X170.758 Y169.706 E.00552
G1 X170.481 Y169.743 E.01044
G1 X157.771 Y169.743 E.47337
G1 X157.59 Y169.724 E.00679
G1 X157.276 Y169.63 E.01222
G1 X157.129 Y169.552 E.00617
G1 X156.831 Y169.304 E.01445
G1 X156.685 Y169.097 E.00944
G1 X156.593 Y168.9 E.0081
G1 X156.549 Y168.758 E.00552
G1 X156.513 Y168.481 E.01043
G1 X156.513 Y155.779 E.4731
G1 X156.562 Y155.461 E.01198
G1 X156.634 Y155.253 E.00819
G1 X156.7 Y155.135 E.00504
G1 X156.952 Y154.831 E.01469
G1 X157.159 Y154.685 E.00943
G1 X157.356 Y154.593 E.0081
G1 X157.497 Y154.549 E.00551
G1 X157.563 Y154.541 E.00248
G1 X157.633 Y154.991 F20000
G1 F2400
G1 X157.766 Y154.97 E.00503
G1 X170.488 Y154.97 E.47382
G1 X170.721 Y155.013 E.00884
G1 X170.84 Y155.06 E.00475
G1 X171.061 Y155.228 E.01037
G1 X171.152 Y155.342 E.00541
G1 X171.254 Y155.559 E.00892
G1 X171.286 Y155.766 E.00782
G1 X171.286 Y168.491 E.47396
G1 X171.27 Y168.618 E.00475
G1 X171.194 Y168.843 E.00884
G1 X171.027 Y169.061 E.01023
G1 X170.914 Y169.152 E.00541
G1 X170.697 Y169.254 E.00892
G1 X170.489 Y169.286 E.00782
G1 X157.764 Y169.286 E.47396
G1 X157.638 Y169.27 E.00475
G1 X157.413 Y169.194 E.00884
G1 X157.194 Y169.027 E.01023
G1 X157.104 Y168.914 E.00541
G1 X157.002 Y168.697 E.00893
G1 X156.97 Y168.489 E.00782
G1 X156.97 Y155.768 E.47382
G1 X157.013 Y155.535 E.00884
G1 X157.06 Y155.416 E.00475
G1 X157.228 Y155.194 E.01037
G1 X157.342 Y155.104 E.00541
G1 X157.559 Y155.002 E.00892
G1 X157.573 Y155 E.00055
G1 X157.666 Y155.446 F20000
G1 F2400
G1 X157.756 Y155.427 E.0034
G1 X170.5 Y155.427 E.47468
G1 X170.611 Y155.456 E.00426
G1 X170.695 Y155.503 E.00361
G1 X170.804 Y155.639 E.00651
G1 X170.829 Y155.756 E.00442
G1 X170.829 Y168.5 E.47468
G1 X170.8 Y168.611 E.00426
G1 X170.753 Y168.695 E.00361
G1 X170.616 Y168.804 E.00651
G1 X170.5 Y168.829 E.00442
G1 X157.756 Y168.829 E.47468
G1 X157.645 Y168.8 E.00426
G1 X157.56 Y168.753 E.00361
G1 X157.451 Y168.616 E.00651
G1 X157.427 Y168.5 E.00442
G1 X157.427 Y155.756 E.47468
G1 X157.456 Y155.645 E.00426
G1 X157.503 Y155.56 E.00361
G1 X157.614 Y155.472 E.0053
G1 X157.756 Y155.427 E-.05648
G1 X159.607 Y155.427 E-.70352
G1 E-.04 F2400
G1 X151.975 Y155.472 Z.6 F20000
G1 X102.686 Y155.763 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X102.686 Y168.491 E.47407
G1 X102.638 Y169.14 E.02422
G1 X102.498 Y169.763 E.02377
G1 X102.141 Y170.606 E.03412
G1 X101.744 Y171.225 E.02737
G1 X101.318 Y171.703 E.02386
G1 X100.825 Y172.114 E.0239
G1 X100.28 Y172.447 E.02378
G1 X99.443 Y172.773 E.03348
G1 X98.815 Y172.904 E.02386
G1 X98.237 Y172.942 E.02161
G1 X85.509 Y172.942 E.47407
G1 X84.86 Y172.894 E.02422
G1 X84.237 Y172.754 E.02377
G1 X83.394 Y172.397 E.0341
G1 X82.776 Y172 E.02737
G1 X82.297 Y171.574 E.02386
G1 X81.886 Y171.081 E.0239
G1 X81.553 Y170.536 E.02378
G1 X81.227 Y169.698 E.03351
G1 X81.096 Y169.071 E.02386
G1 X81.058 Y168.492 E.02159
G1 X81.058 Y155.764 E.47408
G1 X81.106 Y155.116 E.02422
G1 X81.246 Y154.493 E.02377
G1 X81.603 Y153.65 E.0341
G1 X82 Y153.031 E.02737
G1 X82.426 Y152.553 E.02386
G1 X82.919 Y152.142 E.0239
G1 X83.464 Y151.809 E.0238
G1 X84.25 Y151.498 E.03148
G1 X84.93 Y151.352 E.02589
G1 X85.508 Y151.314 E.02157
G1 X98.236 Y151.314 E.47408
G1 X98.884 Y151.362 E.02422
G1 X99.507 Y151.502 E.02377
G1 X100.35 Y151.859 E.03412
G1 X100.969 Y152.256 E.02737
G1 X101.447 Y152.682 E.02386
G1 X101.859 Y153.175 E.0239
G1 X102.191 Y153.72 E.0238
G1 X102.502 Y154.506 E.03146
G1 X102.648 Y155.185 E.02589
G1 X102.683 Y155.704 E.01935
G1 X102.226 Y155.735 F20000
G1 F2400
G1 X102.229 Y155.783 E.0018
G1 X102.229 Y168.48 E.4729
G1 X102.183 Y169.082 E.02252
G1 X102.056 Y169.633 E.02105
G1 X101.739 Y170.381 E.03026
G1 X101.372 Y170.956 E.02541
G1 X100.991 Y171.38 E.02123
G1 X100.566 Y171.735 E.02062
G1 X100.066 Y172.04 E.02184
G1 X99.301 Y172.335 E.03053
G1 X98.763 Y172.448 E.02048
G1 X98.226 Y172.485 E.02003
G1 X85.52 Y172.485 E.47324
G1 X84.918 Y172.439 E.02252
G1 X84.367 Y172.312 E.02105
G1 X83.619 Y171.995 E.03024
G1 X83.045 Y171.627 E.02541
G1 X82.62 Y171.247 E.02123
G1 X82.265 Y170.822 E.02062
G1 X81.96 Y170.322 E.02183
G1 X81.665 Y169.556 E.03056
G1 X81.552 Y169.018 E.02048
G1 X81.515 Y168.482 E.02003
G1 X81.515 Y155.776 E.47324
G1 X81.561 Y155.173 E.02251
G1 X81.688 Y154.622 E.02105
G1 X82.005 Y153.875 E.03024
G1 X82.373 Y153.3 E.02541
G1 X82.753 Y152.876 E.02123
G1 X83.178 Y152.521 E.02062
G1 X83.659 Y152.226 E.02102
G1 X84.372 Y151.941 E.02862
G1 X85.003 Y151.805 E.02403
G1 X85.527 Y151.771 E.01956
G1 X98.224 Y151.771 E.47291
G1 X98.827 Y151.817 E.02251
G1 X99.378 Y151.944 E.02105
G1 X100.126 Y152.26 E.03026
G1 X100.7 Y152.628 E.02541
G1 X101.125 Y153.009 E.02123
G1 X101.479 Y153.434 E.02062
G1 X101.775 Y153.915 E.02102
G1 X102.059 Y154.628 E.0286
G1 X102.192 Y155.239 E.02328
G1 X102.222 Y155.675 E.01628
G1 X101.766 Y155.707 F20000
G1 F2400
G1 X101.772 Y155.803 E.00359
G1 X101.772 Y168.467 E.47169
G1 X101.731 Y169.003 E.02001
G1 X101.615 Y169.503 E.01911
G1 X101.338 Y170.157 E.02644
G1 X100.999 Y170.686 E.02343
G1 X100.68 Y171.043 E.01784
G1 X100.308 Y171.356 E.0181
G1 X99.851 Y171.633 E.01987
G1 X99.16 Y171.898 E.02758
G1 X98.691 Y171.995 E.01785
G1 X98.206 Y172.028 E.0181
G1 X85.533 Y172.027 E.47203
G1 X84.997 Y171.986 E.02001
G1 X84.497 Y171.871 E.01911
G1 X83.844 Y171.594 E.02643
G1 X83.314 Y171.255 E.02343
G1 X82.957 Y170.936 E.01785
G1 X82.644 Y170.564 E.01809
G1 X82.368 Y170.107 E.01987
G1 X82.102 Y169.415 E.02761
G1 X82.005 Y168.946 E.01785
G1 X81.972 Y168.461 E.0181
G1 X81.973 Y155.788 E.47203
G1 X82.014 Y155.253 E.02001
G1 X82.129 Y154.753 E.01911
G1 X82.406 Y154.099 E.02643
G1 X82.745 Y153.57 E.02343
G1 X83.079 Y153.199 E.01859
G1 X83.453 Y152.888 E.01814
G1 X83.854 Y152.642 E.01752
G1 X84.496 Y152.384 E.02574
G1 X85.077 Y152.258 E.02214
G1 X85.547 Y152.228 E.01755
G1 X98.201 Y152.228 E.47134
G1 X98.747 Y152.269 E.0204
G1 X99.247 Y152.385 E.01911
G1 X99.901 Y152.662 E.02644
G1 X100.431 Y153.001 E.02343
G1 X100.802 Y153.335 E.01858
G1 X101.112 Y153.709 E.01814
G1 X101.358 Y154.11 E.01752
G1 X101.616 Y154.752 E.02575
G1 X101.736 Y155.294 E.02067
G1 X101.761 Y155.647 E.0132
G1 X101.305 Y155.679 F20000
G1 F2400
G1 X101.315 Y155.824 E.00542
G1 X101.314 Y168.455 E.47045
G1 X101.275 Y168.944 E.01827
G1 X101.174 Y169.372 E.01639
G1 X100.937 Y169.932 E.02264
G1 X100.627 Y170.417 E.02145
G1 X100.353 Y170.721 E.0152
G1 X100.049 Y170.977 E.01483
G1 X99.638 Y171.225 E.01788
G1 X99.02 Y171.46 E.02462
G1 X98.619 Y171.541 E.01523
G1 X98.186 Y171.571 E.01619
G1 X85.545 Y171.57 E.47081
G1 X85.056 Y171.531 E.01827
G1 X84.628 Y171.43 E.01639
G1 X84.068 Y171.193 E.02263
G1 X83.583 Y170.883 E.02145
G1 X83.28 Y170.609 E.01521
G1 X83.024 Y170.304 E.01482
G1 X82.775 Y169.894 E.01788
G1 X82.54 Y169.276 E.02464
G1 X82.458 Y168.875 E.01523
G1 X82.429 Y168.441 E.01619
G1 X82.43 Y155.801 E.47082
G1 X82.469 Y155.312 E.01826
G1 X82.57 Y154.883 E.01639
G1 X82.807 Y154.324 E.02263
G1 X83.117 Y153.839 E.02143
G1 X83.404 Y153.523 E.0159
G1 X83.713 Y153.266 E.01495
G1 X84.051 Y153.057 E.0148
G1 X84.619 Y152.827 E.02285
G1 X85.15 Y152.711 E.02024
G1 X85.566 Y152.685 E.01552
G1 X98.179 Y152.685 E.46978
G1 X98.668 Y152.722 E.01827
G1 X99.117 Y152.826 E.01716
G1 X99.676 Y153.063 E.02264
G1 X100.161 Y153.373 E.02143
G1 X100.477 Y153.66 E.01589
G1 X100.734 Y153.969 E.01495
G1 X100.943 Y154.307 E.0148
G1 X101.174 Y154.877 E.02292
G1 X101.284 Y155.37 E.01879
G1 X101.301 Y155.619 E.00932
G1 X100.845 Y155.651 F20000
G1 F2400
G1 X100.858 Y155.845 E.00726
G1 X100.857 Y168.431 E.46879
G1 X100.823 Y168.862 E.01611
G1 X100.734 Y169.24 E.01446
G1 X100.525 Y169.728 E.01976
G1 X100.254 Y170.148 E.0186
G1 X100.041 Y170.384 E.01184
G1 X99.79 Y170.597 E.01228
G1 X99.425 Y170.817 E.01586
G1 X98.881 Y171.022 E.02164
G1 X98.549 Y171.088 E.01262
G1 X98.166 Y171.114 E.01431
G1 X85.558 Y171.112 E.46959
G1 X85.137 Y171.079 E.0157
G1 X84.76 Y170.989 E.01446
G1 X84.272 Y170.781 E.01975
G1 X83.853 Y170.51 E.01859
G1 X83.616 Y170.297 E.01185
G1 X83.403 Y170.046 E.01228
G1 X83.183 Y169.681 E.01586
G1 X82.978 Y169.137 E.02166
G1 X82.912 Y168.805 E.01262
G1 X82.886 Y168.421 E.01431
G1 X82.888 Y155.813 E.4696
G1 X82.921 Y155.393 E.0157
G1 X83.011 Y155.015 E.01446
G1 X83.219 Y154.528 E.01975
G1 X83.489 Y154.109 E.01856
G1 X83.728 Y153.848 E.0132
G1 X83.973 Y153.645 E.01184
G1 X84.248 Y153.473 E.0121
G1 X84.744 Y153.269 E.01994
G1 X85.224 Y153.165 E.0183
G1 X85.585 Y153.142 E.01348
G1 X98.157 Y153.142 E.46824
G1 X98.588 Y153.174 E.01613
G1 X98.986 Y153.267 E.0152
G1 X99.472 Y153.475 E.01972
G1 X99.891 Y153.745 E.01856
G1 X100.153 Y153.984 E.01319
G1 X100.356 Y154.229 E.01184
G1 X100.528 Y154.504 E.0121
G1 X100.732 Y155.003 E.02006
G1 X100.831 Y155.446 E.0169
G1 X100.841 Y155.591 E.00542
G1 X100.385 Y155.639 F20000
G1 F2400
G1 X100.401 Y155.79 E.00566
G1 X100.401 Y168.466 E.47213
G1 X100.334 Y168.959 E.01852
G1 X100.161 Y169.443 E.01914
G1 X99.985 Y169.727 E.01244
G1 X99.761 Y169.997 E.01306
G1 X99.622 Y170.132 E.00722
G1 X99.289 Y170.363 E.0151
G1 X98.966 Y170.516 E.01332
G1 X98.597 Y170.615 E.01421
G1 X98.21 Y170.657 E.01453
G1 X85.534 Y170.657 E.47213
G1 X85.041 Y170.589 E.01852
G1 X84.557 Y170.417 E.01914
G1 X84.273 Y170.241 E.01244
G1 X84.003 Y170.017 E.01307
G1 X83.868 Y169.878 E.00722
G1 X83.637 Y169.545 E.0151
G1 X83.484 Y169.221 E.01332
G1 X83.384 Y168.853 E.01423
G1 X83.343 Y168.465 E.01452
G1 X83.359 Y155.61 E.47879
G1 X83.453 Y155.133 E.01811
G1 X83.601 Y154.773 E.0145
G1 X83.751 Y154.539 E.01035
G1 X84.066 Y154.18 E.0178
G1 X84.434 Y153.905 E.0171
G1 X84.777 Y153.742 E.01413
G1 X85.149 Y153.64 E.01439
G1 X85.535 Y153.599 E.01444
G1 X98.204 Y153.599 E.47187
G1 X98.649 Y153.654 E.0167
G1 X99.118 Y153.805 E.01836
G1 X99.465 Y154.01 E.01499
G1 X99.74 Y154.238 E.01332
G1 X99.876 Y154.378 E.00726
G1 X100.107 Y154.711 E.01512
G1 X100.26 Y155.034 E.01331
G1 X100.36 Y155.403 E.01421
G1 X100.379 Y155.58 E.00663
G1 X99.926 Y155.632 F20000
G1 F2400
G1 X99.944 Y155.783 E.00566
G1 X99.944 Y168.476 E.47275
G1 X99.903 Y168.806 E.01241
G1 X99.773 Y169.202 E.0155
G1 X99.64 Y169.427 E.00975
G1 X99.405 Y169.71 E.0137
G1 X99.306 Y169.802 E.00502
G1 X99.027 Y169.988 E.0125
G1 X98.772 Y170.102 E.01042
G1 X98.554 Y170.16 E.0084
G1 X98.217 Y170.2 E.01264
G1 X85.524 Y170.2 E.47275
G1 X85.194 Y170.159 E.01241
G1 X84.798 Y170.029 E.01549
G1 X84.573 Y169.896 E.00975
G1 X84.29 Y169.661 E.0137
G1 X84.198 Y169.562 E.00503
G1 X84.012 Y169.283 E.01249
G1 X83.898 Y169.027 E.01042
G1 X83.839 Y168.809 E.00841
G1 X83.8 Y168.473 E.01263
G1 X83.807 Y155.7 E.47572
G1 X83.877 Y155.304 E.01499
G1 X83.984 Y155.021 E.01124
G1 X84.099 Y154.836 E.00812
G1 X84.339 Y154.546 E.01401
G1 X84.631 Y154.318 E.01382
G1 X84.898 Y154.183 E.01116
G1 X85.192 Y154.095 E.01143
G1 X85.527 Y154.056 E.01256
G1 X98.212 Y154.056 E.47246
G1 X98.598 Y154.109 E.0145
G1 X98.98 Y154.241 E.01508
G1 X99.164 Y154.354 E.00805
G1 X99.454 Y154.595 E.01401
G1 X99.546 Y154.694 E.00505
G1 X99.732 Y154.973 E.01249
G1 X99.846 Y155.228 E.01042
G1 X99.905 Y155.446 E.0084
G1 X99.92 Y155.573 E.00475
G1 X99.468 Y155.632 F20000
G1 F2400
G1 X99.487 Y155.775 E.00539
G1 X99.487 Y168.484 E.47337
G1 X99.468 Y168.666 E.00679
G1 X99.374 Y168.98 E.01222
G1 X99.296 Y169.126 E.00617
G1 X99.048 Y169.424 E.01445
G1 X98.841 Y169.571 E.00944
G1 X98.644 Y169.663 E.0081
G1 X98.503 Y169.706 E.00551
G1 X98.225 Y169.743 E.01044
G1 X85.516 Y169.743 E.47337
G1 X85.334 Y169.724 E.00679
G1 X85.02 Y169.63 E.01222
G1 X84.874 Y169.552 E.00617
G1 X84.576 Y169.304 E.01445
G1 X84.429 Y169.097 E.00944
G1 X84.337 Y168.9 E.0081
G1 X84.294 Y168.758 E.00552
G1 X84.257 Y168.481 E.01043
G1 X84.257 Y155.779 E.4731
G1 X84.306 Y155.461 E.01198
G1 X84.378 Y155.253 E.00819
G1 X84.444 Y155.135 E.00504
G1 X84.696 Y154.831 E.0147
G1 X84.903 Y154.685 E.00943
G1 X85.1 Y154.593 E.0081
G1 X85.242 Y154.549 E.00552
G1 X85.519 Y154.513 E.01043
G1 X98.221 Y154.513 E.4731
G1 X98.539 Y154.562 E.01198
G1 X98.747 Y154.634 E.00819
G1 X98.865 Y154.7 E.00504
G1 X99.169 Y154.952 E.01469
G1 X99.315 Y155.159 E.00943
G1 X99.407 Y155.356 E.0081
G1 X99.451 Y155.497 E.00551
G1 X99.46 Y155.572 E.00282
G1 X99.011 Y155.642 F20000
G1 F2400
G1 X99.03 Y155.766 E.00469
G1 X99.03 Y168.491 E.47396
G1 X99.014 Y168.618 E.00475
G1 X98.938 Y168.843 E.00885
G1 X98.772 Y169.061 E.01023
G1 X98.658 Y169.152 E.00541
G1 X98.441 Y169.254 E.00892
G1 X98.234 Y169.286 E.00782
G1 X85.509 Y169.286 E.47396
G1 X85.382 Y169.27 E.00475
G1 X85.157 Y169.194 E.00884
G1 X84.939 Y169.027 E.01023
G1 X84.848 Y168.914 E.00541
G1 X84.746 Y168.697 E.00893
G1 X84.714 Y168.489 E.00782
G1 X84.714 Y155.768 E.47382
G1 X84.757 Y155.535 E.00884
G1 X84.804 Y155.416 E.00475
G1 X84.973 Y155.194 E.01037
G1 X85.086 Y155.104 E.00541
G1 X85.303 Y155.002 E.00893
G1 X85.511 Y154.97 E.00782
G1 X98.232 Y154.97 E.47382
G1 X98.465 Y155.013 E.00884
G1 X98.584 Y155.06 E.00475
G1 X98.806 Y155.228 E.01037
G1 X98.896 Y155.342 E.00541
G1 X98.998 Y155.559 E.00892
G1 X99.002 Y155.582 E.00089
G1 X98.556 Y155.675 F20000
G1 F2400
G1 X98.573 Y155.756 E.00307
G1 X98.573 Y168.5 E.47468
G1 X98.544 Y168.611 E.00426
G1 X98.497 Y168.695 E.00361
G1 X98.361 Y168.804 E.00651
G1 X98.244 Y168.829 E.00442
G1 X85.5 Y168.829 E.47468
G1 X85.389 Y168.8 E.00426
G1 X85.305 Y168.753 E.00361
G1 X85.196 Y168.616 E.00651
G1 X85.171 Y168.5 E.00442
G1 X85.171 Y155.756 E.47468
G1 X85.2 Y155.645 E.00426
G1 X85.247 Y155.56 E.00361
G1 X85.384 Y155.451 E.00651
G1 X85.5 Y155.427 E.00442
G1 X98.244 Y155.427 E.47468
G1 X98.355 Y155.456 E.00426
G1 X98.44 Y155.503 E.00361
G1 X98.534 Y155.621 E.00563
G1 X98.573 Y155.756 E-.05329
G1 X98.573 Y157.615 E-.70671
G1 E-.04 F2400
G1 X92.673 Y162.458 Z.6 F20000
G1 X86.357 Y167.643 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X86.357 Y156.613 E.41083
G1 X97.387 Y156.613 E.41083
G1 X97.387 Y167.643 E.41083
G1 X86.417 Y167.643 E.4086
G1 X85.9 Y168.1 F20000
G1 F2400
G1 X85.9 Y156.156 E.44488
G1 X97.844 Y156.156 E.44488
G1 X97.844 Y168.1 E.44488
G1 X85.96 Y168.1 E.44265
G1 X85.95 Y166.1 E-.76
G1 E-.04 F2400
G1 X91.62 Y160.991 Z.6 F20000
G1 X96.276 Y156.795 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X96.999 Y157.518 E.03821
G1 X96.999 Y158.167 E.02428
G1 X95.833 Y157.001 E.06166
G1 X95.184 Y157.001 E.02428
G1 X96.999 Y158.816 E.096
G1 X96.999 Y159.465 E.02428
G1 X94.535 Y157.001 E.13033
G1 X93.886 Y157.001 E.02428
G1 X96.999 Y160.114 E.16467
G1 X96.999 Y160.763 E.02428
G1 X93.237 Y157.001 E.199
G1 X92.588 Y157.001 E.02428
G1 X96.999 Y161.412 E.23333
G1 X96.999 Y162.062 E.02428
G1 X91.938 Y157.001 E.26767
G1 X91.289 Y157.001 E.02428
G1 X96.999 Y162.711 E.302
G1 X96.999 Y163.36 E.02428
G1 X90.64 Y157.001 E.33633
G1 X89.991 Y157.001 E.02428
G1 X96.999 Y164.009 E.37067
G1 X96.999 Y164.658 E.02428
G1 X89.342 Y157.001 E.405
G1 X88.693 Y157.001 E.02428
G1 X96.999 Y165.307 E.43934
G1 X96.999 Y165.956 E.02428
G1 X88.044 Y157.001 E.47367
G1 X87.395 Y157.001 E.02428
G1 X96.999 Y166.605 E.50801
G1 X96.999 Y167.254 E.02428
G1 X86.745 Y157.001 E.54234
G1 X86.745 Y157.65 E.02428
G1 X96.35 Y167.255 E.50801
G1 X95.701 Y167.255 E.02428
G1 X86.745 Y158.299 E.47368
G1 X86.745 Y158.948 E.02428
G1 X95.052 Y167.255 E.43934
G1 X94.402 Y167.255 E.02428
G1 X86.745 Y159.598 E.40501
G1 X86.745 Y160.247 E.02428
G1 X93.753 Y167.255 E.37068
G1 X93.104 Y167.255 E.02428
G1 X86.745 Y160.896 E.33634
G1 X86.745 Y161.545 E.02428
G1 X92.455 Y167.255 E.30201
G1 X91.806 Y167.255 E.02428
G1 X86.745 Y162.194 E.26767
G1 X86.745 Y162.843 E.02428
G1 X91.157 Y167.255 E.23334
G1 X90.508 Y167.255 E.02428
G1 X86.745 Y163.492 E.199
G1 X86.745 Y164.141 E.02428
G1 X89.859 Y167.255 E.16467
G1 X89.21 Y167.255 E.02428
G1 X86.745 Y164.79 E.13034
G1 X86.745 Y165.44 E.02428
G1 X88.56 Y167.255 E.096
G1 X87.911 Y167.255 E.02428
G1 X86.745 Y166.089 E.06167
G1 X86.745 Y166.738 E.02428
G1 X87.468 Y167.46 E.03821
G1 X86.745 Y166.738 E-.38824
G1 X86.745 Y166.089 E-.24666
G1 X86.978 Y166.321 E-.1251
G1 E-.04 F2400
G1 X94.61 Y166.443 Z.6 F20000
G1 X169.643 Y167.643 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X158.613 Y167.643 E.41083
G1 X158.613 Y156.613 E.41083
G1 X169.643 Y156.613 E.41083
G1 X169.643 Y167.583 E.4086
G1 X170.1 Y168.1 F20000
G1 F2400
G1 X158.156 Y168.1 E.44488
G1 X158.156 Y156.156 E.44488
G1 X170.1 Y156.156 E.44488
G1 X170.1 Y168.04 E.44265
G1 X168.1 Y168.05 E-.76
G1 E-.04 F2400
G1 X168.393 Y160.423 Z.6 F20000
G1 X168.532 Y156.795 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X169.255 Y157.518 E.03821
G1 X169.255 Y158.167 E.02428
G1 X168.089 Y157.001 E.06166
G1 X167.44 Y157.001 E.02428
G1 X169.255 Y158.816 E.096
G1 X169.255 Y159.465 E.02428
G1 X166.791 Y157.001 E.13033
G1 X166.141 Y157.001 E.02428
G1 X169.255 Y160.114 E.16466
G1 X169.255 Y160.763 E.02428
G1 X165.492 Y157.001 E.199
G1 X164.843 Y157.001 E.02428
G1 X169.255 Y161.412 E.23333
G1 X169.255 Y162.062 E.02428
G1 X164.194 Y157.001 E.26767
G1 X163.545 Y157.001 E.02428
G1 X169.255 Y162.711 E.302
G1 X169.255 Y163.36 E.02428
G1 X162.896 Y157.001 E.33634
G1 X162.247 Y157.001 E.02428
G1 X169.255 Y164.009 E.37067
G1 X169.255 Y164.658 E.02428
G1 X161.598 Y157.001 E.405
G1 X160.949 Y157.001 E.02428
G1 X169.255 Y165.307 E.43934
G1 X169.255 Y165.956 E.02428
G1 X160.299 Y157.001 E.47367
G1 X159.65 Y157.001 E.02428
G1 X169.255 Y166.605 E.50801
G1 X169.255 Y167.254 E.02428
G1 X159.001 Y157.001 E.54234
G1 X159.001 Y157.65 E.02428
G1 X168.605 Y167.255 E.50801
G1 X167.956 Y167.255 E.02428
G1 X159.001 Y158.299 E.47368
G1 X159.001 Y158.948 E.02428
G1 X167.307 Y167.255 E.43934
G1 X166.658 Y167.255 E.02428
G1 X159.001 Y159.598 E.40501
G1 X159.001 Y160.247 E.02428
G1 X166.009 Y167.255 E.37067
G1 X165.36 Y167.255 E.02428
G1 X159.001 Y160.896 E.33634
G1 X159.001 Y161.545 E.02428
G1 X164.711 Y167.255 E.30201
G1 X164.062 Y167.255 E.02428
G1 X159.001 Y162.194 E.26767
G1 X159.001 Y162.843 E.02428
G1 X163.413 Y167.255 E.23334
G1 X162.763 Y167.255 E.02428
G1 X159.001 Y163.492 E.199
G1 X159.001 Y164.141 E.02428
G1 X162.114 Y167.255 E.16467
G1 X161.465 Y167.255 E.02428
G1 X159.001 Y164.79 E.13034
G1 X159.001 Y165.44 E.02428
G1 X160.816 Y167.255 E.096
G1 X160.167 Y167.255 E.02428
G1 X159.001 Y166.089 E.06167
G1 X159.001 Y166.738 E.02428
G1 X159.724 Y167.46 E.03821
G1 X159.001 Y166.738 E-.38823
G1 X159.001 Y166.089 E-.24666
G1 X159.234 Y166.321 E-.12511
G1 E-.04 F2400
G1 X160.196 Y158.75 Z.6 F20000
G1 X169.643 Y84.357 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X169.643 Y95.387 E.41083
G1 X158.613 Y95.387 E.41083
G1 X158.613 Y84.357 E.41083
G1 X169.583 Y84.357 E.4086
G1 X170.1 Y83.9 F20000
G1 F2400
G1 X170.1 Y95.844 E.44488
G1 X158.156 Y95.844 E.44488
G1 X158.156 Y83.9 E.44488
G1 X170.04 Y83.9 E.44265
G1 X170.05 Y85.9 E-.76
G1 E-.04 F2400
G1 X168.532 Y84.54 Z.6 F20000
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X169.255 Y85.262 E.03821
M73 P6 R125
G1 X169.255 Y85.911 E.02428
G1 X168.089 Y84.745 E.06166
G1 X167.44 Y84.745 E.02428
G1 X169.255 Y86.56 E.096
G1 X169.255 Y87.209 E.02428
G1 X166.791 Y84.745 E.13033
G1 X166.141 Y84.745 E.02428
G1 X169.255 Y87.859 E.16467
G1 X169.255 Y88.508 E.02428
G1 X165.492 Y84.745 E.199
G1 X164.843 Y84.745 E.02428
G1 X169.255 Y89.157 E.23333
G1 X169.255 Y89.806 E.02428
G1 X164.194 Y84.745 E.26767
G1 X163.545 Y84.745 E.02428
G1 X169.255 Y90.455 E.302
G1 X169.255 Y91.104 E.02428
G1 X162.896 Y84.745 E.33634
G1 X162.247 Y84.745 E.02428
G1 X169.255 Y91.753 E.37067
G1 X169.255 Y92.402 E.02428
G1 X161.598 Y84.745 E.405
G1 X160.949 Y84.745 E.02428
G1 X169.255 Y93.051 E.43934
G1 X169.255 Y93.701 E.02428
G1 X160.299 Y84.745 E.47367
G1 X159.65 Y84.745 E.02428
G1 X169.255 Y94.35 E.50801
G1 X169.255 Y94.999 E.02428
G1 X159.001 Y84.745 E.54234
G1 X159.001 Y85.395 E.02428
G1 X168.605 Y94.999 E.50801
G1 X167.956 Y94.999 E.02428
G1 X159.001 Y86.044 E.47368
G1 X159.001 Y86.693 E.02428
G1 X167.307 Y94.999 E.43934
G1 X166.658 Y94.999 E.02428
G1 X159.001 Y87.342 E.40501
G1 X159.001 Y87.991 E.02428
G1 X166.009 Y94.999 E.37067
G1 X165.36 Y94.999 E.02428
G1 X159.001 Y88.64 E.33634
G1 X159.001 Y89.289 E.02428
G1 X164.711 Y94.999 E.30201
G1 X164.062 Y94.999 E.02428
G1 X159.001 Y89.938 E.26767
G1 X159.001 Y90.587 E.02428
G1 X163.413 Y94.999 E.23334
G1 X162.763 Y94.999 E.02428
G1 X159.001 Y91.237 E.199
G1 X159.001 Y91.886 E.02428
G1 X162.114 Y94.999 E.16467
G1 X161.465 Y94.999 E.02428
G1 X159.001 Y92.535 E.13034
G1 X159.001 Y93.184 E.02428
G1 X160.816 Y94.999 E.096
G1 X160.167 Y94.999 E.02428
G1 X159.001 Y93.833 E.06167
G1 X159.001 Y94.482 E.02428
G1 X159.724 Y95.205 E.03821
G1 X159.001 Y94.482 E-.38824
G1 X159.001 Y93.833 E-.24666
G1 X159.234 Y94.066 E-.1251
G1 E-.04 F2400
G1 X151.668 Y93.058 Z.6 F20000
G1 X86.357 Y84.357 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X97.387 Y84.357 E.41083
G1 X97.387 Y95.387 E.41083
G1 X86.357 Y95.387 E.41083
G1 X86.357 Y84.417 E.4086
G1 X85.9 Y83.9 F20000
G1 F2400
G1 X97.844 Y83.9 E.44488
G1 X97.844 Y95.844 E.44488
G1 X85.9 Y95.844 E.44488
G1 X85.9 Y83.96 E.44265
G1 X87.9 Y83.95 E-.76
G1 E-.04 F2400
G1 X95.514 Y84.486 Z.6 F20000
G1 X96.276 Y84.54 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X96.999 Y85.262 E.03821
G1 X96.999 Y85.911 E.02428
G1 X95.833 Y84.745 E.06166
G1 X95.184 Y84.745 E.02428
G1 X96.999 Y86.56 E.096
G1 X96.999 Y87.209 E.02428
G1 X94.535 Y84.745 E.13033
G1 X93.886 Y84.745 E.02428
G1 X96.999 Y87.859 E.16466
G1 X96.999 Y88.508 E.02428
M73 P6 R124
G1 X93.237 Y84.745 E.199
G1 X92.588 Y84.745 E.02428
G1 X96.999 Y89.157 E.23333
G1 X96.999 Y89.806 E.02428
G1 X91.938 Y84.745 E.26767
G1 X91.289 Y84.745 E.02428
G1 X96.999 Y90.455 E.302
G1 X96.999 Y91.104 E.02428
G1 X90.64 Y84.745 E.33634
G1 X89.991 Y84.745 E.02428
G1 X96.999 Y91.753 E.37067
G1 X96.999 Y92.402 E.02428
G1 X89.342 Y84.745 E.405
G1 X88.693 Y84.745 E.02428
G1 X96.999 Y93.051 E.43934
G1 X96.999 Y93.701 E.02428
G1 X88.044 Y84.745 E.47367
G1 X87.395 Y84.745 E.02428
G1 X96.999 Y94.35 E.50801
G1 X96.999 Y94.999 E.02428
G1 X86.745 Y84.745 E.54234
G1 X86.745 Y85.395 E.02428
G1 X96.35 Y94.999 E.50801
G1 X95.701 Y94.999 E.02428
G1 X86.745 Y86.044 E.47368
G1 X86.745 Y86.693 E.02428
G1 X95.052 Y94.999 E.43934
G1 X94.402 Y94.999 E.02428
G1 X86.745 Y87.342 E.40501
G1 X86.745 Y87.991 E.02428
G1 X93.753 Y94.999 E.37067
G1 X93.104 Y94.999 E.02428
G1 X86.745 Y88.64 E.33634
G1 X86.745 Y89.289 E.02428
G1 X92.455 Y94.999 E.30201
G1 X91.806 Y94.999 E.02428
G1 X86.745 Y89.938 E.26767
G1 X86.745 Y90.587 E.02428
G1 X91.157 Y94.999 E.23334
G1 X90.508 Y94.999 E.02428
G1 X86.745 Y91.237 E.199
G1 X86.745 Y91.886 E.02428
G1 X89.859 Y94.999 E.16467
G1 X89.21 Y94.999 E.02428
G1 X86.745 Y92.535 E.13034
G1 X86.745 Y93.184 E.02428
G1 X88.56 Y94.999 E.096
G1 X87.911 Y94.999 E.02428
G1 X86.745 Y93.833 E.06167
G1 X86.745 Y94.482 E.02428
G1 X87.468 Y95.204 E.03821
; CHANGE_LAYER
G1 F2400
G1 X86.745 Y94.482 E-.38823
G1 X86.745 Y93.833 E-.24666
G1 X86.978 Y94.066 E-.12511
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
G1 X86.102 Y167.898
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X86.102 Y156.358 E.38281
G1 X97.642 Y156.358 E.38281
G1 X97.642 Y167.898 E.38281
G1 X86.162 Y167.898 E.38082
G1 X85.71 Y168.29 F20000
G1 F2400
G1 X85.71 Y155.966 E.37869
G1 X98.034 Y155.966 E.37869
G1 X98.034 Y168.29 E.37869
G1 X85.77 Y168.29 E.37685
G1 X85.76 Y166.29 E-.76
G1 E-.04 F2400
G1 X93.327 Y167.288 Z.8 F20000
G1 X96.713 Y167.734 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X97.309 Y167.138 E.02603
G1 X97.309 Y166.602 E.01654
G1 X96.347 Y167.565 E.04201
G1 X95.811 Y167.565 E.01654
G1 X97.309 Y166.067 E.0654
G1 X97.309 Y165.531 E.01654
G1 X95.275 Y167.565 E.08879
G1 X94.739 Y167.565 E.01654
G1 X97.309 Y164.995 E.11218
G1 X97.309 Y164.459 E.01654
G1 X94.204 Y167.565 E.13557
G1 X93.668 Y167.565 E.01654
G1 X97.309 Y163.924 E.15896
G1 X97.309 Y163.388 E.01654
G1 X93.132 Y167.565 E.18235
G1 X92.596 Y167.565 E.01654
G1 X97.309 Y162.852 E.20574
G1 X97.309 Y162.316 E.01654
G1 X92.061 Y167.565 E.22912
G1 X91.525 Y167.565 E.01654
G1 X97.309 Y161.781 E.25251
G1 X97.309 Y161.245 E.01654
G1 X90.989 Y167.565 E.2759
G1 X90.453 Y167.565 E.01654
G1 X97.309 Y160.709 E.29929
G1 X97.309 Y160.173 E.01654
G1 X89.918 Y167.565 E.32268
G1 X89.382 Y167.565 E.01654
G1 X97.309 Y159.638 E.34607
G1 X97.309 Y159.102 E.01654
G1 X88.846 Y167.565 E.36946
G1 X88.311 Y167.565 E.01654
G1 X97.309 Y158.566 E.39285
G1 X97.309 Y158.03 E.01654
G1 X87.775 Y167.565 E.41624
G1 X87.239 Y167.565 E.01654
G1 X97.309 Y157.495 E.43962
G1 X97.309 Y156.959 E.01654
G1 X86.703 Y167.565 E.46301
G1 X86.435 Y167.565 E.00827
G1 X86.435 Y167.297 E.00826
G1 X97.041 Y156.691 E.46303
G1 X96.506 Y156.691 E.01654
G1 X86.435 Y166.761 E.43964
G1 X86.435 Y166.226 E.01654
G1 X95.97 Y156.691 E.41625
G1 X95.434 Y156.691 E.01654
G1 X86.435 Y165.69 E.39286
G1 X86.435 Y165.154 E.01654
G1 X94.898 Y156.691 E.36947
G1 X94.363 Y156.691 E.01654
G1 X86.435 Y164.618 E.34608
G1 X86.435 Y164.083 E.01654
G1 X93.827 Y156.691 E.3227
G1 X93.291 Y156.691 E.01654
G1 X86.435 Y163.547 E.29931
G1 X86.435 Y163.011 E.01654
G1 X92.755 Y156.691 E.27592
G1 X92.22 Y156.691 E.01654
G1 X86.435 Y162.475 E.25253
G1 X86.435 Y161.94 E.01654
G1 X91.684 Y156.691 E.22914
G1 X91.148 Y156.691 E.01654
G1 X86.435 Y161.404 E.20575
G1 X86.435 Y160.868 E.01654
G1 X90.612 Y156.691 E.18236
G1 X90.077 Y156.691 E.01654
G1 X86.435 Y160.332 E.15897
G1 X86.435 Y159.797 E.01654
G1 X89.541 Y156.691 E.13558
G1 X89.005 Y156.691 E.01654
G1 X86.435 Y159.261 E.1122
G1 X86.435 Y158.725 E.01654
G1 X88.469 Y156.691 E.08881
G1 X87.934 Y156.691 E.01654
G1 X86.435 Y158.189 E.06542
G1 X86.435 Y157.654 E.01654
G1 X87.398 Y156.691 E.04203
G1 X86.862 Y156.691 E.01654
G1 X86.266 Y157.288 E.02605
G1 X86.862 Y156.691 E-.32065
G1 X87.398 Y156.691 E-.20358
G1 X86.959 Y157.13 E-.23577
G1 E-.04 F2400
G1 X94.528 Y158.112 Z.8 F20000
G1 X169.898 Y167.898 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X158.358 Y167.898 E.38281
G1 X158.358 Y156.358 E.38281
G1 X169.898 Y156.358 E.38281
G1 X169.898 Y167.838 E.38082
G1 X170.29 Y168.29 F20000
G1 F2400
G1 X157.966 Y168.29 E.37869
G1 X157.966 Y155.966 E.37869
G1 X170.29 Y155.966 E.37869
G1 X170.29 Y168.23 E.37685
G1 X168.29 Y168.24 E-.76
G1 E-.04 F2400
G1 X168.968 Y167.734 Z.8 F20000
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X169.565 Y167.138 E.02603
G1 X169.565 Y166.602 E.01654
G1 X168.602 Y167.565 E.04201
G1 X168.067 Y167.565 E.01654
G1 X169.565 Y166.067 E.0654
G1 X169.565 Y165.531 E.01654
G1 X167.531 Y167.565 E.08879
G1 X166.995 Y167.565 E.01654
G1 X169.565 Y164.995 E.11218
G1 X169.565 Y164.459 E.01654
G1 X166.459 Y167.565 E.13557
G1 X165.924 Y167.565 E.01654
G1 X169.565 Y163.924 E.15896
G1 X169.565 Y163.388 E.01654
G1 X165.388 Y167.565 E.18235
G1 X164.852 Y167.565 E.01654
G1 X169.565 Y162.852 E.20574
G1 X169.565 Y162.316 E.01654
G1 X164.316 Y167.565 E.22912
G1 X163.781 Y167.565 E.01654
G1 X169.565 Y161.781 E.25251
G1 X169.565 Y161.245 E.01654
G1 X163.245 Y167.565 E.2759
G1 X162.709 Y167.565 E.01654
G1 X169.565 Y160.709 E.29929
G1 X169.565 Y160.173 E.01654
G1 X162.173 Y167.565 E.32268
G1 X161.638 Y167.565 E.01654
G1 X169.565 Y159.638 E.34607
G1 X169.565 Y159.102 E.01654
G1 X161.102 Y167.565 E.36946
G1 X160.566 Y167.565 E.01654
G1 X169.565 Y158.566 E.39285
G1 X169.565 Y158.03 E.01654
G1 X160.03 Y167.565 E.41624
G1 X159.495 Y167.565 E.01654
G1 X169.565 Y157.495 E.43962
G1 X169.565 Y156.959 E.01654
G1 X158.959 Y167.565 E.46301
G1 X158.691 Y167.565 E.00827
G1 X158.691 Y167.297 E.00826
G1 X169.297 Y156.691 E.46303
G1 X168.761 Y156.691 E.01654
G1 X158.691 Y166.761 E.43964
G1 X158.691 Y166.226 E.01654
G1 X168.226 Y156.691 E.41625
G1 X167.69 Y156.691 E.01654
G1 X158.691 Y165.69 E.39286
G1 X158.691 Y165.154 E.01654
G1 X167.154 Y156.691 E.36947
G1 X166.618 Y156.691 E.01654
G1 X158.691 Y164.618 E.34608
G1 X158.691 Y164.083 E.01654
G1 X166.083 Y156.691 E.3227
G1 X165.547 Y156.691 E.01654
G1 X158.691 Y163.547 E.29931
G1 X158.691 Y163.011 E.01654
G1 X165.011 Y156.691 E.27592
G1 X164.475 Y156.691 E.01654
G1 X158.691 Y162.475 E.25253
G1 X158.691 Y161.94 E.01654
G1 X163.94 Y156.691 E.22914
G1 X163.404 Y156.691 E.01654
G1 X158.691 Y161.404 E.20575
G1 X158.691 Y160.868 E.01654
G1 X162.868 Y156.691 E.18236
G1 X162.332 Y156.691 E.01654
G1 X158.691 Y160.332 E.15897
G1 X158.691 Y159.797 E.01654
G1 X161.797 Y156.691 E.13559
G1 X161.261 Y156.691 E.01654
G1 X158.691 Y159.261 E.1122
G1 X158.691 Y158.725 E.01654
G1 X160.725 Y156.691 E.08881
G1 X160.189 Y156.691 E.01654
G1 X158.691 Y158.189 E.06542
G1 X158.691 Y157.654 E.01654
G1 X159.654 Y156.691 E.04203
G1 X159.118 Y156.691 E.01654
G1 X158.521 Y157.288 E.02605
G1 X159.118 Y156.691 E-.32065
G1 X159.654 Y156.691 E-.20359
G1 X159.215 Y157.13 E-.23576
G1 E-.04 F2400
G1 X160.32 Y149.578 Z.8 F20000
G1 X169.898 Y84.102 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X169.898 Y95.642 E.38281
G1 X158.358 Y95.642 E.38281
G1 X158.358 Y84.102 E.38281
G1 X169.838 Y84.102 E.38082
G1 X170.29 Y83.71 F20000
G1 F2400
G1 X170.29 Y96.034 E.37869
G1 X157.966 Y96.034 E.37869
G1 X157.966 Y83.71 E.37869
G1 X170.23 Y83.71 E.37685
G1 X170.24 Y85.71 E-.76
G1 E-.04 F2400
G1 X162.62 Y85.269 Z.8 F20000
G1 X158.521 Y85.032 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X159.118 Y84.435 E.02605
G1 X159.654 Y84.435 E.01654
G1 X158.691 Y85.398 E.04203
G1 X158.691 Y85.934 E.01654
G1 X160.189 Y84.435 E.06542
G1 X160.725 Y84.435 E.01654
G1 X158.691 Y86.469 E.08881
G1 X158.691 Y87.005 E.01654
G1 X161.261 Y84.435 E.1122
G1 X161.797 Y84.435 E.01654
G1 X158.691 Y87.541 E.13558
G1 X158.691 Y88.077 E.01654
G1 X162.332 Y84.435 E.15897
G1 X162.868 Y84.435 E.01654
G1 X158.691 Y88.612 E.18236
G1 X158.691 Y89.148 E.01654
G1 X163.404 Y84.435 E.20575
G1 X163.94 Y84.435 E.01654
G1 X158.691 Y89.684 E.22914
G1 X158.691 Y90.22 E.01654
G1 X164.475 Y84.435 E.25253
G1 X165.011 Y84.435 E.01654
G1 X158.691 Y90.755 E.27592
G1 X158.691 Y91.291 E.01654
G1 X165.547 Y84.435 E.29931
G1 X166.083 Y84.435 E.01654
G1 X158.691 Y91.827 E.3227
G1 X158.691 Y92.363 E.01654
G1 X166.618 Y84.435 E.34608
G1 X167.154 Y84.435 E.01654
G1 X158.691 Y92.898 E.36947
G1 X158.691 Y93.434 E.01654
G1 X167.69 Y84.435 E.39286
G1 X168.226 Y84.435 E.01654
G1 X158.691 Y93.97 E.41625
G1 X158.691 Y94.506 E.01654
G1 X168.761 Y84.435 E.43964
G1 X169.297 Y84.435 E.01654
G1 X158.691 Y95.041 E.46303
G1 X158.691 Y95.309 E.00826
G1 X158.959 Y95.309 E.00827
G1 X169.565 Y84.703 E.46301
G1 X169.565 Y85.239 E.01654
G1 X159.495 Y95.309 E.43962
G1 X160.03 Y95.309 E.01654
G1 X169.565 Y85.775 E.41624
G1 X169.565 Y86.311 E.01654
G1 X160.566 Y95.309 E.39285
G1 X161.102 Y95.309 E.01654
G1 X169.565 Y86.846 E.36946
G1 X169.565 Y87.382 E.01654
G1 X161.638 Y95.309 E.34607
G1 X162.173 Y95.309 E.01654
G1 X169.565 Y87.918 E.32268
G1 X169.565 Y88.453 E.01654
G1 X162.709 Y95.309 E.29929
G1 X163.245 Y95.309 E.01654
G1 X169.565 Y88.989 E.2759
G1 X169.565 Y89.525 E.01654
G1 X163.781 Y95.309 E.25251
G1 X164.316 Y95.309 E.01654
G1 X169.565 Y90.061 E.22912
G1 X169.565 Y90.596 E.01654
G1 X164.852 Y95.309 E.20574
G1 X165.388 Y95.309 E.01654
G1 X169.565 Y91.132 E.18235
G1 X169.565 Y91.668 E.01654
G1 X165.924 Y95.309 E.15896
G1 X166.459 Y95.309 E.01654
G1 X169.565 Y92.204 E.13557
G1 X169.565 Y92.739 E.01654
G1 X166.995 Y95.309 E.11218
G1 X167.531 Y95.309 E.01654
G1 X169.565 Y93.275 E.08879
G1 X169.565 Y93.811 E.01654
G1 X168.067 Y95.309 E.0654
G1 X168.602 Y95.309 E.01654
G1 X169.565 Y94.347 E.04201
G1 X169.565 Y94.882 E.01654
G1 X168.968 Y95.479 E.02603
G1 X169.565 Y94.882 E-.32045
G1 X169.565 Y94.347 E-.20359
G1 X169.126 Y94.786 E-.23596
G1 E-.04 F2400
G1 X161.556 Y93.812 Z.8 F20000
G1 X86.102 Y84.102 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X97.642 Y84.102 E.38281
G1 X97.642 Y95.642 E.38281
G1 X86.102 Y95.642 E.38281
G1 X86.102 Y84.162 E.38082
G1 X85.71 Y83.71 F20000
G1 F2400
G1 X98.034 Y83.71 E.37869
G1 X98.034 Y96.034 E.37869
G1 X85.71 Y96.034 E.37869
G1 X85.71 Y83.77 E.37685
G1 X87.71 Y83.76 E-.76
G1 E-.04 F2400
G1 X86.266 Y85.032 Z.8 F20000
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X86.862 Y84.435 E.02605
G1 X87.398 Y84.435 E.01654
G1 X86.435 Y85.398 E.04203
G1 X86.435 Y85.934 E.01654
G1 X87.934 Y84.435 E.06542
G1 X88.469 Y84.435 E.01654
G1 X86.435 Y86.469 E.08881
G1 X86.435 Y87.005 E.01654
G1 X89.005 Y84.435 E.1122
G1 X89.541 Y84.435 E.01654
G1 X86.435 Y87.541 E.13559
G1 X86.435 Y88.077 E.01654
G1 X90.077 Y84.435 E.15897
G1 X90.612 Y84.435 E.01654
G1 X86.435 Y88.612 E.18236
G1 X86.435 Y89.148 E.01654
G1 X91.148 Y84.435 E.20575
G1 X91.684 Y84.435 E.01654
G1 X86.435 Y89.684 E.22914
G1 X86.435 Y90.22 E.01654
G1 X92.22 Y84.435 E.25253
G1 X92.755 Y84.435 E.01654
G1 X86.435 Y90.755 E.27592
G1 X86.435 Y91.291 E.01654
G1 X93.291 Y84.435 E.29931
G1 X93.827 Y84.435 E.01654
G1 X86.435 Y91.827 E.3227
G1 X86.435 Y92.363 E.01654
G1 X94.363 Y84.435 E.34608
G1 X94.898 Y84.435 E.01654
G1 X86.435 Y92.898 E.36947
G1 X86.435 Y93.434 E.01654
G1 X95.434 Y84.435 E.39286
G1 X95.97 Y84.435 E.01654
G1 X86.435 Y93.97 E.41625
G1 X86.435 Y94.506 E.01654
G1 X96.506 Y84.435 E.43964
G1 X97.041 Y84.435 E.01654
G1 X86.435 Y95.041 E.46303
G1 X86.435 Y95.309 E.00826
G1 X86.703 Y95.309 E.00827
G1 X97.309 Y84.703 E.46301
G1 X97.309 Y85.239 E.01654
G1 X87.239 Y95.309 E.43962
G1 X87.775 Y95.309 E.01654
G1 X97.309 Y85.775 E.41623
G1 X97.309 Y86.311 E.01654
G1 X88.311 Y95.309 E.39285
G1 X88.846 Y95.309 E.01654
G1 X97.309 Y86.846 E.36946
G1 X97.309 Y87.382 E.01654
G1 X89.382 Y95.309 E.34607
G1 X89.918 Y95.309 E.01654
G1 X97.309 Y87.918 E.32268
G1 X97.309 Y88.454 E.01654
G1 X90.453 Y95.309 E.29929
G1 X90.989 Y95.309 E.01654
G1 X97.309 Y88.989 E.2759
G1 X97.309 Y89.525 E.01654
G1 X91.525 Y95.309 E.25251
G1 X92.061 Y95.309 E.01654
G1 X97.309 Y90.061 E.22912
G1 X97.309 Y90.596 E.01654
G1 X92.596 Y95.309 E.20574
G1 X93.132 Y95.309 E.01654
G1 X97.309 Y91.132 E.18235
G1 X97.309 Y91.668 E.01654
G1 X93.668 Y95.309 E.15896
G1 X94.204 Y95.309 E.01654
G1 X97.309 Y92.204 E.13557
G1 X97.309 Y92.739 E.01654
G1 X94.739 Y95.309 E.11218
G1 X95.275 Y95.309 E.01654
G1 X97.309 Y93.275 E.08879
G1 X97.309 Y93.811 E.01654
G1 X95.811 Y95.309 E.0654
G1 X96.347 Y95.309 E.01654
G1 X97.309 Y94.347 E.04201
G1 X97.309 Y94.882 E.01654
G1 X96.713 Y95.479 E.02603
; CHANGE_LAYER
G1 F2400
G1 X97.309 Y94.882 E-.32045
G1 X97.309 Y94.347 E-.20359
G1 X96.87 Y94.786 E-.23596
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
G1 X86.102 Y167.898
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X86.102 Y156.358 E.38281
G1 X97.642 Y156.358 E.38281
G1 X97.642 Y167.898 E.38281
G1 X86.162 Y167.898 E.38082
G1 X85.71 Y168.29 F20000
G1 F2400
G1 X85.71 Y155.966 E.37869
G1 X98.034 Y155.966 E.37869
G1 X98.034 Y168.29 E.37869
G1 X85.77 Y168.29 E.37685
G1 X85.76 Y166.29 E-.76
G1 E-.04 F2400
G1 X87.032 Y167.734 Z1 F20000
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X86.435 Y167.138 E.02605
G1 X86.435 Y166.602 E.01654
G1 X87.398 Y167.565 E.04203
G1 X87.934 Y167.565 E.01654
G1 X86.435 Y166.066 E.06542
G1 X86.435 Y165.531 E.01654
G1 X88.469 Y167.565 E.08881
G1 X89.005 Y167.565 E.01654
G1 X86.435 Y164.995 E.1122
G1 X86.435 Y164.459 E.01654
G1 X89.541 Y167.565 E.13559
G1 X90.077 Y167.565 E.01654
G1 X86.435 Y163.923 E.15897
G1 X86.435 Y163.388 E.01654
G1 X90.612 Y167.565 E.18236
G1 X91.148 Y167.565 E.01654
G1 X86.435 Y162.852 E.20575
G1 X86.435 Y162.316 E.01654
G1 X91.684 Y167.565 E.22914
G1 X92.22 Y167.565 E.01654
G1 X86.435 Y161.78 E.25253
G1 X86.435 Y161.245 E.01654
G1 X92.755 Y167.565 E.27592
G1 X93.291 Y167.565 E.01654
G1 X86.435 Y160.709 E.29931
G1 X86.435 Y160.173 E.01654
G1 X93.827 Y167.565 E.3227
G1 X94.363 Y167.565 E.01654
G1 X86.435 Y159.637 E.34608
G1 X86.435 Y159.102 E.01654
G1 X94.898 Y167.565 E.36947
G1 X95.434 Y167.565 E.01654
G1 X86.435 Y158.566 E.39286
G1 X86.435 Y158.03 E.01654
G1 X95.97 Y167.565 E.41625
G1 X96.506 Y167.565 E.01654
G1 X86.435 Y157.494 E.43964
G1 X86.435 Y156.959 E.01654
G1 X97.041 Y167.565 E.46303
G1 X97.309 Y167.565 E.00826
G1 X97.309 Y167.297 E.00827
G1 X86.703 Y156.691 E.46301
G1 X87.239 Y156.691 E.01654
G1 X97.309 Y166.761 E.43962
G1 X97.309 Y166.225 E.01654
G1 X87.775 Y156.691 E.41624
G1 X88.311 Y156.691 E.01654
G1 X97.309 Y165.689 E.39285
G1 X97.309 Y165.154 E.01654
G1 X88.846 Y156.691 E.36946
G1 X89.382 Y156.691 E.01654
G1 X97.309 Y164.618 E.34607
G1 X97.309 Y164.082 E.01654
G1 X89.918 Y156.691 E.32268
G1 X90.454 Y156.691 E.01654
G1 X97.309 Y163.546 E.29929
G1 X97.309 Y163.011 E.01654
G1 X90.989 Y156.691 E.2759
G1 X91.525 Y156.691 E.01654
G1 X97.309 Y162.475 E.25251
G1 X97.309 Y161.939 E.01654
G1 X92.061 Y156.691 E.22912
G1 X92.596 Y156.691 E.01654
G1 X97.309 Y161.404 E.20574
G1 X97.309 Y160.868 E.01654
M73 P6 R123
G1 X93.132 Y156.691 E.18235
G1 X93.668 Y156.691 E.01654
G1 X97.309 Y160.332 E.15896
G1 X97.309 Y159.796 E.01654
G1 X94.204 Y156.691 E.13557
G1 X94.739 Y156.691 E.01654
G1 X97.309 Y159.261 E.11218
G1 X97.309 Y158.725 E.01654
G1 X95.275 Y156.691 E.08879
G1 X95.811 Y156.691 E.01654
G1 X97.309 Y158.189 E.0654
G1 X97.309 Y157.653 E.01654
G1 X96.347 Y156.691 E.04201
G1 X96.882 Y156.691 E.01654
G1 X97.479 Y157.287 E.02603
G1 X96.882 Y156.691 E-.32045
G1 X96.347 Y156.691 E-.20359
G1 X96.786 Y157.13 E-.23596
G1 E-.04 F2400
G1 X104.337 Y158.242 Z1 F20000
G1 X169.898 Y167.898 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X158.358 Y167.898 E.38281
G1 X158.358 Y156.358 E.38281
G1 X169.898 Y156.358 E.38281
G1 X169.898 Y167.838 E.38082
G1 X170.29 Y168.29 F20000
G1 F2400
G1 X157.966 Y168.29 E.37869
G1 X157.966 Y155.966 E.37869
G1 X170.29 Y155.966 E.37869
G1 X170.29 Y168.23 E.37685
G1 X168.29 Y168.24 E-.76
G1 E-.04 F2400
G1 X169.288 Y160.673 Z1 F20000
G1 X169.734 Y157.287 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X169.138 Y156.691 E.02603
G1 X168.602 Y156.691 E.01654
G1 X169.565 Y157.653 E.04201
G1 X169.565 Y158.189 E.01654
G1 X168.067 Y156.691 E.0654
G1 X167.531 Y156.691 E.01654
G1 X169.565 Y158.725 E.08879
G1 X169.565 Y159.261 E.01654
G1 X166.995 Y156.691 E.11218
G1 X166.459 Y156.691 E.01654
G1 X169.565 Y159.796 E.13557
G1 X169.565 Y160.332 E.01654
G1 X165.924 Y156.691 E.15896
G1 X165.388 Y156.691 E.01654
G1 X169.565 Y160.868 E.18235
G1 X169.565 Y161.404 E.01654
G1 X164.852 Y156.691 E.20574
G1 X164.316 Y156.691 E.01654
G1 X169.565 Y161.939 E.22912
G1 X169.565 Y162.475 E.01654
G1 X163.781 Y156.691 E.25251
G1 X163.245 Y156.691 E.01654
G1 X169.565 Y163.011 E.2759
G1 X169.565 Y163.547 E.01654
G1 X162.709 Y156.691 E.29929
G1 X162.173 Y156.691 E.01654
G1 X169.565 Y164.082 E.32268
G1 X169.565 Y164.618 E.01654
G1 X161.638 Y156.691 E.34607
G1 X161.102 Y156.691 E.01654
G1 X169.565 Y165.154 E.36946
G1 X169.565 Y165.689 E.01654
G1 X160.566 Y156.691 E.39285
G1 X160.03 Y156.691 E.01654
G1 X169.565 Y166.225 E.41624
G1 X169.565 Y166.761 E.01654
G1 X159.495 Y156.691 E.43962
G1 X158.959 Y156.691 E.01654
G1 X169.565 Y167.297 E.46301
G1 X169.565 Y167.565 E.00827
M73 P7 R123
G1 X169.297 Y167.565 E.00826
G1 X158.691 Y156.959 E.46303
G1 X158.691 Y157.494 E.01654
G1 X168.761 Y167.565 E.43964
G1 X168.226 Y167.565 E.01654
G1 X158.691 Y158.03 E.41625
G1 X158.691 Y158.566 E.01654
G1 X167.69 Y167.565 E.39286
G1 X167.154 Y167.565 E.01654
G1 X158.691 Y159.102 E.36947
G1 X158.691 Y159.637 E.01654
G1 X166.618 Y167.565 E.34608
G1 X166.083 Y167.565 E.01654
G1 X158.691 Y160.173 E.3227
G1 X158.691 Y160.709 E.01654
G1 X165.547 Y167.565 E.29931
G1 X165.011 Y167.565 E.01654
G1 X158.691 Y161.245 E.27592
G1 X158.691 Y161.78 E.01654
G1 X164.475 Y167.565 E.25253
G1 X163.94 Y167.565 E.01654
G1 X158.691 Y162.316 E.22914
G1 X158.691 Y162.852 E.01654
G1 X163.404 Y167.565 E.20575
G1 X162.868 Y167.565 E.01654
G1 X158.691 Y163.388 E.18236
G1 X158.691 Y163.923 E.01654
G1 X162.332 Y167.565 E.15897
G1 X161.797 Y167.565 E.01654
G1 X158.691 Y164.459 E.13558
G1 X158.691 Y164.995 E.01654
G1 X161.261 Y167.565 E.1122
G1 X160.725 Y167.565 E.01654
G1 X158.691 Y165.531 E.08881
G1 X158.691 Y166.066 E.01654
G1 X160.189 Y167.565 E.06542
G1 X159.654 Y167.565 E.01654
G1 X158.691 Y166.602 E.04203
G1 X158.691 Y167.138 E.01654
G1 X159.288 Y167.734 E.02605
G1 X158.691 Y167.138 E-.32065
G1 X158.691 Y166.602 E-.20358
G1 X159.13 Y167.041 E-.23577
G1 E-.04 F2400
G1 X160.112 Y159.472 Z1 F20000
G1 X169.898 Y84.102 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X169.898 Y95.642 E.38281
G1 X158.358 Y95.642 E.38281
G1 X158.358 Y84.102 E.38281
G1 X169.838 Y84.102 E.38082
G1 X170.29 Y83.71 F20000
G1 F2400
G1 X170.29 Y96.034 E.37869
G1 X157.966 Y96.034 E.37869
G1 X157.966 Y83.71 E.37869
G1 X170.23 Y83.71 E.37685
G1 X170.24 Y85.71 E-.76
G1 E-.04 F2400
G1 X169.734 Y85.032 Z1 F20000
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X169.138 Y84.435 E.02603
G1 X168.602 Y84.435 E.01654
G1 X169.565 Y85.398 E.04201
G1 X169.565 Y85.933 E.01654
G1 X168.067 Y84.435 E.0654
G1 X167.531 Y84.435 E.01654
G1 X169.565 Y86.469 E.08879
G1 X169.565 Y87.005 E.01654
G1 X166.995 Y84.435 E.11218
G1 X166.459 Y84.435 E.01654
G1 X169.565 Y87.541 E.13557
G1 X169.565 Y88.076 E.01654
G1 X165.924 Y84.435 E.15896
G1 X165.388 Y84.435 E.01654
G1 X169.565 Y88.612 E.18235
G1 X169.565 Y89.148 E.01654
G1 X164.852 Y84.435 E.20574
G1 X164.316 Y84.435 E.01654
G1 X169.565 Y89.684 E.22912
G1 X169.565 Y90.219 E.01654
G1 X163.781 Y84.435 E.25251
G1 X163.245 Y84.435 E.01654
G1 X169.565 Y90.755 E.2759
G1 X169.565 Y91.291 E.01654
G1 X162.709 Y84.435 E.29929
G1 X162.173 Y84.435 E.01654
G1 X169.565 Y91.827 E.32268
G1 X169.565 Y92.362 E.01654
G1 X161.638 Y84.435 E.34607
G1 X161.102 Y84.435 E.01654
G1 X169.565 Y92.898 E.36946
G1 X169.565 Y93.434 E.01654
G1 X160.566 Y84.435 E.39285
G1 X160.03 Y84.435 E.01654
G1 X169.565 Y93.97 E.41624
G1 X169.565 Y94.505 E.01654
G1 X159.495 Y84.435 E.43962
G1 X158.959 Y84.435 E.01654
G1 X169.565 Y95.041 E.46301
G1 X169.565 Y95.309 E.00827
G1 X169.297 Y95.309 E.00826
G1 X158.691 Y84.703 E.46303
G1 X158.691 Y85.239 E.01654
G1 X168.761 Y95.309 E.43964
G1 X168.226 Y95.309 E.01654
G1 X158.691 Y85.774 E.41625
G1 X158.691 Y86.31 E.01654
G1 X167.69 Y95.309 E.39286
G1 X167.154 Y95.309 E.01654
G1 X158.691 Y86.846 E.36947
G1 X158.691 Y87.382 E.01654
G1 X166.618 Y95.309 E.34608
G1 X166.083 Y95.309 E.01654
G1 X158.691 Y87.917 E.3227
G1 X158.691 Y88.453 E.01654
G1 X165.547 Y95.309 E.29931
G1 X165.011 Y95.309 E.01654
G1 X158.691 Y88.989 E.27592
G1 X158.691 Y89.525 E.01654
G1 X164.475 Y95.309 E.25253
G1 X163.94 Y95.309 E.01654
G1 X158.691 Y90.06 E.22914
G1 X158.691 Y90.596 E.01654
G1 X163.404 Y95.309 E.20575
G1 X162.868 Y95.309 E.01654
G1 X158.691 Y91.132 E.18236
G1 X158.691 Y91.668 E.01654
G1 X162.332 Y95.309 E.15897
G1 X161.797 Y95.309 E.01654
G1 X158.691 Y92.203 E.13559
G1 X158.691 Y92.739 E.01654
G1 X161.261 Y95.309 E.1122
G1 X160.725 Y95.309 E.01654
G1 X158.691 Y93.275 E.08881
G1 X158.691 Y93.811 E.01654
G1 X160.189 Y95.309 E.06542
G1 X159.654 Y95.309 E.01654
G1 X158.691 Y94.346 E.04203
G1 X158.691 Y94.882 E.01654
G1 X159.288 Y95.479 E.02605
G1 X158.691 Y94.882 E-.32065
G1 X158.691 Y94.346 E-.20359
G1 X159.13 Y94.785 E-.23577
G1 E-.04 F2400
G1 X151.578 Y93.68 Z1 F20000
G1 X86.102 Y84.102 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X97.642 Y84.102 E.38281
G1 X97.642 Y95.642 E.38281
G1 X86.102 Y95.642 E.38281
G1 X86.102 Y84.162 E.38082
G1 X85.71 Y83.71 F20000
G1 F2400
G1 X98.034 Y83.71 E.37869
G1 X98.034 Y96.034 E.37869
G1 X85.71 Y96.034 E.37869
G1 X85.71 Y83.77 E.37685
G1 X87.71 Y83.76 E-.76
G1 E-.04 F2400
G1 X87.269 Y91.38 Z1 F20000
G1 X87.032 Y95.479 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X86.435 Y94.882 E.02605
G1 X86.435 Y94.346 E.01654
G1 X87.398 Y95.309 E.04203
G1 X87.934 Y95.309 E.01654
G1 X86.435 Y93.811 E.06542
G1 X86.435 Y93.275 E.01654
G1 X88.469 Y95.309 E.08881
G1 X89.005 Y95.309 E.01654
G1 X86.435 Y92.739 E.1122
G1 X86.435 Y92.203 E.01654
G1 X89.541 Y95.309 E.13558
G1 X90.077 Y95.309 E.01654
G1 X86.435 Y91.668 E.15897
G1 X86.435 Y91.132 E.01654
G1 X90.612 Y95.309 E.18236
G1 X91.148 Y95.309 E.01654
G1 X86.435 Y90.596 E.20575
G1 X86.435 Y90.06 E.01654
G1 X91.684 Y95.309 E.22914
G1 X92.22 Y95.309 E.01654
G1 X86.435 Y89.525 E.25253
G1 X86.435 Y88.989 E.01654
G1 X92.755 Y95.309 E.27592
G1 X93.291 Y95.309 E.01654
G1 X86.435 Y88.453 E.29931
G1 X86.435 Y87.917 E.01654
G1 X93.827 Y95.309 E.3227
G1 X94.363 Y95.309 E.01654
G1 X86.435 Y87.382 E.34608
G1 X86.435 Y86.846 E.01654
G1 X94.898 Y95.309 E.36947
G1 X95.434 Y95.309 E.01654
G1 X86.435 Y86.31 E.39286
G1 X86.435 Y85.774 E.01654
G1 X95.97 Y95.309 E.41625
G1 X96.506 Y95.309 E.01654
G1 X86.435 Y85.239 E.43964
G1 X86.435 Y84.703 E.01654
G1 X97.041 Y95.309 E.46303
G1 X97.309 Y95.309 E.00826
G1 X97.309 Y95.041 E.00827
G1 X86.703 Y84.435 E.46301
G1 X87.239 Y84.435 E.01654
G1 X97.309 Y94.505 E.43962
G1 X97.309 Y93.97 E.01654
G1 X87.775 Y84.435 E.41624
G1 X88.311 Y84.435 E.01654
G1 X97.309 Y93.434 E.39285
G1 X97.309 Y92.898 E.01654
G1 X88.846 Y84.435 E.36946
G1 X89.382 Y84.435 E.01654
G1 X97.309 Y92.362 E.34607
G1 X97.309 Y91.827 E.01654
G1 X89.918 Y84.435 E.32268
G1 X90.453 Y84.435 E.01654
G1 X97.309 Y91.291 E.29929
G1 X97.309 Y90.755 E.01654
G1 X90.989 Y84.435 E.2759
G1 X91.525 Y84.435 E.01654
G1 X97.309 Y90.219 E.25251
G1 X97.309 Y89.684 E.01654
G1 X92.061 Y84.435 E.22912
G1 X92.596 Y84.435 E.01654
G1 X97.309 Y89.148 E.20574
G1 X97.309 Y88.612 E.01654
G1 X93.132 Y84.435 E.18235
G1 X93.668 Y84.435 E.01654
G1 X97.309 Y88.076 E.15896
G1 X97.309 Y87.541 E.01654
G1 X94.204 Y84.435 E.13557
G1 X94.739 Y84.435 E.01654
G1 X97.309 Y87.005 E.11218
G1 X97.309 Y86.469 E.01654
G1 X95.275 Y84.435 E.08879
G1 X95.811 Y84.435 E.01654
G1 X97.309 Y85.933 E.0654
G1 X97.309 Y85.398 E.01654
G1 X96.347 Y84.435 E.04201
G1 X96.882 Y84.435 E.01654
G1 X97.479 Y85.032 E.02603
; CHANGE_LAYER
; LAYER_HEIGHT: 0.200000
; LINE_WIDTH: 0.379500
G1 X85.709999 Y83.709999 Z1.000000 F20000.000000 E-.8
; Layers: 24
M106 S255
M106 P2 S178
M106 P3 S150
G0 X85.709999 Y168.289993 Z0.800000 F2400.000000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z0.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z0.80000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z0.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z0.80000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z0.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 25
G0 X85.71000 Y168.28999 Z1.20000 F20000.00000
G0 X170.28999 Y168.28999 Z1.20000 F20000.00000
G0 X170.28999 Y168.28999 Z1.00000 F20000.00000
G0 X170.28999 Y168.28999 Z0.80000 F20000.00000
; Layers: 26
G0 X170.28999 Y168.28999 Z0.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z0.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z0.80000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z0.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z0.80000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z0.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 27
G0 X170.28999 Y168.28999 Z1.20000 F20000.00000
G0 X170.28999 Y83.71000 Z1.20000 F20000.00000
G0 X170.28999 Y83.71000 Z1.00000 F20000.00000
G0 X170.28999 Y83.71000 Z0.80000 F20000.00000
; Layers: 28
G0 X170.28999 Y83.71000 Z0.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z0.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z0.80000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z0.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z0.80000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z0.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 29
G0 X170.28999 Y83.71000 Z1.20000 F20000.00000
G0 X85.71000 Y83.71000 Z1.20000 F20000.00000
G0 X85.71000 Y83.71000 Z1.00000 F20000.00000
G0 X85.71000 Y83.71000 Z0.80000 F20000.00000
; Layers: 30
G0 X85.71000 Y83.71000 Z0.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z0.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z0.80000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z0.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z0.80000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z0.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 31
G0 X85.71000 Y83.71000 Z1.20000 F20000.00000
G0 X85.71000 Y168.28999 Z1.20000 F20000.00000
G0 X85.71000 Y168.28999 Z1.00000 F20000.00000
; Layers: 32
G0 X85.71000 Y168.28999 Z1.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z1.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z1.00000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z1.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z1.00000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z1.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 33
G0 X85.71000 Y168.28999 Z1.40000 F20000.00000
G0 X170.28999 Y168.28999 Z1.40000 F20000.00000
G0 X170.28999 Y168.28999 Z1.20000 F20000.00000
G0 X170.28999 Y168.28999 Z1.00000 F20000.00000
; Layers: 34
G0 X170.28999 Y168.28999 Z1.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z1.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z1.00000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z1.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z1.00000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z1.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 35
G0 X170.28999 Y168.28999 Z1.40000 F20000.00000
G0 X170.28999 Y83.71000 Z1.40000 F20000.00000
G0 X170.28999 Y83.71000 Z1.20000 F20000.00000
G0 X170.28999 Y83.71000 Z1.00000 F20000.00000
; Layers: 36
G0 X170.28999 Y83.71000 Z1.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z1.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z1.00000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z1.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z1.00000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z1.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 37
G0 X170.28999 Y83.71000 Z1.40000 F20000.00000
G0 X85.71000 Y83.71000 Z1.40000 F20000.00000
G0 X85.71000 Y83.71000 Z1.20000 F20000.00000
G0 X85.71000 Y83.71000 Z1.00000 F20000.00000
; Layers: 38
G0 X85.71000 Y83.71000 Z1.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z1.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z1.00000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z1.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z1.00000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z1.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 39
G0 X85.71000 Y83.71000 Z1.40000 F20000.00000
G0 X85.71000 Y168.28999 Z1.40000 F20000.00000
G0 X85.71000 Y168.28999 Z1.20000 F20000.00000
; Layers: 40
G0 X85.71000 Y168.28999 Z1.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z1.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z1.20000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z1.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z1.20000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z1.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 41
G0 X85.71000 Y168.28999 Z1.60000 F20000.00000
G0 X170.28999 Y168.28999 Z1.60000 F20000.00000
G0 X170.28999 Y168.28999 Z1.40000 F20000.00000
G0 X170.28999 Y168.28999 Z1.20000 F20000.00000
; Layers: 42
G0 X170.28999 Y168.28999 Z1.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z1.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z1.20000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z1.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z1.20000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z1.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 43
G0 X170.28999 Y168.28999 Z1.60000 F20000.00000
G0 X170.28999 Y83.71000 Z1.60000 F20000.00000
G0 X170.28999 Y83.71000 Z1.40000 F20000.00000
G0 X170.28999 Y83.71000 Z1.20000 F20000.00000
; Layers: 44
G0 X170.28999 Y83.71000 Z1.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z1.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z1.20000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z1.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z1.20000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z1.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 45
G0 X170.28999 Y83.71000 Z1.60000 F20000.00000
G0 X85.71000 Y83.71000 Z1.60000 F20000.00000
G0 X85.71000 Y83.71000 Z1.40000 F20000.00000
G0 X85.71000 Y83.71000 Z1.20000 F20000.00000
; Layers: 46
G0 X85.71000 Y83.71000 Z1.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z1.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z1.20000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z1.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z1.20000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z1.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 47
G0 X85.71000 Y83.71000 Z1.60000 F20000.00000
G0 X85.71000 Y168.28999 Z1.60000 F20000.00000
G0 X85.71000 Y168.28999 Z1.40000 F20000.00000
; Layers: 48
G0 X85.71000 Y168.28999 Z1.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z1.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z1.40000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z1.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z1.40000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z1.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 49
G0 X85.71000 Y168.28999 Z1.80000 F20000.00000
G0 X170.28999 Y168.28999 Z1.80000 F20000.00000
G0 X170.28999 Y168.28999 Z1.60000 F20000.00000
G0 X170.28999 Y168.28999 Z1.40000 F20000.00000
; Layers: 50
G0 X170.28999 Y168.28999 Z1.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z1.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z1.40000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z1.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z1.40000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z1.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 51
G0 X170.28999 Y168.28999 Z1.80000 F20000.00000
G0 X170.28999 Y83.71000 Z1.80000 F20000.00000
G0 X170.28999 Y83.71000 Z1.60000 F20000.00000
G0 X170.28999 Y83.71000 Z1.40000 F20000.00000
; Layers: 52
G0 X170.28999 Y83.71000 Z1.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z1.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z1.40000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z1.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z1.40000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z1.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 53
G0 X170.28999 Y83.71000 Z1.80000 F20000.00000
G0 X85.71000 Y83.71000 Z1.80000 F20000.00000
G0 X85.71000 Y83.71000 Z1.60000 F20000.00000
G0 X85.71000 Y83.71000 Z1.40000 F20000.00000
; Layers: 54
G0 X85.71000 Y83.71000 Z1.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z1.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z1.40000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z1.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z1.40000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z1.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 55
G0 X85.71000 Y83.71000 Z1.80000 F20000.00000
G0 X85.71000 Y168.28999 Z1.80000 F20000.00000
G0 X85.71000 Y168.28999 Z1.60000 F20000.00000
; Layers: 56
G0 X85.71000 Y168.28999 Z1.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z1.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z1.60000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z1.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z1.60000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z1.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 57
G0 X85.71000 Y168.28999 Z2.00000 F20000.00000
G0 X170.28999 Y168.28999 Z2.00000 F20000.00000
G0 X170.28999 Y168.28999 Z1.80000 F20000.00000
G0 X170.28999 Y168.28999 Z1.60000 F20000.00000
; Layers: 58
G0 X170.28999 Y168.28999 Z1.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z1.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z1.60000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z1.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z1.60000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z1.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 59
G0 X170.28999 Y168.28999 Z2.00000 F20000.00000
G0 X170.28999 Y83.71000 Z2.00000 F20000.00000
G0 X170.28999 Y83.71000 Z1.80000 F20000.00000
G0 X170.28999 Y83.71000 Z1.60000 F20000.00000
; Layers: 60
G0 X170.28999 Y83.71000 Z1.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z1.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z1.60000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z1.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z1.60000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z1.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 61
G0 X170.28999 Y83.71000 Z2.00000 F20000.00000
G0 X85.71000 Y83.71000 Z2.00000 F20000.00000
G0 X85.71000 Y83.71000 Z1.80000 F20000.00000
G0 X85.71000 Y83.71000 Z1.60000 F20000.00000
; Layers: 62
G0 X85.71000 Y83.71000 Z1.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z1.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z1.60000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z1.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z1.60000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z1.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 63
G0 X85.71000 Y83.71000 Z2.00000 F20000.00000
G0 X85.71000 Y168.28999 Z2.00000 F20000.00000
G0 X85.71000 Y168.28999 Z1.80000 F20000.00000
; Layers: 64
G0 X85.71000 Y168.28999 Z1.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z1.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z1.80000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z1.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z1.80000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z1.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 65
G0 X85.71000 Y168.28999 Z2.20000 F20000.00000
G0 X170.28999 Y168.28999 Z2.20000 F20000.00000
G0 X170.28999 Y168.28999 Z2.00000 F20000.00000
G0 X170.28999 Y168.28999 Z1.80000 F20000.00000
; Layers: 66
G0 X170.28999 Y168.28999 Z1.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z1.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z1.80000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z1.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z1.80000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z1.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 67
G0 X170.28999 Y168.28999 Z2.20000 F20000.00000
G0 X170.28999 Y83.71000 Z2.20000 F20000.00000
G0 X170.28999 Y83.71000 Z2.00000 F20000.00000
G0 X170.28999 Y83.71000 Z1.80000 F20000.00000
; Layers: 68
G0 X170.28999 Y83.71000 Z1.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z1.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z1.80000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z1.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z1.80000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z1.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 69
G0 X170.28999 Y83.71000 Z2.20000 F20000.00000
G0 X85.71000 Y83.71000 Z2.20000 F20000.00000
G0 X85.71000 Y83.71000 Z2.00000 F20000.00000
G0 X85.71000 Y83.71000 Z1.80000 F20000.00000
; Layers: 70
G0 X85.71000 Y83.71000 Z1.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z1.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z1.80000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z1.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z1.80000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z1.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 71
G0 X85.71000 Y83.71000 Z2.20000 F20000.00000
G0 X85.71000 Y168.28999 Z2.20000 F20000.00000
G0 X85.71000 Y168.28999 Z2.00000 F20000.00000
; Layers: 72
G0 X85.71000 Y168.28999 Z2.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z2.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z2.00000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z2.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z2.00000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z2.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 73
G0 X85.71000 Y168.28999 Z2.40000 F20000.00000
G0 X170.28999 Y168.28999 Z2.40000 F20000.00000
G0 X170.28999 Y168.28999 Z2.20000 F20000.00000
G0 X170.28999 Y168.28999 Z2.00000 F20000.00000
; Layers: 74
G0 X170.28999 Y168.28999 Z2.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z2.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z2.00000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z2.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z2.00000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z2.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 75
G0 X170.28999 Y168.28999 Z2.40000 F20000.00000
G0 X170.28999 Y83.71000 Z2.40000 F20000.00000
G0 X170.28999 Y83.71000 Z2.20000 F20000.00000
G0 X170.28999 Y83.71000 Z2.00000 F20000.00000
; Layers: 76
G0 X170.28999 Y83.71000 Z2.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z2.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z2.00000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z2.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z2.00000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z2.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 77
G0 X170.28999 Y83.71000 Z2.40000 F20000.00000
G0 X85.71000 Y83.71000 Z2.40000 F20000.00000
G0 X85.71000 Y83.71000 Z2.20000 F20000.00000
G0 X85.71000 Y83.71000 Z2.00000 F20000.00000
; Layers: 78
G0 X85.71000 Y83.71000 Z2.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z2.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z2.00000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z2.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z2.00000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z2.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 79
G0 X85.71000 Y83.71000 Z2.40000 F20000.00000
G0 X85.71000 Y168.28999 Z2.40000 F20000.00000
G0 X85.71000 Y168.28999 Z2.20000 F20000.00000
; Layers: 80
G0 X85.71000 Y168.28999 Z2.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z2.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z2.20000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z2.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z2.20000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z2.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 81
G0 X85.71000 Y168.28999 Z2.60000 F20000.00000
G0 X170.28999 Y168.28999 Z2.60000 F20000.00000
G0 X170.28999 Y168.28999 Z2.40000 F20000.00000
G0 X170.28999 Y168.28999 Z2.20000 F20000.00000
; Layers: 82
G0 X170.28999 Y168.28999 Z2.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z2.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z2.20000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z2.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z2.20000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z2.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 83
G0 X170.28999 Y168.28999 Z2.60000 F20000.00000
G0 X170.28999 Y83.71000 Z2.60000 F20000.00000
G0 X170.28999 Y83.71000 Z2.40000 F20000.00000
G0 X170.28999 Y83.71000 Z2.20000 F20000.00000
; Layers: 84
G0 X170.28999 Y83.71000 Z2.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z2.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z2.20000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z2.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z2.20000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z2.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 85
G0 X170.28999 Y83.71000 Z2.60000 F20000.00000
G0 X85.71000 Y83.71000 Z2.60000 F20000.00000
G0 X85.71000 Y83.71000 Z2.40000 F20000.00000
G0 X85.71000 Y83.71000 Z2.20000 F20000.00000
; Layers: 86
G0 X85.71000 Y83.71000 Z2.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z2.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z2.20000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z2.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z2.20000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z2.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 87
G0 X85.71000 Y83.71000 Z2.60000 F20000.00000
G0 X85.71000 Y168.28999 Z2.60000 F20000.00000
G0 X85.71000 Y168.28999 Z2.40000 F20000.00000
; Layers: 88
G0 X85.71000 Y168.28999 Z2.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z2.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z2.40000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z2.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z2.40000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z2.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 89
G0 X85.71000 Y168.28999 Z2.80000 F20000.00000
G0 X170.28999 Y168.28999 Z2.80000 F20000.00000
G0 X170.28999 Y168.28999 Z2.60000 F20000.00000
G0 X170.28999 Y168.28999 Z2.40000 F20000.00000
; Layers: 90
G0 X170.28999 Y168.28999 Z2.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z2.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z2.40000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z2.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z2.40000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z2.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 91
G0 X170.28999 Y168.28999 Z2.80000 F20000.00000
G0 X170.28999 Y83.71000 Z2.80000 F20000.00000
G0 X170.28999 Y83.71000 Z2.60000 F20000.00000
G0 X170.28999 Y83.71000 Z2.40000 F20000.00000
; Layers: 92
G0 X170.28999 Y83.71000 Z2.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z2.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z2.40000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z2.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z2.40000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z2.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 93
G0 X170.28999 Y83.71000 Z2.80000 F20000.00000
G0 X85.71000 Y83.71000 Z2.80000 F20000.00000
G0 X85.71000 Y83.71000 Z2.60000 F20000.00000
G0 X85.71000 Y83.71000 Z2.40000 F20000.00000
; Layers: 94
G0 X85.71000 Y83.71000 Z2.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z2.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z2.40000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z2.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z2.40000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z2.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 95
G0 X85.71000 Y83.71000 Z2.80000 F20000.00000
G0 X85.71000 Y168.28999 Z2.80000 F20000.00000
G0 X85.71000 Y168.28999 Z2.60000 F20000.00000
; Layers: 96
G0 X85.71000 Y168.28999 Z2.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z2.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z2.60000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z2.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z2.60000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z2.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 97
G0 X85.71000 Y168.28999 Z3.00000 F20000.00000
G0 X170.28999 Y168.28999 Z3.00000 F20000.00000
G0 X170.28999 Y168.28999 Z2.80000 F20000.00000
G0 X170.28999 Y168.28999 Z2.60000 F20000.00000
; Layers: 98
G0 X170.28999 Y168.28999 Z2.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z2.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z2.60000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z2.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z2.60000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z2.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 99
G0 X170.28999 Y168.28999 Z3.00000 F20000.00000
G0 X170.28999 Y83.71000 Z3.00000 F20000.00000
G0 X170.28999 Y83.71000 Z2.80000 F20000.00000
G0 X170.28999 Y83.71000 Z2.60000 F20000.00000
; Layers: 100
G0 X170.28999 Y83.71000 Z2.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z2.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z2.60000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z2.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z2.60000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z2.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 101
G0 X170.28999 Y83.71000 Z3.00000 F20000.00000
G0 X85.71000 Y83.71000 Z3.00000 F20000.00000
G0 X85.71000 Y83.71000 Z2.80000 F20000.00000
G0 X85.71000 Y83.71000 Z2.60000 F20000.00000
; Layers: 102
G0 X85.71000 Y83.71000 Z2.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z2.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z2.60000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z2.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z2.60000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z2.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 103
G0 X85.71000 Y83.71000 Z3.00000 F20000.00000
G0 X85.71000 Y168.28999 Z3.00000 F20000.00000
G0 X85.71000 Y168.28999 Z2.80000 F20000.00000
; Layers: 104
G0 X85.71000 Y168.28999 Z2.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z2.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z2.80000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z2.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z2.80000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z2.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 105
G0 X85.71000 Y168.28999 Z3.20000 F20000.00000
G0 X170.28999 Y168.28999 Z3.20000 F20000.00000
G0 X170.28999 Y168.28999 Z3.00000 F20000.00000
G0 X170.28999 Y168.28999 Z2.80000 F20000.00000
; Layers: 106
G0 X170.28999 Y168.28999 Z2.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z2.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z2.80000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z2.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z2.80000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z2.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 107
G0 X170.28999 Y168.28999 Z3.20000 F20000.00000
G0 X170.28999 Y83.71000 Z3.20000 F20000.00000
G0 X170.28999 Y83.71000 Z3.00000 F20000.00000
G0 X170.28999 Y83.71000 Z2.80000 F20000.00000
; Layers: 108
G0 X170.28999 Y83.71000 Z2.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z2.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z2.80000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z2.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z2.80000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z2.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 109
G0 X170.28999 Y83.71000 Z3.20000 F20000.00000
G0 X85.71000 Y83.71000 Z3.20000 F20000.00000
G0 X85.71000 Y83.71000 Z3.00000 F20000.00000
G0 X85.71000 Y83.71000 Z2.80000 F20000.00000
; Layers: 110
G0 X85.71000 Y83.71000 Z2.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z2.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z2.80000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z2.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z2.80000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z2.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 111
G0 X85.71000 Y83.71000 Z3.20000 F20000.00000
G0 X85.71000 Y168.28999 Z3.20000 F20000.00000
G0 X85.71000 Y168.28999 Z3.00000 F20000.00000
; Layers: 112
G0 X85.71000 Y168.28999 Z3.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z3.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z3.00000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z3.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z3.00000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z3.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 113
G0 X85.71000 Y168.28999 Z3.40000 F20000.00000
G0 X170.28999 Y168.28999 Z3.40000 F20000.00000
G0 X170.28999 Y168.28999 Z3.20000 F20000.00000
G0 X170.28999 Y168.28999 Z3.00000 F20000.00000
; Layers: 114
G0 X170.28999 Y168.28999 Z3.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z3.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z3.00000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z3.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z3.00000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z3.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 115
G0 X170.28999 Y168.28999 Z3.40000 F20000.00000
G0 X170.28999 Y83.71000 Z3.40000 F20000.00000
G0 X170.28999 Y83.71000 Z3.20000 F20000.00000
G0 X170.28999 Y83.71000 Z3.00000 F20000.00000
; Layers: 116
G0 X170.28999 Y83.71000 Z3.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z3.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z3.00000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z3.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z3.00000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z3.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 117
G0 X170.28999 Y83.71000 Z3.40000 F20000.00000
G0 X85.71000 Y83.71000 Z3.40000 F20000.00000
G0 X85.71000 Y83.71000 Z3.20000 F20000.00000
G0 X85.71000 Y83.71000 Z3.00000 F20000.00000
; Layers: 118
G0 X85.71000 Y83.71000 Z3.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z3.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z3.00000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z3.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z3.00000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z3.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 119
G0 X85.71000 Y83.71000 Z3.40000 F20000.00000
G0 X85.71000 Y168.28999 Z3.40000 F20000.00000
G0 X85.71000 Y168.28999 Z3.20000 F20000.00000
; Layers: 120
G0 X85.71000 Y168.28999 Z3.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z3.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z3.20000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z3.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z3.20000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z3.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 121
G0 X85.71000 Y168.28999 Z3.60000 F20000.00000
G0 X170.28999 Y168.28999 Z3.60000 F20000.00000
G0 X170.28999 Y168.28999 Z3.40000 F20000.00000
G0 X170.28999 Y168.28999 Z3.20000 F20000.00000
; Layers: 122
G0 X170.28999 Y168.28999 Z3.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z3.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z3.20000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z3.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z3.20000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z3.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 123
G0 X170.28999 Y168.28999 Z3.60000 F20000.00000
G0 X170.28999 Y83.71000 Z3.60000 F20000.00000
G0 X170.28999 Y83.71000 Z3.40000 F20000.00000
G0 X170.28999 Y83.71000 Z3.20000 F20000.00000
; Layers: 124
G0 X170.28999 Y83.71000 Z3.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z3.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z3.20000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z3.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z3.20000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z3.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 125
G0 X170.28999 Y83.71000 Z3.60000 F20000.00000
G0 X85.71000 Y83.71000 Z3.60000 F20000.00000
G0 X85.71000 Y83.71000 Z3.40000 F20000.00000
G0 X85.71000 Y83.71000 Z3.20000 F20000.00000
; Layers: 126
G0 X85.71000 Y83.71000 Z3.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z3.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z3.20000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z3.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z3.20000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z3.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 127
G0 X85.71000 Y83.71000 Z3.60000 F20000.00000
G0 X85.71000 Y168.28999 Z3.60000 F20000.00000
G0 X85.71000 Y168.28999 Z3.40000 F20000.00000
; Layers: 128
G0 X85.71000 Y168.28999 Z3.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z3.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z3.40000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z3.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z3.40000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z3.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 129
G0 X85.71000 Y168.28999 Z3.80000 F20000.00000
G0 X170.28999 Y168.28999 Z3.80000 F20000.00000
G0 X170.28999 Y168.28999 Z3.60000 F20000.00000
G0 X170.28999 Y168.28999 Z3.40000 F20000.00000
; Layers: 130
G0 X170.28999 Y168.28999 Z3.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z3.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z3.40000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z3.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z3.40000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z3.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 131
G0 X170.28999 Y168.28999 Z3.80000 F20000.00000
G0 X170.28999 Y83.71000 Z3.80000 F20000.00000
G0 X170.28999 Y83.71000 Z3.60000 F20000.00000
G0 X170.28999 Y83.71000 Z3.40000 F20000.00000
; Layers: 132
G0 X170.28999 Y83.71000 Z3.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z3.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z3.40000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z3.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z3.40000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z3.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 133
G0 X170.28999 Y83.71000 Z3.80000 F20000.00000
G0 X85.71000 Y83.71000 Z3.80000 F20000.00000
G0 X85.71000 Y83.71000 Z3.60000 F20000.00000
G0 X85.71000 Y83.71000 Z3.40000 F20000.00000
; Layers: 134
G0 X85.71000 Y83.71000 Z3.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z3.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z3.40000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z3.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z3.40000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z3.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 135
G0 X85.71000 Y83.71000 Z3.80000 F20000.00000
G0 X85.71000 Y168.28999 Z3.80000 F20000.00000
G0 X85.71000 Y168.28999 Z3.60000 F20000.00000
; Layers: 136
G0 X85.71000 Y168.28999 Z3.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z3.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z3.60000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z3.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z3.60000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z3.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 137
G0 X85.71000 Y168.28999 Z4.00000 F20000.00000
G0 X170.28999 Y168.28999 Z4.00000 F20000.00000
G0 X170.28999 Y168.28999 Z3.80000 F20000.00000
G0 X170.28999 Y168.28999 Z3.60000 F20000.00000
; Layers: 138
G0 X170.28999 Y168.28999 Z3.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z3.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z3.60000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z3.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z3.60000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z3.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 139
G0 X170.28999 Y168.28999 Z4.00000 F20000.00000
G0 X170.28999 Y83.71000 Z4.00000 F20000.00000
G0 X170.28999 Y83.71000 Z3.80000 F20000.00000
G0 X170.28999 Y83.71000 Z3.60000 F20000.00000
; Layers: 140
G0 X170.28999 Y83.71000 Z3.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z3.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z3.60000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z3.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z3.60000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z3.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 141
G0 X170.28999 Y83.71000 Z4.00000 F20000.00000
G0 X85.71000 Y83.71000 Z4.00000 F20000.00000
G0 X85.71000 Y83.71000 Z3.80000 F20000.00000
G0 X85.71000 Y83.71000 Z3.60000 F20000.00000
; Layers: 142
G0 X85.71000 Y83.71000 Z3.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z3.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z3.60000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z3.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z3.60000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z3.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 143
G0 X85.71000 Y83.71000 Z4.00000 F20000.00000
G0 X85.71000 Y168.28999 Z4.00000 F20000.00000
G0 X85.71000 Y168.28999 Z3.80000 F20000.00000
; Layers: 144
G0 X85.71000 Y168.28999 Z3.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z3.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z3.80000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z3.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z3.80000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z3.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 145
G0 X85.71000 Y168.28999 Z4.20000 F20000.00000
G0 X170.28999 Y168.28999 Z4.20000 F20000.00000
G0 X170.28999 Y168.28999 Z4.00000 F20000.00000
G0 X170.28999 Y168.28999 Z3.80000 F20000.00000
; Layers: 146
G0 X170.28999 Y168.28999 Z3.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z3.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z3.80000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z3.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z3.80000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z3.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 147
G0 X170.28999 Y168.28999 Z4.20000 F20000.00000
G0 X170.28999 Y83.71000 Z4.20000 F20000.00000
G0 X170.28999 Y83.71000 Z4.00000 F20000.00000
G0 X170.28999 Y83.71000 Z3.80000 F20000.00000
; Layers: 148
G0 X170.28999 Y83.71000 Z3.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z3.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z3.80000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z3.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z3.80000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z3.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 149
G0 X170.28999 Y83.71000 Z4.20000 F20000.00000
G0 X85.71000 Y83.71000 Z4.20000 F20000.00000
G0 X85.71000 Y83.71000 Z4.00000 F20000.00000
G0 X85.71000 Y83.71000 Z3.80000 F20000.00000
; Layers: 150
G0 X85.71000 Y83.71000 Z3.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z3.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z3.80000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z3.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z3.80000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z3.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 151
G0 X85.71000 Y83.71000 Z4.20000 F20000.00000
G0 X85.71000 Y168.28999 Z4.20000 F20000.00000
G0 X85.71000 Y168.28999 Z4.00000 F20000.00000
; Layers: 152
G0 X85.71000 Y168.28999 Z4.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z4.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z4.00000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z4.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z4.00000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z4.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 153
G0 X85.71000 Y168.28999 Z4.40000 F20000.00000
G0 X170.28999 Y168.28999 Z4.40000 F20000.00000
G0 X170.28999 Y168.28999 Z4.20000 F20000.00000
G0 X170.28999 Y168.28999 Z4.00000 F20000.00000
; Layers: 154
G0 X170.28999 Y168.28999 Z4.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z4.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z4.00000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z4.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z4.00000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z4.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 155
G0 X170.28999 Y168.28999 Z4.40000 F20000.00000
G0 X170.28999 Y83.71000 Z4.40000 F20000.00000
G0 X170.28999 Y83.71000 Z4.20000 F20000.00000
G0 X170.28999 Y83.71000 Z4.00000 F20000.00000
; Layers: 156
G0 X170.28999 Y83.71000 Z4.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z4.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z4.00000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z4.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z4.00000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z4.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 157
G0 X170.28999 Y83.71000 Z4.40000 F20000.00000
G0 X85.71000 Y83.71000 Z4.40000 F20000.00000
G0 X85.71000 Y83.71000 Z4.20000 F20000.00000
G0 X85.71000 Y83.71000 Z4.00000 F20000.00000
; Layers: 158
G0 X85.71000 Y83.71000 Z4.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z4.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z4.00000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z4.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z4.00000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z4.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 159
G0 X85.71000 Y83.71000 Z4.40000 F20000.00000
G0 X85.71000 Y168.28999 Z4.40000 F20000.00000
G0 X85.71000 Y168.28999 Z4.20000 F20000.00000
; Layers: 160
G0 X85.71000 Y168.28999 Z4.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z4.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z4.20000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z4.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z4.20000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z4.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 161
G0 X85.71000 Y168.28999 Z4.60000 F20000.00000
G0 X170.28999 Y168.28999 Z4.60000 F20000.00000
G0 X170.28999 Y168.28999 Z4.40000 F20000.00000
G0 X170.28999 Y168.28999 Z4.20000 F20000.00000
; Layers: 162
G0 X170.28999 Y168.28999 Z4.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z4.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z4.20000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z4.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z4.20000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z4.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 163
G0 X170.28999 Y168.28999 Z4.60000 F20000.00000
G0 X170.28999 Y83.71000 Z4.60000 F20000.00000
G0 X170.28999 Y83.71000 Z4.40000 F20000.00000
G0 X170.28999 Y83.71000 Z4.20000 F20000.00000
; Layers: 164
G0 X170.28999 Y83.71000 Z4.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z4.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z4.20000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z4.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z4.20000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z4.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 165
G0 X170.28999 Y83.71000 Z4.60000 F20000.00000
G0 X85.71000 Y83.71000 Z4.60000 F20000.00000
G0 X85.71000 Y83.71000 Z4.40000 F20000.00000
G0 X85.71000 Y83.71000 Z4.20000 F20000.00000
; Layers: 166
G0 X85.71000 Y83.71000 Z4.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z4.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z4.20000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z4.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z4.20000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z4.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 167
G0 X85.71000 Y83.71000 Z4.60000 F20000.00000
G0 X85.71000 Y168.28999 Z4.60000 F20000.00000
G0 X85.71000 Y168.28999 Z4.40000 F20000.00000
; Layers: 168
G0 X85.71000 Y168.28999 Z4.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z4.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z4.40000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z4.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z4.40000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z4.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 169
G0 X85.71000 Y168.28999 Z4.80000 F20000.00000
G0 X170.28999 Y168.28999 Z4.80000 F20000.00000
G0 X170.28999 Y168.28999 Z4.60000 F20000.00000
G0 X170.28999 Y168.28999 Z4.40000 F20000.00000
; Layers: 170
G0 X170.28999 Y168.28999 Z4.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z4.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z4.40000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z4.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z4.40000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z4.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 171
G0 X170.28999 Y168.28999 Z4.80000 F20000.00000
G0 X170.28999 Y83.71000 Z4.80000 F20000.00000
G0 X170.28999 Y83.71000 Z4.60000 F20000.00000
G0 X170.28999 Y83.71000 Z4.40000 F20000.00000
; Layers: 172
G0 X170.28999 Y83.71000 Z4.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z4.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z4.40000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z4.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z4.40000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z4.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 173
G0 X170.28999 Y83.71000 Z4.80000 F20000.00000
G0 X85.71000 Y83.71000 Z4.80000 F20000.00000
G0 X85.71000 Y83.71000 Z4.60000 F20000.00000
G0 X85.71000 Y83.71000 Z4.40000 F20000.00000
; Layers: 174
G0 X85.71000 Y83.71000 Z4.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z4.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z4.40000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z4.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z4.40000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z4.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 175
G0 X85.71000 Y83.71000 Z4.80000 F20000.00000
G0 X85.71000 Y168.28999 Z4.80000 F20000.00000
G0 X85.71000 Y168.28999 Z4.60000 F20000.00000
; Layers: 176
G0 X85.71000 Y168.28999 Z4.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z4.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z4.60000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z4.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z4.60000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z4.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 177
G0 X85.71000 Y168.28999 Z5.00000 F20000.00000
G0 X170.28999 Y168.28999 Z5.00000 F20000.00000
G0 X170.28999 Y168.28999 Z4.80000 F20000.00000
G0 X170.28999 Y168.28999 Z4.60000 F20000.00000
; Layers: 178
G0 X170.28999 Y168.28999 Z4.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z4.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z4.60000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z4.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z4.60000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z4.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 179
G0 X170.28999 Y168.28999 Z5.00000 F20000.00000
G0 X170.28999 Y83.71000 Z5.00000 F20000.00000
G0 X170.28999 Y83.71000 Z4.80000 F20000.00000
G0 X170.28999 Y83.71000 Z4.60000 F20000.00000
; Layers: 180
G0 X170.28999 Y83.71000 Z4.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z4.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z4.60000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z4.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z4.60000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z4.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 181
G0 X170.28999 Y83.71000 Z5.00000 F20000.00000
G0 X85.71000 Y83.71000 Z5.00000 F20000.00000
G0 X85.71000 Y83.71000 Z4.80000 F20000.00000
G0 X85.71000 Y83.71000 Z4.60000 F20000.00000
; Layers: 182
G0 X85.71000 Y83.71000 Z4.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z4.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z4.60000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z4.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z4.60000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z4.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 183
G0 X85.71000 Y83.71000 Z5.00000 F20000.00000
G0 X85.71000 Y168.28999 Z5.00000 F20000.00000
G0 X85.71000 Y168.28999 Z4.80000 F20000.00000
; Layers: 184
G0 X85.71000 Y168.28999 Z4.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z4.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z4.80000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z4.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z4.80000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z4.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 185
G0 X85.71000 Y168.28999 Z5.20000 F20000.00000
G0 X170.28999 Y168.28999 Z5.20000 F20000.00000
G0 X170.28999 Y168.28999 Z5.00000 F20000.00000
G0 X170.28999 Y168.28999 Z4.80000 F20000.00000
; Layers: 186
G0 X170.28999 Y168.28999 Z4.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z4.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z4.80000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z4.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z4.80000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z4.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 187
G0 X170.28999 Y168.28999 Z5.20000 F20000.00000
G0 X170.28999 Y83.71000 Z5.20000 F20000.00000
G0 X170.28999 Y83.71000 Z5.00000 F20000.00000
G0 X170.28999 Y83.71000 Z4.80000 F20000.00000
; Layers: 188
G0 X170.28999 Y83.71000 Z4.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z4.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z4.80000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z4.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z4.80000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z4.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 189
G0 X170.28999 Y83.71000 Z5.20000 F20000.00000
G0 X85.71000 Y83.71000 Z5.20000 F20000.00000
G0 X85.71000 Y83.71000 Z5.00000 F20000.00000
G0 X85.71000 Y83.71000 Z4.80000 F20000.00000
; Layers: 190
G0 X85.71000 Y83.71000 Z4.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z4.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z4.80000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z4.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z4.80000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z4.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 191
G0 X85.71000 Y83.71000 Z5.20000 F20000.00000
G0 X85.71000 Y168.28999 Z5.20000 F20000.00000
G0 X85.71000 Y168.28999 Z5.00000 F20000.00000
; Layers: 192
G0 X85.71000 Y168.28999 Z5.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z5.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z5.00000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z5.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z5.00000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z5.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 193
G0 X85.71000 Y168.28999 Z5.40000 F20000.00000
G0 X170.28999 Y168.28999 Z5.40000 F20000.00000
G0 X170.28999 Y168.28999 Z5.20000 F20000.00000
G0 X170.28999 Y168.28999 Z5.00000 F20000.00000
; Layers: 194
G0 X170.28999 Y168.28999 Z5.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z5.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z5.00000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z5.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z5.00000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z5.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 195
G0 X170.28999 Y168.28999 Z5.40000 F20000.00000
G0 X170.28999 Y83.71000 Z5.40000 F20000.00000
G0 X170.28999 Y83.71000 Z5.20000 F20000.00000
G0 X170.28999 Y83.71000 Z5.00000 F20000.00000
; Layers: 196
G0 X170.28999 Y83.71000 Z5.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z5.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z5.00000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z5.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z5.00000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z5.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 197
G0 X170.28999 Y83.71000 Z5.40000 F20000.00000
G0 X85.71000 Y83.71000 Z5.40000 F20000.00000
G0 X85.71000 Y83.71000 Z5.20000 F20000.00000
G0 X85.71000 Y83.71000 Z5.00000 F20000.00000
; Layers: 198
G0 X85.71000 Y83.71000 Z5.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z5.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z5.00000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z5.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z5.00000 E0.40669 F2400.00000
G1 X88.41945 Y83.71000 Z5.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 199
G0 X85.71000 Y83.71000 Z5.40000 F20000.00000
G0 X85.71000 Y168.28999 Z5.40000 F20000.00000
G0 X85.71000 Y168.28999 Z5.20000 F20000.00000
; Layers: 200
G0 X85.71000 Y168.28999 Z5.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y155.96600 Z5.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z5.20000 E0.40669 F2400.00000
G1 X98.03400 Y168.28999 Z5.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z5.20000 E0.40669 F2400.00000
G1 X85.71000 Y165.58055 Z5.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 201
G0 X85.71000 Y168.28999 Z5.60000 F20000.00000
G0 X170.28999 Y168.28999 Z5.60000 F20000.00000
G0 X170.28999 Y168.28999 Z5.40000 F20000.00000
G0 X170.28999 Y168.28999 Z5.20000 F20000.00000
; Layers: 202
G0 X170.28999 Y168.28999 Z5.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y168.28999 Z5.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z5.20000 E0.40669 F2400.00000
G1 X170.28999 Y155.96600 Z5.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z5.20000 E0.40669 F2400.00000
G1 X167.58055 Y168.28999 Z5.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 203
G0 X170.28999 Y168.28999 Z5.60000 F20000.00000
G0 X170.28999 Y83.71000 Z5.60000 F20000.00000
G0 X170.28999 Y83.71000 Z5.40000 F20000.00000
G0 X170.28999 Y83.71000 Z5.20000 F20000.00000
; Layers: 204
G0 X170.28999 Y83.71000 Z5.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y96.03400 Z5.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z5.20000 E0.40669 F2400.00000
G1 X157.96600 Y83.71000 Z5.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z5.20000 E0.40669 F2400.00000
G1 X170.28999 Y86.41945 Z5.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 205
G0 X170.28999 Y83.71000 Z5.60000 F20000.00000
G0 X85.71000 Y83.71000 Z5.60000 F20000.00000
G0 X85.71000 Y83.71000 Z5.40000 F20000.00000
G0 X85.71000 Y83.71000 Z5.20000 F20000.00000
; Layers: 206
G0 X85.71000 Y83.71000 Z5.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y83.71000 Z5.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z5.20000 E0.40669 F2400.00000
G1 X85.71000 Y96.03400 Z5.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z5.20000 E0.40669 F2400.00000
G1 X85.77400 Y83.77400 Z5.20000 E0.00293 F2400.00000
; Layers: 207
G0 X85.77400 Y83.77400 Z5.40000 F2400.00000
G1 X98.09800 Y83.77400 Z5.40000 E0.40669 F2400.00000
G1 X98.09800 Y96.09800 Z5.40000 E0.40669 F2400.00000
G1 X85.77400 Y96.09800 Z5.40000 E0.40669 F2400.00000
G1 X85.77400 Y83.77400 Z5.40000 E0.40669 F2400.00000
G1 X88.48345 Y83.77400 Z5.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 208
G0 X85.77400 Y83.77400 Z5.80000 F20000.00000
G0 X170.22600 Y83.77400 Z5.80000 F20000.00000
G0 X170.22600 Y83.77400 Z5.60000 F20000.00000
G0 X170.22600 Y83.77400 Z5.40000 F20000.00000
; Layers: 209
G0 X170.22600 Y83.77400 Z5.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.22600 Y96.09800 Z5.40000 E0.40669 F2400.00000
G1 X157.90199 Y96.09800 Z5.40000 E0.40669 F2400.00000
G1 X157.90199 Y83.77400 Z5.40000 E0.40669 F2400.00000
G1 X170.22600 Y83.77400 Z5.40000 E0.40669 F2400.00000
G1 X170.22600 Y86.48345 Z5.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 210
G0 X170.22600 Y83.77400 Z5.80000 F20000.00000
G0 X170.22600 Y168.22600 Z5.80000 F20000.00000
G0 X170.22600 Y168.22600 Z5.60000 F20000.00000
G0 X170.22600 Y168.22600 Z5.40000 F20000.00000
; Layers: 211
G0 X170.22600 Y168.22600 Z5.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.90199 Y168.22600 Z5.40000 E0.40669 F2400.00000
G1 X157.90199 Y155.90199 Z5.40000 E0.40669 F2400.00000
G1 X170.22600 Y155.90199 Z5.40000 E0.40669 F2400.00000
G1 X170.22600 Y168.22600 Z5.40000 E0.40669 F2400.00000
G1 X167.51655 Y168.22600 Z5.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 212
G0 X170.22600 Y168.22600 Z5.80000 F20000.00000
G0 X85.77400 Y168.22600 Z5.80000 F20000.00000
G0 X85.77400 Y168.22600 Z5.60000 F20000.00000
G0 X85.77400 Y168.22600 Z5.40000 F20000.00000
; Layers: 213
G0 X85.77400 Y168.22600 Z5.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.77400 Y155.90199 Z5.40000 E0.40669 F2400.00000
G1 X98.09800 Y155.90199 Z5.40000 E0.40669 F2400.00000
G1 X98.09800 Y168.22600 Z5.40000 E0.40669 F2400.00000
G1 X85.77400 Y168.22600 Z5.40000 E0.40669 F2400.00000
G1 X85.77400 Y165.51655 Z5.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 214
G0 X85.77400 Y168.22600 Z5.80000 F20000.00000
G0 X86.01600 Y84.01600 Z5.80000 F20000.00000
G0 X86.01600 Y84.01600 Z5.60000 F20000.00000
; Layers: 215
G0 X86.01600 Y84.01600 Z5.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.34100 Y84.01600 Z5.60000 E0.40673 F2400.00000
G1 X98.34100 Y96.34100 Z5.60000 E0.40673 F2400.00000
G1 X86.01600 Y96.34100 Z5.60000 E0.40673 F2400.00000
G1 X86.01600 Y84.01600 Z5.60000 E0.40673 F2400.00000
G1 X88.72545 Y84.01600 Z5.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 216
G0 X86.01600 Y84.01600 Z6.00000 F20000.00000
G0 X169.98399 Y84.01600 Z6.00000 F20000.00000
G0 X169.98399 Y84.01600 Z5.80000 F20000.00000
G0 X169.98399 Y84.01600 Z5.60000 F20000.00000
; Layers: 217
G0 X169.98399 Y84.01600 Z5.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.98399 Y96.34100 Z5.60000 E0.40673 F2400.00000
G1 X157.65900 Y96.34100 Z5.60000 E0.40672 F2400.00000
G1 X157.65900 Y84.01600 Z5.60000 E0.40673 F2400.00000
G1 X169.98399 Y84.01600 Z5.60000 E0.40672 F2400.00000
G1 X169.98399 Y86.72545 Z5.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 218
G0 X169.98399 Y84.01600 Z6.00000 F20000.00000
G0 X169.98399 Y167.98399 Z6.00000 F20000.00000
G0 X169.98399 Y167.98399 Z5.80000 F20000.00000
G0 X169.98399 Y167.98399 Z5.60000 F20000.00000
; Layers: 219
G0 X169.98399 Y167.98399 Z5.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.65900 Y167.98399 Z5.60000 E0.40672 F2400.00000
G1 X157.65900 Y155.65900 Z5.60000 E0.40672 F2400.00000
G1 X169.98399 Y155.65900 Z5.60000 E0.40672 F2400.00000
G1 X169.98399 Y167.98399 Z5.60000 E0.40672 F2400.00000
G1 X167.27455 Y167.98399 Z5.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 220
G0 X169.98399 Y167.98399 Z6.00000 F20000.00000
G0 X86.01600 Y167.98399 Z6.00000 F20000.00000
G0 X86.01600 Y167.98399 Z5.80000 F20000.00000
G0 X86.01600 Y167.98399 Z5.60000 F20000.00000
; Layers: 221
G0 X86.01600 Y167.98399 Z5.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.01600 Y155.65900 Z5.60000 E0.40672 F2400.00000
G1 X98.34100 Y155.65900 Z5.60000 E0.40673 F2400.00000
G1 X98.34100 Y167.98399 Z5.60000 E0.40672 F2400.00000
G1 X86.01600 Y167.98399 Z5.60000 E0.40673 F2400.00000
G1 X86.01600 Y165.27455 Z5.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 222
G0 X86.01600 Y167.98399 Z6.00000 F20000.00000
G0 X86.25900 Y84.25900 Z6.00000 F20000.00000
G0 X86.25900 Y84.25900 Z5.80000 F20000.00000
; Layers: 223
G0 X86.25900 Y84.25900 Z5.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.58400 Y84.25900 Z5.80000 E0.40672 F2400.00000
G1 X98.58400 Y96.58400 Z5.80000 E0.40672 F2400.00000
G1 X86.25900 Y96.58400 Z5.80000 E0.40672 F2400.00000
G1 X86.25900 Y84.25900 Z5.80000 E0.40672 F2400.00000
G1 X88.96845 Y84.25900 Z5.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 224
G0 X86.25900 Y84.25900 Z6.20000 F20000.00000
G0 X169.74100 Y84.25900 Z6.20000 F20000.00000
G0 X169.74100 Y84.25900 Z6.00000 F20000.00000
G0 X169.74100 Y84.25900 Z5.80000 F20000.00000
; Layers: 225
G0 X169.74100 Y84.25900 Z5.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.74100 Y96.58400 Z5.80000 E0.40672 F2400.00000
G1 X157.41600 Y96.58400 Z5.80000 E0.40672 F2400.00000
G1 X157.41600 Y84.25900 Z5.80000 E0.40672 F2400.00000
G1 X169.74100 Y84.25900 Z5.80000 E0.40672 F2400.00000
G1 X169.74100 Y86.96845 Z5.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 226
G0 X169.74100 Y84.25900 Z6.20000 F20000.00000
G0 X169.74100 Y167.74100 Z6.20000 F20000.00000
G0 X169.74100 Y167.74100 Z6.00000 F20000.00000
G0 X169.74100 Y167.74100 Z5.80000 F20000.00000
; Layers: 227
G0 X169.74100 Y167.74100 Z5.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.41600 Y167.74100 Z5.80000 E0.40672 F2400.00000
G1 X157.41600 Y155.41600 Z5.80000 E0.40672 F2400.00000
G1 X169.74100 Y155.41600 Z5.80000 E0.40672 F2400.00000
G1 X169.74100 Y167.74100 Z5.80000 E0.40672 F2400.00000
G1 X167.03155 Y167.74100 Z5.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 228
G0 X169.74100 Y167.74100 Z6.20000 F20000.00000
G0 X86.25900 Y167.74100 Z6.20000 F20000.00000
G0 X86.25900 Y167.74100 Z6.00000 F20000.00000
G0 X86.25900 Y167.74100 Z5.80000 F20000.00000
; Layers: 229
G0 X86.25900 Y167.74100 Z5.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.25900 Y155.41600 Z5.80000 E0.40672 F2400.00000
G1 X98.58400 Y155.41600 Z5.80000 E0.40672 F2400.00000
G1 X98.58400 Y167.74100 Z5.80000 E0.40672 F2400.00000
G1 X86.25900 Y167.74100 Z5.80000 E0.40672 F2400.00000
G1 X86.25900 Y165.03155 Z5.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 230
G0 X86.25900 Y167.74100 Z6.20000 F20000.00000
G0 X86.50200 Y84.50200 Z6.20000 F20000.00000
G0 X86.50200 Y84.50200 Z6.00000 F20000.00000
; Layers: 231
G0 X86.50200 Y84.50200 Z6.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.82600 Y84.50200 Z6.00000 E0.40669 F2400.00000
G1 X98.82600 Y96.82600 Z6.00000 E0.40669 F2400.00000
G1 X86.50200 Y96.82600 Z6.00000 E0.40669 F2400.00000
G1 X86.50200 Y84.50200 Z6.00000 E0.40669 F2400.00000
G1 X89.21145 Y84.50200 Z6.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 232
G0 X86.50200 Y84.50200 Z6.40000 F20000.00000
G0 X169.49800 Y84.50200 Z6.40000 F20000.00000
G0 X169.49800 Y84.50200 Z6.20000 F20000.00000
G0 X169.49800 Y84.50200 Z6.00000 F20000.00000
; Layers: 233
G0 X169.49800 Y84.50200 Z6.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.49800 Y96.82600 Z6.00000 E0.40669 F2400.00000
G1 X157.17400 Y96.82600 Z6.00000 E0.40669 F2400.00000
G1 X157.17400 Y84.50200 Z6.00000 E0.40669 F2400.00000
G1 X169.49800 Y84.50200 Z6.00000 E0.40669 F2400.00000
G1 X169.49800 Y87.21145 Z6.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 234
G0 X169.49800 Y84.50200 Z6.40000 F20000.00000
G0 X169.49800 Y167.49800 Z6.40000 F20000.00000
G0 X169.49800 Y167.49800 Z6.20000 F20000.00000
G0 X169.49800 Y167.49800 Z6.00000 F20000.00000
; Layers: 235
G0 X169.49800 Y167.49800 Z6.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.17400 Y167.49800 Z6.00000 E0.40669 F2400.00000
G1 X157.17400 Y155.17400 Z6.00000 E0.40669 F2400.00000
G1 X169.49800 Y155.17400 Z6.00000 E0.40669 F2400.00000
G1 X169.49800 Y167.49800 Z6.00000 E0.40669 F2400.00000
G1 X166.78855 Y167.49800 Z6.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 236
G0 X169.49800 Y167.49800 Z6.40000 F20000.00000
G0 X86.50200 Y167.49800 Z6.40000 F20000.00000
G0 X86.50200 Y167.49800 Z6.20000 F20000.00000
G0 X86.50200 Y167.49800 Z6.00000 F20000.00000
; Layers: 237
G0 X86.50200 Y167.49800 Z6.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.50200 Y155.17400 Z6.00000 E0.40669 F2400.00000
G1 X98.82600 Y155.17400 Z6.00000 E0.40669 F2400.00000
G1 X98.82600 Y167.49800 Z6.00000 E0.40669 F2400.00000
G1 X86.50200 Y167.49800 Z6.00000 E0.40669 F2400.00000
G1 X86.50200 Y164.78855 Z6.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 238
G0 X86.50200 Y167.49800 Z6.40000 F20000.00000
G0 X86.74400 Y84.74400 Z6.40000 F20000.00000
G0 X86.74400 Y84.74400 Z6.20000 F20000.00000
; Layers: 239
G0 X86.74400 Y84.74400 Z6.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.06900 Y84.74400 Z6.20000 E0.40672 F2400.00000
G1 X99.06900 Y97.06900 Z6.20000 E0.40672 F2400.00000
G1 X86.74400 Y97.06900 Z6.20000 E0.40672 F2400.00000
G1 X86.74400 Y84.74400 Z6.20000 E0.40672 F2400.00000
G1 X89.45345 Y84.74400 Z6.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 240
G0 X86.74400 Y84.74400 Z6.60000 F20000.00000
G0 X169.25600 Y84.74400 Z6.60000 F20000.00000
G0 X169.25600 Y84.74400 Z6.40000 F20000.00000
G0 X169.25600 Y84.74400 Z6.20000 F20000.00000
; Layers: 241
G0 X169.25600 Y84.74400 Z6.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.25600 Y97.06900 Z6.20000 E0.40672 F2400.00000
G1 X156.93100 Y97.06900 Z6.20000 E0.40672 F2400.00000
G1 X156.93100 Y84.74400 Z6.20000 E0.40672 F2400.00000
G1 X169.25600 Y84.74400 Z6.20000 E0.40672 F2400.00000
G1 X169.25600 Y87.45345 Z6.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 242
G0 X169.25600 Y84.74400 Z6.60000 F20000.00000
G0 X169.25600 Y167.25600 Z6.60000 F20000.00000
G0 X169.25600 Y167.25600 Z6.40000 F20000.00000
G0 X169.25600 Y167.25600 Z6.20000 F20000.00000
; Layers: 243
G0 X169.25600 Y167.25600 Z6.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.93100 Y167.25600 Z6.20000 E0.40672 F2400.00000
G1 X156.93100 Y154.93100 Z6.20000 E0.40672 F2400.00000
G1 X169.25600 Y154.93100 Z6.20000 E0.40672 F2400.00000
G1 X169.25600 Y167.25600 Z6.20000 E0.40672 F2400.00000
G1 X166.54655 Y167.25600 Z6.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 244
G0 X169.25600 Y167.25600 Z6.60000 F20000.00000
G0 X86.74400 Y167.25600 Z6.60000 F20000.00000
G0 X86.74400 Y167.25600 Z6.40000 F20000.00000
G0 X86.74400 Y167.25600 Z6.20000 F20000.00000
; Layers: 245
G0 X86.74400 Y167.25600 Z6.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.74400 Y154.93100 Z6.20000 E0.40672 F2400.00000
G1 X99.06900 Y154.93100 Z6.20000 E0.40672 F2400.00000
G1 X99.06900 Y167.25600 Z6.20000 E0.40672 F2400.00000
G1 X86.74400 Y167.25600 Z6.20000 E0.40672 F2400.00000
G1 X86.74400 Y164.54655 Z6.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 246
G0 X86.74400 Y167.25600 Z6.60000 F20000.00000
G0 X86.98700 Y84.98700 Z6.60000 F20000.00000
G0 X86.98700 Y84.98700 Z6.40000 F20000.00000
; Layers: 247
G0 X86.98700 Y84.98700 Z6.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.31200 Y84.98700 Z6.40000 E0.40672 F2400.00000
G1 X99.31200 Y97.31200 Z6.40000 E0.40672 F2400.00000
G1 X86.98700 Y97.31200 Z6.40000 E0.40672 F2400.00000
G1 X86.98700 Y84.98700 Z6.40000 E0.40672 F2400.00000
G1 X89.69645 Y84.98700 Z6.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 248
G0 X86.98700 Y84.98700 Z6.80000 F20000.00000
G0 X169.01300 Y84.98700 Z6.80000 F20000.00000
G0 X169.01300 Y84.98700 Z6.60000 F20000.00000
G0 X169.01300 Y84.98700 Z6.40000 F20000.00000
; Layers: 249
G0 X169.01300 Y84.98700 Z6.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.01300 Y97.31200 Z6.40000 E0.40672 F2400.00000
G1 X156.68800 Y97.31200 Z6.40000 E0.40672 F2400.00000
G1 X156.68800 Y84.98700 Z6.40000 E0.40672 F2400.00000
G1 X169.01300 Y84.98700 Z6.40000 E0.40672 F2400.00000
G1 X169.01300 Y87.69645 Z6.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 250
G0 X169.01300 Y84.98700 Z6.80000 F20000.00000
G0 X169.01300 Y167.01300 Z6.80000 F20000.00000
G0 X169.01300 Y167.01300 Z6.60000 F20000.00000
G0 X169.01300 Y167.01300 Z6.40000 F20000.00000
; Layers: 251
G0 X169.01300 Y167.01300 Z6.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.68800 Y167.01300 Z6.40000 E0.40672 F2400.00000
G1 X156.68800 Y154.68800 Z6.40000 E0.40672 F2400.00000
G1 X169.01300 Y154.68800 Z6.40000 E0.40672 F2400.00000
G1 X169.01300 Y167.01300 Z6.40000 E0.40672 F2400.00000
G1 X166.30355 Y167.01300 Z6.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 252
G0 X169.01300 Y167.01300 Z6.80000 F20000.00000
G0 X86.98700 Y167.01300 Z6.80000 F20000.00000
G0 X86.98700 Y167.01300 Z6.60000 F20000.00000
G0 X86.98700 Y167.01300 Z6.40000 F20000.00000
; Layers: 253
G0 X86.98700 Y167.01300 Z6.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.98700 Y154.68800 Z6.40000 E0.40672 F2400.00000
G1 X99.31200 Y154.68800 Z6.40000 E0.40672 F2400.00000
G1 X99.31200 Y167.01300 Z6.40000 E0.40672 F2400.00000
G1 X86.98700 Y167.01300 Z6.40000 E0.40672 F2400.00000
G1 X86.98700 Y164.30355 Z6.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 254
G0 X86.98700 Y167.01300 Z6.80000 F20000.00000
G0 X87.23000 Y85.23000 Z6.80000 F20000.00000
G0 X87.23000 Y85.23000 Z6.60000 F20000.00000
; Layers: 255
G0 X87.23000 Y85.23000 Z6.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.55500 Y85.23000 Z6.60000 E0.40672 F2400.00000
G1 X99.55500 Y97.55500 Z6.60000 E0.40672 F2400.00000
G1 X87.23000 Y97.55500 Z6.60000 E0.40672 F2400.00000
G1 X87.23000 Y85.23000 Z6.60000 E0.40672 F2400.00000
G1 X89.93945 Y85.23000 Z6.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 256
G0 X87.23000 Y85.23000 Z7.00000 F20000.00000
G0 X168.77000 Y85.23000 Z7.00000 F20000.00000
G0 X168.77000 Y85.23000 Z6.80000 F20000.00000
G0 X168.77000 Y85.23000 Z6.60000 F20000.00000
; Layers: 257
G0 X168.77000 Y85.23000 Z6.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.77000 Y97.55500 Z6.60000 E0.40672 F2400.00000
G1 X156.44501 Y97.55500 Z6.60000 E0.40672 F2400.00000
G1 X156.44501 Y85.23000 Z6.60000 E0.40672 F2400.00000
G1 X168.77000 Y85.23000 Z6.60000 E0.40672 F2400.00000
G1 X168.77000 Y87.93945 Z6.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 258
G0 X168.77000 Y85.23000 Z7.00000 F20000.00000
G0 X168.77000 Y166.77000 Z7.00000 F20000.00000
G0 X168.77000 Y166.77000 Z6.80000 F20000.00000
G0 X168.77000 Y166.77000 Z6.60000 F20000.00000
; Layers: 259
G0 X168.77000 Y166.77000 Z6.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.44501 Y166.77000 Z6.60000 E0.40672 F2400.00000
G1 X156.44501 Y154.44501 Z6.60000 E0.40672 F2400.00000
G1 X168.77000 Y154.44501 Z6.60000 E0.40672 F2400.00000
G1 X168.77000 Y166.77000 Z6.60000 E0.40672 F2400.00000
G1 X166.06056 Y166.77000 Z6.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 260
G0 X168.77000 Y166.77000 Z7.00000 F20000.00000
G0 X87.23000 Y166.77000 Z7.00000 F20000.00000
G0 X87.23000 Y166.77000 Z6.80000 F20000.00000
G0 X87.23000 Y166.77000 Z6.60000 F20000.00000
; Layers: 261
G0 X87.23000 Y166.77000 Z6.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.23000 Y154.44501 Z6.60000 E0.40672 F2400.00000
G1 X99.55500 Y154.44501 Z6.60000 E0.40672 F2400.00000
G1 X99.55500 Y166.77000 Z6.60000 E0.40672 F2400.00000
G1 X87.23000 Y166.77000 Z6.60000 E0.40672 F2400.00000
G1 X87.23000 Y164.06056 Z6.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 262
G0 X87.23000 Y166.77000 Z7.00000 F20000.00000
G0 X87.47200 Y85.47200 Z7.00000 F20000.00000
G0 X87.47200 Y85.47200 Z6.80000 F20000.00000
; Layers: 263
G0 X87.47200 Y85.47200 Z6.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.79800 Y85.47200 Z6.80000 E0.40676 F2400.00000
G1 X99.79800 Y97.79800 Z6.80000 E0.40676 F2400.00000
G1 X87.47200 Y97.79800 Z6.80000 E0.40676 F2400.00000
G1 X87.47200 Y85.47200 Z6.80000 E0.40676 F2400.00000
G1 X90.18145 Y85.47200 Z6.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 264
G0 X87.47200 Y85.47200 Z7.20000 F20000.00000
G0 X168.52800 Y85.47200 Z7.20000 F20000.00000
G0 X168.52800 Y85.47200 Z7.00000 F20000.00000
G0 X168.52800 Y85.47200 Z6.80000 F20000.00000
; Layers: 265
G0 X168.52800 Y85.47200 Z6.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.52800 Y97.79800 Z6.80000 E0.40676 F2400.00000
G1 X156.20200 Y97.79800 Z6.80000 E0.40676 F2400.00000
G1 X156.20200 Y85.47200 Z6.80000 E0.40676 F2400.00000
G1 X168.52800 Y85.47200 Z6.80000 E0.40676 F2400.00000
G1 X168.52800 Y88.18145 Z6.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 266
G0 X168.52800 Y85.47200 Z7.20000 F20000.00000
G0 X168.52800 Y166.52800 Z7.20000 F20000.00000
G0 X168.52800 Y166.52800 Z7.00000 F20000.00000
G0 X168.52800 Y166.52800 Z6.80000 F20000.00000
; Layers: 267
G0 X168.52800 Y166.52800 Z6.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.20200 Y166.52800 Z6.80000 E0.40676 F2400.00000
G1 X156.20200 Y154.20200 Z6.80000 E0.40676 F2400.00000
G1 X168.52800 Y154.20200 Z6.80000 E0.40676 F2400.00000
G1 X168.52800 Y166.52800 Z6.80000 E0.40676 F2400.00000
G1 X165.81855 Y166.52800 Z6.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 268
G0 X168.52800 Y166.52800 Z7.20000 F20000.00000
G0 X87.47200 Y166.52800 Z7.20000 F20000.00000
G0 X87.47200 Y166.52800 Z7.00000 F20000.00000
G0 X87.47200 Y166.52800 Z6.80000 F20000.00000
; Layers: 269
G0 X87.47200 Y166.52800 Z6.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.47200 Y154.20200 Z6.80000 E0.40676 F2400.00000
G1 X99.79800 Y154.20200 Z6.80000 E0.40676 F2400.00000
G1 X99.79800 Y166.52800 Z6.80000 E0.40676 F2400.00000
G1 X87.47200 Y166.52800 Z6.80000 E0.40676 F2400.00000
G1 X87.47200 Y163.81855 Z6.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 270
G0 X87.47200 Y166.52800 Z7.20000 F20000.00000
G0 X87.71500 Y85.71500 Z7.20000 F20000.00000
G0 X87.71500 Y85.71500 Z7.00000 F20000.00000
; Layers: 271
G0 X87.71500 Y85.71500 Z7.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.04100 Y85.71500 Z7.00000 E0.40676 F2400.00000
G1 X100.04100 Y98.04100 Z7.00000 E0.40676 F2400.00000
G1 X87.71500 Y98.04100 Z7.00000 E0.40676 F2400.00000
G1 X87.71500 Y85.71500 Z7.00000 E0.40676 F2400.00000
G1 X90.42444 Y85.71500 Z7.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 272
G0 X87.71500 Y85.71500 Z7.40000 F20000.00000
G0 X168.28500 Y85.71500 Z7.40000 F20000.00000
G0 X168.28500 Y85.71500 Z7.20000 F20000.00000
G0 X168.28500 Y85.71500 Z7.00000 F20000.00000
; Layers: 273
G0 X168.28500 Y85.71500 Z7.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.28500 Y98.04100 Z7.00000 E0.40676 F2400.00000
G1 X155.95900 Y98.04100 Z7.00000 E0.40676 F2400.00000
G1 X155.95900 Y85.71500 Z7.00000 E0.40676 F2400.00000
G1 X168.28500 Y85.71500 Z7.00000 E0.40676 F2400.00000
G1 X168.28500 Y88.42444 Z7.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 274
G0 X168.28500 Y85.71500 Z7.40000 F20000.00000
G0 X168.28500 Y166.28500 Z7.40000 F20000.00000
G0 X168.28500 Y166.28500 Z7.20000 F20000.00000
G0 X168.28500 Y166.28500 Z7.00000 F20000.00000
; Layers: 275
G0 X168.28500 Y166.28500 Z7.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.95900 Y166.28500 Z7.00000 E0.40676 F2400.00000
G1 X155.95900 Y153.95900 Z7.00000 E0.40676 F2400.00000
G1 X168.28500 Y153.95900 Z7.00000 E0.40676 F2400.00000
G1 X168.28500 Y166.28500 Z7.00000 E0.40676 F2400.00000
G1 X165.57556 Y166.28500 Z7.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 276
G0 X168.28500 Y166.28500 Z7.40000 F20000.00000
G0 X87.71500 Y166.28500 Z7.40000 F20000.00000
G0 X87.71500 Y166.28500 Z7.20000 F20000.00000
G0 X87.71500 Y166.28500 Z7.00000 F20000.00000
; Layers: 277
G0 X87.71500 Y166.28500 Z7.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.71500 Y153.95900 Z7.00000 E0.40676 F2400.00000
G1 X100.04100 Y153.95900 Z7.00000 E0.40676 F2400.00000
G1 X100.04100 Y166.28500 Z7.00000 E0.40676 F2400.00000
G1 X87.71500 Y166.28500 Z7.00000 E0.40676 F2400.00000
G1 X87.71500 Y163.57556 Z7.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 278
G0 X87.71500 Y166.28500 Z7.40000 F20000.00000
G0 X87.95800 Y85.95800 Z7.40000 F20000.00000
G0 X87.95800 Y85.95800 Z7.20000 F20000.00000
; Layers: 279
G0 X87.95800 Y85.95800 Z7.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.28400 Y85.95800 Z7.20000 E0.40676 F2400.00000
G1 X100.28400 Y98.28400 Z7.20000 E0.40676 F2400.00000
G1 X87.95800 Y98.28400 Z7.20000 E0.40676 F2400.00000
G1 X87.95800 Y85.95800 Z7.20000 E0.40676 F2400.00000
G1 X90.66745 Y85.95800 Z7.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 280
G0 X87.95800 Y85.95800 Z7.60000 F20000.00000
G0 X168.04201 Y85.95800 Z7.60000 F20000.00000
G0 X168.04201 Y85.95800 Z7.40000 F20000.00000
G0 X168.04201 Y85.95800 Z7.20000 F20000.00000
; Layers: 281
G0 X168.04201 Y85.95800 Z7.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.04201 Y98.28400 Z7.20000 E0.40676 F2400.00000
G1 X155.71600 Y98.28400 Z7.20000 E0.40676 F2400.00000
G1 X155.71600 Y85.95800 Z7.20000 E0.40676 F2400.00000
G1 X168.04201 Y85.95800 Z7.20000 E0.40676 F2400.00000
G1 X168.04201 Y88.66745 Z7.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 282
G0 X168.04201 Y85.95800 Z7.60000 F20000.00000
G0 X168.04201 Y166.04201 Z7.60000 F20000.00000
G0 X168.04201 Y166.04201 Z7.40000 F20000.00000
G0 X168.04201 Y166.04201 Z7.20000 F20000.00000
; Layers: 283
G0 X168.04201 Y166.04201 Z7.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.71600 Y166.04201 Z7.20000 E0.40676 F2400.00000
G1 X155.71600 Y153.71600 Z7.20000 E0.40676 F2400.00000
G1 X168.04201 Y153.71600 Z7.20000 E0.40676 F2400.00000
G1 X168.04201 Y166.04201 Z7.20000 E0.40676 F2400.00000
G1 X165.33256 Y166.04201 Z7.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 284
G0 X168.04201 Y166.04201 Z7.60000 F20000.00000
G0 X87.95800 Y166.04201 Z7.60000 F20000.00000
G0 X87.95800 Y166.04201 Z7.40000 F20000.00000
G0 X87.95800 Y166.04201 Z7.20000 F20000.00000
; Layers: 285
G0 X87.95800 Y166.04201 Z7.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.95800 Y153.71600 Z7.20000 E0.40676 F2400.00000
G1 X100.28400 Y153.71600 Z7.20000 E0.40676 F2400.00000
G1 X100.28400 Y166.04201 Z7.20000 E0.40676 F2400.00000
G1 X87.95800 Y166.04201 Z7.20000 E0.40676 F2400.00000
G1 X87.95800 Y163.33256 Z7.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 286
G0 X87.95800 Y166.04201 Z7.60000 F20000.00000
G0 X88.20000 Y86.20000 Z7.60000 F20000.00000
G0 X88.20000 Y86.20000 Z7.40000 F20000.00000
; Layers: 287
G0 X88.20000 Y86.20000 Z7.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.52600 Y86.20000 Z7.40000 E0.40676 F2400.00000
G1 X100.52600 Y98.52600 Z7.40000 E0.40676 F2400.00000
G1 X88.20000 Y98.52600 Z7.40000 E0.40676 F2400.00000
G1 X88.20000 Y86.20000 Z7.40000 E0.40676 F2400.00000
G1 X90.90944 Y86.20000 Z7.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 288
G0 X88.20000 Y86.20000 Z7.80000 F20000.00000
G0 X167.80000 Y86.20000 Z7.80000 F20000.00000
G0 X167.80000 Y86.20000 Z7.60000 F20000.00000
G0 X167.80000 Y86.20000 Z7.40000 F20000.00000
; Layers: 289
G0 X167.80000 Y86.20000 Z7.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.80000 Y98.52600 Z7.40000 E0.40676 F2400.00000
G1 X155.47400 Y98.52600 Z7.40000 E0.40676 F2400.00000
G1 X155.47400 Y86.20000 Z7.40000 E0.40676 F2400.00000
G1 X167.80000 Y86.20000 Z7.40000 E0.40676 F2400.00000
G1 X167.80000 Y88.90944 Z7.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 290
G0 X167.80000 Y86.20000 Z7.80000 F20000.00000
G0 X167.80000 Y165.80000 Z7.80000 F20000.00000
G0 X167.80000 Y165.80000 Z7.60000 F20000.00000
G0 X167.80000 Y165.80000 Z7.40000 F20000.00000
; Layers: 291
G0 X167.80000 Y165.80000 Z7.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.47400 Y165.80000 Z7.40000 E0.40676 F2400.00000
G1 X155.47400 Y153.47400 Z7.40000 E0.40676 F2400.00000
G1 X167.80000 Y153.47400 Z7.40000 E0.40676 F2400.00000
G1 X167.80000 Y165.80000 Z7.40000 E0.40676 F2400.00000
G1 X165.09056 Y165.80000 Z7.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 292
G0 X167.80000 Y165.80000 Z7.80000 F20000.00000
G0 X88.20000 Y165.80000 Z7.80000 F20000.00000
G0 X88.20000 Y165.80000 Z7.60000 F20000.00000
G0 X88.20000 Y165.80000 Z7.40000 F20000.00000
; Layers: 293
G0 X88.20000 Y165.80000 Z7.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.20000 Y153.47400 Z7.40000 E0.40676 F2400.00000
G1 X100.52600 Y153.47400 Z7.40000 E0.40676 F2400.00000
G1 X100.52600 Y165.80000 Z7.40000 E0.40676 F2400.00000
G1 X88.20000 Y165.80000 Z7.40000 E0.40676 F2400.00000
G1 X88.20000 Y163.09056 Z7.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 294
G0 X88.20000 Y165.80000 Z7.80000 F20000.00000
G0 X88.44300 Y86.44300 Z7.80000 F20000.00000
G0 X88.44300 Y86.44300 Z7.60000 F20000.00000
; Layers: 295
G0 X88.44300 Y86.44300 Z7.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.76900 Y86.44300 Z7.60000 E0.40676 F2400.00000
G1 X100.76900 Y98.76900 Z7.60000 E0.40676 F2400.00000
G1 X88.44300 Y98.76900 Z7.60000 E0.40676 F2400.00000
G1 X88.44300 Y86.44300 Z7.60000 E0.40676 F2400.00000
G1 X91.15245 Y86.44300 Z7.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 296
G0 X88.44300 Y86.44300 Z8.00000 F20000.00000
G0 X167.55701 Y86.44300 Z8.00000 F20000.00000
G0 X167.55701 Y86.44300 Z7.80000 F20000.00000
G0 X167.55701 Y86.44300 Z7.60000 F20000.00000
; Layers: 297
G0 X167.55701 Y86.44300 Z7.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.55701 Y98.76900 Z7.60000 E0.40676 F2400.00000
G1 X155.23100 Y98.76900 Z7.60000 E0.40676 F2400.00000
G1 X155.23100 Y86.44300 Z7.60000 E0.40676 F2400.00000
G1 X167.55701 Y86.44300 Z7.60000 E0.40676 F2400.00000
G1 X167.55701 Y89.15245 Z7.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 298
G0 X167.55701 Y86.44300 Z8.00000 F20000.00000
G0 X167.55701 Y165.55701 Z8.00000 F20000.00000
G0 X167.55701 Y165.55701 Z7.80000 F20000.00000
G0 X167.55701 Y165.55701 Z7.60000 F20000.00000
; Layers: 299
G0 X167.55701 Y165.55701 Z7.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.23100 Y165.55701 Z7.60000 E0.40676 F2400.00000
G1 X155.23100 Y153.23100 Z7.60000 E0.40676 F2400.00000
G1 X167.55701 Y153.23100 Z7.60000 E0.40676 F2400.00000
G1 X167.55701 Y165.55701 Z7.60000 E0.40676 F2400.00000
G1 X164.84756 Y165.55701 Z7.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 300
G0 X167.55701 Y165.55701 Z8.00000 F20000.00000
G0 X88.44300 Y165.55701 Z8.00000 F20000.00000
G0 X88.44300 Y165.55701 Z7.80000 F20000.00000
G0 X88.44300 Y165.55701 Z7.60000 F20000.00000
; Layers: 301
G0 X88.44300 Y165.55701 Z7.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.44300 Y153.23100 Z7.60000 E0.40676 F2400.00000
G1 X100.76900 Y153.23100 Z7.60000 E0.40676 F2400.00000
G1 X100.76900 Y165.55701 Z7.60000 E0.40676 F2400.00000
G1 X88.44300 Y165.55701 Z7.60000 E0.40676 F2400.00000
G1 X88.44300 Y162.84756 Z7.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 302
G0 X88.44300 Y165.55701 Z8.00000 F20000.00000
G0 X88.68600 Y86.68600 Z8.00000 F20000.00000
G0 X88.68600 Y86.68600 Z7.80000 F20000.00000
; Layers: 303
G0 X88.68600 Y86.68600 Z7.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.01200 Y86.68600 Z7.80000 E0.40676 F2400.00000
G1 X101.01200 Y99.01200 Z7.80000 E0.40676 F2400.00000
G1 X88.68600 Y99.01200 Z7.80000 E0.40676 F2400.00000
G1 X88.68600 Y86.68600 Z7.80000 E0.40676 F2400.00000
G1 X91.39544 Y86.68600 Z7.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 304
G0 X88.68600 Y86.68600 Z8.20000 F20000.00000
G0 X167.31400 Y86.68600 Z8.20000 F20000.00000
G0 X167.31400 Y86.68600 Z8.00000 F20000.00000
G0 X167.31400 Y86.68600 Z7.80000 F20000.00000
; Layers: 305
G0 X167.31400 Y86.68600 Z7.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.31400 Y99.01200 Z7.80000 E0.40676 F2400.00000
G1 X154.98801 Y99.01200 Z7.80000 E0.40676 F2400.00000
G1 X154.98801 Y86.68600 Z7.80000 E0.40676 F2400.00000
G1 X167.31400 Y86.68600 Z7.80000 E0.40676 F2400.00000
G1 X167.31400 Y89.39544 Z7.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 306
G0 X167.31400 Y86.68600 Z8.20000 F20000.00000
G0 X167.31400 Y165.31400 Z8.20000 F20000.00000
G0 X167.31400 Y165.31400 Z8.00000 F20000.00000
G0 X167.31400 Y165.31400 Z7.80000 F20000.00000
; Layers: 307
G0 X167.31400 Y165.31400 Z7.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.98801 Y165.31400 Z7.80000 E0.40676 F2400.00000
G1 X154.98801 Y152.98801 Z7.80000 E0.40676 F2400.00000
G1 X167.31400 Y152.98801 Z7.80000 E0.40676 F2400.00000
G1 X167.31400 Y165.31400 Z7.80000 E0.40676 F2400.00000
G1 X164.60455 Y165.31400 Z7.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 308
G0 X167.31400 Y165.31400 Z8.20000 F20000.00000
G0 X88.68600 Y165.31400 Z8.20000 F20000.00000
G0 X88.68600 Y165.31400 Z8.00000 F20000.00000
G0 X88.68600 Y165.31400 Z7.80000 F20000.00000
; Layers: 309
G0 X88.68600 Y165.31400 Z7.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.68600 Y152.98801 Z7.80000 E0.40676 F2400.00000
G1 X101.01200 Y152.98801 Z7.80000 E0.40676 F2400.00000
G1 X101.01200 Y165.31400 Z7.80000 E0.40676 F2400.00000
G1 X88.68600 Y165.31400 Z7.80000 E0.40676 F2400.00000
G1 X88.68600 Y162.60455 Z7.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 310
G0 X88.68600 Y165.31400 Z8.20000 F20000.00000
G0 X88.92900 Y86.92900 Z8.20000 F20000.00000
G0 X88.92900 Y86.92900 Z8.00000 F20000.00000
; Layers: 311
G0 X88.92900 Y86.92900 Z8.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.25500 Y86.92900 Z8.00000 E0.40676 F2400.00000
G1 X101.25500 Y99.25500 Z8.00000 E0.40676 F2400.00000
G1 X88.92900 Y99.25500 Z8.00000 E0.40676 F2400.00000
G1 X88.92900 Y86.92900 Z8.00000 E0.40676 F2400.00000
G1 X91.63845 Y86.92900 Z8.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 312
G0 X88.92900 Y86.92900 Z8.40000 F20000.00000
G0 X167.07100 Y86.92900 Z8.40000 F20000.00000
G0 X167.07100 Y86.92900 Z8.20000 F20000.00000
G0 X167.07100 Y86.92900 Z8.00000 F20000.00000
; Layers: 313
G0 X167.07100 Y86.92900 Z8.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.07100 Y99.25500 Z8.00000 E0.40676 F2400.00000
G1 X154.74500 Y99.25500 Z8.00000 E0.40676 F2400.00000
G1 X154.74500 Y86.92900 Z8.00000 E0.40676 F2400.00000
G1 X167.07100 Y86.92900 Z8.00000 E0.40676 F2400.00000
G1 X167.07100 Y89.63845 Z8.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 314
G0 X167.07100 Y86.92900 Z8.40000 F20000.00000
G0 X167.07100 Y165.07100 Z8.40000 F20000.00000
G0 X167.07100 Y165.07100 Z8.20000 F20000.00000
G0 X167.07100 Y165.07100 Z8.00000 F20000.00000
; Layers: 315
G0 X167.07100 Y165.07100 Z8.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.74500 Y165.07100 Z8.00000 E0.40676 F2400.00000
G1 X154.74500 Y152.74500 Z8.00000 E0.40676 F2400.00000
G1 X167.07100 Y152.74500 Z8.00000 E0.40676 F2400.00000
G1 X167.07100 Y165.07100 Z8.00000 E0.40676 F2400.00000
G1 X164.36155 Y165.07100 Z8.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 316
G0 X167.07100 Y165.07100 Z8.40000 F20000.00000
G0 X88.92900 Y165.07100 Z8.40000 F20000.00000
G0 X88.92900 Y165.07100 Z8.20000 F20000.00000
G0 X88.92900 Y165.07100 Z8.00000 F20000.00000
; Layers: 317
G0 X88.92900 Y165.07100 Z8.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.92900 Y152.74500 Z8.00000 E0.40676 F2400.00000
G1 X101.25500 Y152.74500 Z8.00000 E0.40676 F2400.00000
G1 X101.25500 Y165.07100 Z8.00000 E0.40676 F2400.00000
G1 X88.92900 Y165.07100 Z8.00000 E0.40676 F2400.00000
G1 X88.92900 Y162.36155 Z8.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 318
G0 X88.92900 Y165.07100 Z8.40000 F20000.00000
G0 X89.17100 Y87.17100 Z8.40000 F20000.00000
G0 X89.17100 Y87.17100 Z8.20000 F20000.00000
; Layers: 319
G0 X89.17100 Y87.17100 Z8.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.49800 Y87.17100 Z8.20000 E0.40679 F2400.00000
G1 X101.49800 Y99.49800 Z8.20000 E0.40679 F2400.00000
G1 X89.17100 Y99.49800 Z8.20000 E0.40679 F2400.00000
G1 X89.17100 Y87.17100 Z8.20000 E0.40679 F2400.00000
G1 X91.88045 Y87.17100 Z8.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 320
G0 X89.17100 Y87.17100 Z8.60000 F20000.00000
G0 X166.82899 Y87.17100 Z8.60000 F20000.00000
G0 X166.82899 Y87.17100 Z8.40000 F20000.00000
G0 X166.82899 Y87.17100 Z8.20000 F20000.00000
; Layers: 321
G0 X166.82899 Y87.17100 Z8.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.82899 Y99.49800 Z8.20000 E0.40679 F2400.00000
G1 X154.50200 Y99.49800 Z8.20000 E0.40679 F2400.00000
G1 X154.50200 Y87.17100 Z8.20000 E0.40679 F2400.00000
G1 X166.82899 Y87.17100 Z8.20000 E0.40679 F2400.00000
G1 X166.82899 Y89.88045 Z8.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 322
G0 X166.82899 Y87.17100 Z8.60000 F20000.00000
G0 X166.82899 Y164.82899 Z8.60000 F20000.00000
G0 X166.82899 Y164.82899 Z8.40000 F20000.00000
G0 X166.82899 Y164.82899 Z8.20000 F20000.00000
; Layers: 323
G0 X166.82899 Y164.82899 Z8.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.50200 Y164.82899 Z8.20000 E0.40679 F2400.00000
G1 X154.50200 Y152.50200 Z8.20000 E0.40679 F2400.00000
G1 X166.82899 Y152.50200 Z8.20000 E0.40679 F2400.00000
G1 X166.82899 Y164.82899 Z8.20000 E0.40679 F2400.00000
G1 X164.11955 Y164.82899 Z8.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 324
G0 X166.82899 Y164.82899 Z8.60000 F20000.00000
G0 X89.17100 Y164.82899 Z8.60000 F20000.00000
G0 X89.17100 Y164.82899 Z8.40000 F20000.00000
G0 X89.17100 Y164.82899 Z8.20000 F20000.00000
; Layers: 325
G0 X89.17100 Y164.82899 Z8.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.17100 Y152.50200 Z8.20000 E0.40679 F2400.00000
G1 X101.49800 Y152.50200 Z8.20000 E0.40679 F2400.00000
G1 X101.49800 Y164.82899 Z8.20000 E0.40679 F2400.00000
G1 X89.17100 Y164.82899 Z8.20000 E0.40679 F2400.00000
G1 X89.17100 Y162.11955 Z8.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 326
G0 X89.17100 Y164.82899 Z8.60000 F20000.00000
G0 X89.41400 Y87.41400 Z8.60000 F20000.00000
G0 X89.41400 Y87.41400 Z8.40000 F20000.00000
; Layers: 327
G0 X89.41400 Y87.41400 Z8.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.74100 Y87.41400 Z8.40000 E0.40679 F2400.00000
G1 X101.74100 Y99.74100 Z8.40000 E0.40679 F2400.00000
G1 X89.41400 Y99.74100 Z8.40000 E0.40679 F2400.00000
G1 X89.41400 Y87.41400 Z8.40000 E0.40679 F2400.00000
G1 X92.12345 Y87.41400 Z8.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 328
G0 X89.41400 Y87.41400 Z8.80000 F20000.00000
G0 X166.58600 Y87.41400 Z8.80000 F20000.00000
G0 X166.58600 Y87.41400 Z8.60000 F20000.00000
G0 X166.58600 Y87.41400 Z8.40000 F20000.00000
; Layers: 329
G0 X166.58600 Y87.41400 Z8.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.58600 Y99.74100 Z8.40000 E0.40679 F2400.00000
G1 X154.25900 Y99.74100 Z8.40000 E0.40679 F2400.00000
G1 X154.25900 Y87.41400 Z8.40000 E0.40679 F2400.00000
G1 X166.58600 Y87.41400 Z8.40000 E0.40679 F2400.00000
G1 X166.58600 Y90.12345 Z8.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 330
G0 X166.58600 Y87.41400 Z8.80000 F20000.00000
G0 X166.58600 Y164.58600 Z8.80000 F20000.00000
G0 X166.58600 Y164.58600 Z8.60000 F20000.00000
G0 X166.58600 Y164.58600 Z8.40000 F20000.00000
; Layers: 331
G0 X166.58600 Y164.58600 Z8.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.25900 Y164.58600 Z8.40000 E0.40679 F2400.00000
G1 X154.25900 Y152.25900 Z8.40000 E0.40679 F2400.00000
G1 X166.58600 Y152.25900 Z8.40000 E0.40679 F2400.00000
G1 X166.58600 Y164.58600 Z8.40000 E0.40679 F2400.00000
G1 X163.87655 Y164.58600 Z8.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 332
G0 X166.58600 Y164.58600 Z8.80000 F20000.00000
G0 X89.41400 Y164.58600 Z8.80000 F20000.00000
G0 X89.41400 Y164.58600 Z8.60000 F20000.00000
G0 X89.41400 Y164.58600 Z8.40000 F20000.00000
; Layers: 333
G0 X89.41400 Y164.58600 Z8.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.41400 Y152.25900 Z8.40000 E0.40679 F2400.00000
G1 X101.74100 Y152.25900 Z8.40000 E0.40679 F2400.00000
G1 X101.74100 Y164.58600 Z8.40000 E0.40679 F2400.00000
G1 X89.41400 Y164.58600 Z8.40000 E0.40679 F2400.00000
G1 X89.41400 Y161.87655 Z8.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 334
G0 X89.41400 Y164.58600 Z8.80000 F20000.00000
G0 X89.65700 Y87.65700 Z8.80000 F20000.00000
G0 X89.65700 Y87.65700 Z8.60000 F20000.00000
; Layers: 335
G0 X89.65700 Y87.65700 Z8.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.98400 Y87.65700 Z8.60000 E0.40679 F2400.00000
G1 X101.98400 Y99.98400 Z8.60000 E0.40679 F2400.00000
G1 X89.65700 Y99.98400 Z8.60000 E0.40679 F2400.00000
G1 X89.65700 Y87.65700 Z8.60000 E0.40679 F2400.00000
G1 X92.36645 Y87.65700 Z8.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 336
G0 X89.65700 Y87.65700 Z9.00000 F20000.00000
G0 X166.34300 Y87.65700 Z9.00000 F20000.00000
G0 X166.34300 Y87.65700 Z8.80000 F20000.00000
G0 X166.34300 Y87.65700 Z8.60000 F20000.00000
; Layers: 337
G0 X166.34300 Y87.65700 Z8.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.34300 Y99.98400 Z8.60000 E0.40679 F2400.00000
G1 X154.01601 Y99.98400 Z8.60000 E0.40679 F2400.00000
G1 X154.01601 Y87.65700 Z8.60000 E0.40679 F2400.00000
G1 X166.34300 Y87.65700 Z8.60000 E0.40679 F2400.00000
G1 X166.34300 Y90.36645 Z8.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 338
G0 X166.34300 Y87.65700 Z9.00000 F20000.00000
G0 X166.34300 Y164.34300 Z9.00000 F20000.00000
G0 X166.34300 Y164.34300 Z8.80000 F20000.00000
G0 X166.34300 Y164.34300 Z8.60000 F20000.00000
; Layers: 339
G0 X166.34300 Y164.34300 Z8.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.01601 Y164.34300 Z8.60000 E0.40679 F2400.00000
G1 X154.01601 Y152.01601 Z8.60000 E0.40679 F2400.00000
G1 X166.34300 Y152.01601 Z8.60000 E0.40679 F2400.00000
G1 X166.34300 Y164.34300 Z8.60000 E0.40679 F2400.00000
G1 X163.63355 Y164.34300 Z8.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 340
G0 X166.34300 Y164.34300 Z9.00000 F20000.00000
G0 X89.65700 Y164.34300 Z9.00000 F20000.00000
G0 X89.65700 Y164.34300 Z8.80000 F20000.00000
G0 X89.65700 Y164.34300 Z8.60000 F20000.00000
; Layers: 341
G0 X89.65700 Y164.34300 Z8.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.65700 Y152.01601 Z8.60000 E0.40679 F2400.00000
G1 X101.98400 Y152.01601 Z8.60000 E0.40679 F2400.00000
G1 X101.98400 Y164.34300 Z8.60000 E0.40679 F2400.00000
G1 X89.65700 Y164.34300 Z8.60000 E0.40679 F2400.00000
G1 X89.65700 Y161.63355 Z8.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 342
G0 X89.65700 Y164.34300 Z9.00000 F20000.00000
G0 X89.89900 Y87.89900 Z9.00000 F20000.00000
G0 X89.89900 Y87.89900 Z8.80000 F20000.00000
; Layers: 343
G0 X89.89900 Y87.89900 Z8.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.22600 Y87.89900 Z8.80000 E0.40679 F2400.00000
G1 X102.22600 Y100.22600 Z8.80000 E0.40679 F2400.00000
G1 X89.89900 Y100.22600 Z8.80000 E0.40679 F2400.00000
G1 X89.89900 Y87.89900 Z8.80000 E0.40679 F2400.00000
G1 X92.60845 Y87.89900 Z8.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 344
G0 X89.89900 Y87.89900 Z9.20000 F20000.00000
G0 X166.10100 Y87.89900 Z9.20000 F20000.00000
G0 X166.10100 Y87.89900 Z9.00000 F20000.00000
G0 X166.10100 Y87.89900 Z8.80000 F20000.00000
; Layers: 345
G0 X166.10100 Y87.89900 Z8.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.10100 Y100.22600 Z8.80000 E0.40679 F2400.00000
G1 X153.77400 Y100.22600 Z8.80000 E0.40679 F2400.00000
G1 X153.77400 Y87.89900 Z8.80000 E0.40679 F2400.00000
G1 X166.10100 Y87.89900 Z8.80000 E0.40679 F2400.00000
G1 X166.10100 Y90.60845 Z8.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 346
G0 X166.10100 Y87.89900 Z9.20000 F20000.00000
G0 X166.10100 Y164.10100 Z9.20000 F20000.00000
G0 X166.10100 Y164.10100 Z9.00000 F20000.00000
G0 X166.10100 Y164.10100 Z8.80000 F20000.00000
; Layers: 347
G0 X166.10100 Y164.10100 Z8.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.77400 Y164.10100 Z8.80000 E0.40679 F2400.00000
G1 X153.77400 Y151.77400 Z8.80000 E0.40679 F2400.00000
G1 X166.10100 Y151.77400 Z8.80000 E0.40679 F2400.00000
G1 X166.10100 Y164.10100 Z8.80000 E0.40679 F2400.00000
G1 X163.39155 Y164.10100 Z8.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 348
G0 X166.10100 Y164.10100 Z9.20000 F20000.00000
G0 X89.89900 Y164.10100 Z9.20000 F20000.00000
G0 X89.89900 Y164.10100 Z9.00000 F20000.00000
G0 X89.89900 Y164.10100 Z8.80000 F20000.00000
; Layers: 349
G0 X89.89900 Y164.10100 Z8.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.89900 Y151.77400 Z8.80000 E0.40679 F2400.00000
G1 X102.22600 Y151.77400 Z8.80000 E0.40679 F2400.00000
G1 X102.22600 Y164.10100 Z8.80000 E0.40679 F2400.00000
G1 X89.89900 Y164.10100 Z8.80000 E0.40679 F2400.00000
G1 X89.89900 Y161.39155 Z8.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 350
G0 X89.89900 Y164.10100 Z9.20000 F20000.00000
G0 X90.14200 Y88.14200 Z9.20000 F20000.00000
G0 X90.14200 Y88.14200 Z9.00000 F20000.00000
; Layers: 351
G0 X90.14200 Y88.14200 Z9.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.46900 Y88.14200 Z9.00000 E0.40679 F2400.00000
G1 X102.46900 Y100.46900 Z9.00000 E0.40679 F2400.00000
G1 X90.14200 Y100.46900 Z9.00000 E0.40679 F2400.00000
G1 X90.14200 Y88.14200 Z9.00000 E0.40679 F2400.00000
G1 X92.85145 Y88.14200 Z9.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 352
G0 X90.14200 Y88.14200 Z9.40000 F20000.00000
G0 X165.85800 Y88.14200 Z9.40000 F20000.00000
G0 X165.85800 Y88.14200 Z9.20000 F20000.00000
G0 X165.85800 Y88.14200 Z9.00000 F20000.00000
; Layers: 353
G0 X165.85800 Y88.14200 Z9.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.85800 Y100.46900 Z9.00000 E0.40679 F2400.00000
G1 X153.53101 Y100.46900 Z9.00000 E0.40679 F2400.00000
G1 X153.53101 Y88.14200 Z9.00000 E0.40679 F2400.00000
G1 X165.85800 Y88.14200 Z9.00000 E0.40679 F2400.00000
G1 X165.85800 Y90.85145 Z9.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 354
G0 X165.85800 Y88.14200 Z9.40000 F20000.00000
G0 X165.85800 Y163.85800 Z9.40000 F20000.00000
G0 X165.85800 Y163.85800 Z9.20000 F20000.00000
G0 X165.85800 Y163.85800 Z9.00000 F20000.00000
; Layers: 355
G0 X165.85800 Y163.85800 Z9.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.53101 Y163.85800 Z9.00000 E0.40679 F2400.00000
G1 X153.53101 Y151.53101 Z9.00000 E0.40679 F2400.00000
G1 X165.85800 Y151.53101 Z9.00000 E0.40679 F2400.00000
G1 X165.85800 Y163.85800 Z9.00000 E0.40679 F2400.00000
G1 X163.14855 Y163.85800 Z9.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 356
G0 X165.85800 Y163.85800 Z9.40000 F20000.00000
G0 X90.14200 Y163.85800 Z9.40000 F20000.00000
G0 X90.14200 Y163.85800 Z9.20000 F20000.00000
G0 X90.14200 Y163.85800 Z9.00000 F20000.00000
; Layers: 357
G0 X90.14200 Y163.85800 Z9.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.14200 Y151.53101 Z9.00000 E0.40679 F2400.00000
G1 X102.46900 Y151.53101 Z9.00000 E0.40679 F2400.00000
G1 X102.46900 Y163.85800 Z9.00000 E0.40679 F2400.00000
G1 X90.14200 Y163.85800 Z9.00000 E0.40679 F2400.00000
G1 X90.14200 Y161.14855 Z9.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 358
G0 X90.14200 Y163.85800 Z9.40000 F20000.00000
G0 X90.38500 Y88.38500 Z9.40000 F20000.00000
G0 X90.38500 Y88.38500 Z9.20000 F20000.00000
; Layers: 359
G0 X90.38500 Y88.38500 Z9.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.71200 Y88.38500 Z9.20000 E0.40679 F2400.00000
G1 X102.71200 Y100.71200 Z9.20000 E0.40679 F2400.00000
G1 X90.38500 Y100.71200 Z9.20000 E0.40679 F2400.00000
G1 X90.38500 Y88.38500 Z9.20000 E0.40679 F2400.00000
G1 X93.09445 Y88.38500 Z9.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 360
G0 X90.38500 Y88.38500 Z9.60000 F20000.00000
G0 X165.61501 Y88.38500 Z9.60000 F20000.00000
G0 X165.61501 Y88.38500 Z9.40000 F20000.00000
G0 X165.61501 Y88.38500 Z9.20000 F20000.00000
; Layers: 361
G0 X165.61501 Y88.38500 Z9.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.61501 Y100.71200 Z9.20000 E0.40679 F2400.00000
G1 X153.28799 Y100.71200 Z9.20000 E0.40679 F2400.00000
G1 X153.28799 Y88.38500 Z9.20000 E0.40679 F2400.00000
G1 X165.61501 Y88.38500 Z9.20000 E0.40679 F2400.00000
G1 X165.61501 Y91.09445 Z9.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 362
G0 X165.61501 Y88.38500 Z9.60000 F20000.00000
G0 X165.61501 Y163.61501 Z9.60000 F20000.00000
G0 X165.61501 Y163.61501 Z9.40000 F20000.00000
G0 X165.61501 Y163.61501 Z9.20000 F20000.00000
; Layers: 363
G0 X165.61501 Y163.61501 Z9.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.28799 Y163.61501 Z9.20000 E0.40679 F2400.00000
G1 X153.28799 Y151.28799 Z9.20000 E0.40679 F2400.00000
G1 X165.61501 Y151.28799 Z9.20000 E0.40679 F2400.00000
G1 X165.61501 Y163.61501 Z9.20000 E0.40679 F2400.00000
G1 X162.90556 Y163.61501 Z9.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 364
G0 X165.61501 Y163.61501 Z9.60000 F20000.00000
G0 X90.38500 Y163.61501 Z9.60000 F20000.00000
G0 X90.38500 Y163.61501 Z9.40000 F20000.00000
G0 X90.38500 Y163.61501 Z9.20000 F20000.00000
; Layers: 365
G0 X90.38500 Y163.61501 Z9.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.38500 Y151.28799 Z9.20000 E0.40679 F2400.00000
G1 X102.71200 Y151.28799 Z9.20000 E0.40679 F2400.00000
G1 X102.71200 Y163.61501 Z9.20000 E0.40679 F2400.00000
G1 X90.38500 Y163.61501 Z9.20000 E0.40679 F2400.00000
G1 X90.38500 Y160.90556 Z9.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 366
G0 X90.38500 Y163.61501 Z9.60000 F20000.00000
G0 X90.62700 Y88.62700 Z9.60000 F20000.00000
G0 X90.62700 Y88.62700 Z9.40000 F20000.00000
; Layers: 367
G0 X90.62700 Y88.62700 Z9.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.95500 Y88.62700 Z9.40000 E0.40682 F2400.00000
G1 X102.95500 Y100.95500 Z9.40000 E0.40682 F2400.00000
G1 X90.62700 Y100.95500 Z9.40000 E0.40682 F2400.00000
G1 X90.62700 Y88.62700 Z9.40000 E0.40682 F2400.00000
G1 X93.33645 Y88.62700 Z9.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 368
G0 X90.62700 Y88.62700 Z9.80000 F20000.00000
G0 X165.37300 Y88.62700 Z9.80000 F20000.00000
G0 X165.37300 Y88.62700 Z9.60000 F20000.00000
G0 X165.37300 Y88.62700 Z9.40000 F20000.00000
; Layers: 369
G0 X165.37300 Y88.62700 Z9.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.37300 Y100.95500 Z9.40000 E0.40682 F2400.00000
G1 X153.04500 Y100.95500 Z9.40000 E0.40682 F2400.00000
G1 X153.04500 Y88.62700 Z9.40000 E0.40682 F2400.00000
G1 X165.37300 Y88.62700 Z9.40000 E0.40682 F2400.00000
G1 X165.37300 Y91.33645 Z9.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 370
G0 X165.37300 Y88.62700 Z9.80000 F20000.00000
G0 X165.37300 Y163.37300 Z9.80000 F20000.00000
G0 X165.37300 Y163.37300 Z9.60000 F20000.00000
G0 X165.37300 Y163.37300 Z9.40000 F20000.00000
; Layers: 371
G0 X165.37300 Y163.37300 Z9.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.04500 Y163.37300 Z9.40000 E0.40682 F2400.00000
G1 X153.04500 Y151.04500 Z9.40000 E0.40682 F2400.00000
G1 X165.37300 Y151.04500 Z9.40000 E0.40682 F2400.00000
G1 X165.37300 Y163.37300 Z9.40000 E0.40682 F2400.00000
G1 X162.66355 Y163.37300 Z9.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 372
G0 X165.37300 Y163.37300 Z9.80000 F20000.00000
G0 X90.62700 Y163.37300 Z9.80000 F20000.00000
G0 X90.62700 Y163.37300 Z9.60000 F20000.00000
G0 X90.62700 Y163.37300 Z9.40000 F20000.00000
; Layers: 373
G0 X90.62700 Y163.37300 Z9.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.62700 Y151.04500 Z9.40000 E0.40682 F2400.00000
G1 X102.95500 Y151.04500 Z9.40000 E0.40682 F2400.00000
G1 X102.95500 Y163.37300 Z9.40000 E0.40682 F2400.00000
G1 X90.62700 Y163.37300 Z9.40000 E0.40682 F2400.00000
G1 X90.62700 Y160.66355 Z9.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 374
G0 X90.62700 Y163.37300 Z9.80000 F20000.00000
G0 X90.87000 Y88.87000 Z9.80000 F20000.00000
G0 X90.87000 Y88.87000 Z9.60000 F20000.00000
; Layers: 375
G0 X90.87000 Y88.87000 Z9.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.19800 Y88.87000 Z9.60000 E0.40682 F2400.00000
G1 X103.19800 Y101.19800 Z9.60000 E0.40682 F2400.00000
G1 X90.87000 Y101.19800 Z9.60000 E0.40682 F2400.00000
G1 X90.87000 Y88.87000 Z9.60000 E0.40682 F2400.00000
G1 X93.57945 Y88.87000 Z9.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 376
G0 X90.87000 Y88.87000 Z10.00000 F20000.00000
G0 X165.13000 Y88.87000 Z10.00000 F20000.00000
G0 X165.13000 Y88.87000 Z9.80000 F20000.00000
G0 X165.13000 Y88.87000 Z9.60000 F20000.00000
; Layers: 377
G0 X165.13000 Y88.87000 Z9.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.13000 Y101.19800 Z9.60000 E0.40682 F2400.00000
G1 X152.80200 Y101.19800 Z9.60000 E0.40682 F2400.00000
G1 X152.80200 Y88.87000 Z9.60000 E0.40682 F2400.00000
G1 X165.13000 Y88.87000 Z9.60000 E0.40682 F2400.00000
G1 X165.13000 Y91.57945 Z9.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 378
G0 X165.13000 Y88.87000 Z10.00000 F20000.00000
G0 X165.13000 Y163.13000 Z10.00000 F20000.00000
G0 X165.13000 Y163.13000 Z9.80000 F20000.00000
G0 X165.13000 Y163.13000 Z9.60000 F20000.00000
; Layers: 379
G0 X165.13000 Y163.13000 Z9.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.80200 Y163.13000 Z9.60000 E0.40682 F2400.00000
G1 X152.80200 Y150.80200 Z9.60000 E0.40682 F2400.00000
G1 X165.13000 Y150.80200 Z9.60000 E0.40682 F2400.00000
G1 X165.13000 Y163.13000 Z9.60000 E0.40682 F2400.00000
G1 X162.42056 Y163.13000 Z9.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 380
G0 X165.13000 Y163.13000 Z10.00000 F20000.00000
G0 X90.87000 Y163.13000 Z10.00000 F20000.00000
G0 X90.87000 Y163.13000 Z9.80000 F20000.00000
G0 X90.87000 Y163.13000 Z9.60000 F20000.00000
; Layers: 381
G0 X90.87000 Y163.13000 Z9.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.87000 Y150.80200 Z9.60000 E0.40682 F2400.00000
G1 X103.19800 Y150.80200 Z9.60000 E0.40682 F2400.00000
G1 X103.19800 Y163.13000 Z9.60000 E0.40682 F2400.00000
G1 X90.87000 Y163.13000 Z9.60000 E0.40682 F2400.00000
G1 X90.87000 Y160.42056 Z9.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 382
G0 X90.87000 Y163.13000 Z10.00000 F20000.00000
G0 X91.11300 Y89.11300 Z10.00000 F20000.00000
G0 X91.11300 Y89.11300 Z9.80000 F20000.00000
; Layers: 383
G0 X91.11300 Y89.11300 Z9.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.44100 Y89.11300 Z9.80000 E0.40682 F2400.00000
G1 X103.44100 Y101.44100 Z9.80000 E0.40682 F2400.00000
G1 X91.11300 Y101.44100 Z9.80000 E0.40682 F2400.00000
G1 X91.11300 Y89.11300 Z9.80000 E0.40682 F2400.00000
G1 X93.82245 Y89.11300 Z9.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 384
G0 X91.11300 Y89.11300 Z10.20000 F20000.00000
G0 X164.88699 Y89.11300 Z10.20000 F20000.00000
G0 X164.88699 Y89.11300 Z10.00000 F20000.00000
G0 X164.88699 Y89.11300 Z9.80000 F20000.00000
; Layers: 385
G0 X164.88699 Y89.11300 Z9.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.88699 Y101.44100 Z9.80000 E0.40682 F2400.00000
G1 X152.55901 Y101.44100 Z9.80000 E0.40682 F2400.00000
G1 X152.55901 Y89.11300 Z9.80000 E0.40682 F2400.00000
G1 X164.88699 Y89.11300 Z9.80000 E0.40682 F2400.00000
G1 X164.88699 Y91.82245 Z9.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 386
G0 X164.88699 Y89.11300 Z10.20000 F20000.00000
G0 X164.88699 Y162.88699 Z10.20000 F20000.00000
G0 X164.88699 Y162.88699 Z10.00000 F20000.00000
G0 X164.88699 Y162.88699 Z9.80000 F20000.00000
; Layers: 387
G0 X164.88699 Y162.88699 Z9.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.55901 Y162.88699 Z9.80000 E0.40682 F2400.00000
G1 X152.55901 Y150.55901 Z9.80000 E0.40682 F2400.00000
G1 X164.88699 Y150.55901 Z9.80000 E0.40682 F2400.00000
G1 X164.88699 Y162.88699 Z9.80000 E0.40682 F2400.00000
G1 X162.17755 Y162.88699 Z9.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 388
G0 X164.88699 Y162.88699 Z10.20000 F20000.00000
G0 X91.11300 Y162.88699 Z10.20000 F20000.00000
G0 X91.11300 Y162.88699 Z10.00000 F20000.00000
G0 X91.11300 Y162.88699 Z9.80000 F20000.00000
; Layers: 389
G0 X91.11300 Y162.88699 Z9.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.11300 Y150.55901 Z9.80000 E0.40682 F2400.00000
G1 X103.44100 Y150.55901 Z9.80000 E0.40682 F2400.00000
G1 X103.44100 Y162.88699 Z9.80000 E0.40682 F2400.00000
G1 X91.11300 Y162.88699 Z9.80000 E0.40682 F2400.00000
G1 X91.11300 Y160.17755 Z9.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 390
G0 X91.11300 Y162.88699 Z10.20000 F20000.00000
G0 X91.35500 Y89.35500 Z10.20000 F20000.00000
G0 X91.35500 Y89.35500 Z10.00000 F20000.00000
; Layers: 391
G0 X91.35500 Y89.35500 Z10.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.68400 Y89.35500 Z10.00000 E0.40686 F2400.00000
G1 X103.68400 Y101.68400 Z10.00000 E0.40686 F2400.00000
G1 X91.35500 Y101.68400 Z10.00000 E0.40686 F2400.00000
G1 X91.35500 Y89.35500 Z10.00000 E0.40686 F2400.00000
G1 X94.06445 Y89.35500 Z10.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 392
G0 X91.35500 Y89.35500 Z10.40000 F20000.00000
G0 X164.64500 Y89.35500 Z10.40000 F20000.00000
G0 X164.64500 Y89.35500 Z10.20000 F20000.00000
G0 X164.64500 Y89.35500 Z10.00000 F20000.00000
; Layers: 393
G0 X164.64500 Y89.35500 Z10.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.64500 Y101.68400 Z10.00000 E0.40686 F2400.00000
G1 X152.31599 Y101.68400 Z10.00000 E0.40686 F2400.00000
G1 X152.31599 Y89.35500 Z10.00000 E0.40686 F2400.00000
G1 X164.64500 Y89.35500 Z10.00000 E0.40686 F2400.00000
G1 X164.64500 Y92.06445 Z10.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 394
G0 X164.64500 Y89.35500 Z10.40000 F20000.00000
G0 X164.64500 Y162.64500 Z10.40000 F20000.00000
G0 X164.64500 Y162.64500 Z10.20000 F20000.00000
G0 X164.64500 Y162.64500 Z10.00000 F20000.00000
; Layers: 395
G0 X164.64500 Y162.64500 Z10.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.31599 Y162.64500 Z10.00000 E0.40686 F2400.00000
G1 X152.31599 Y150.31599 Z10.00000 E0.40686 F2400.00000
G1 X164.64500 Y150.31599 Z10.00000 E0.40686 F2400.00000
G1 X164.64500 Y162.64500 Z10.00000 E0.40686 F2400.00000
G1 X161.93556 Y162.64500 Z10.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 396
G0 X164.64500 Y162.64500 Z10.40000 F20000.00000
G0 X91.35500 Y162.64500 Z10.40000 F20000.00000
G0 X91.35500 Y162.64500 Z10.20000 F20000.00000
G0 X91.35500 Y162.64500 Z10.00000 F20000.00000
; Layers: 397
G0 X91.35500 Y162.64500 Z10.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.35500 Y150.31599 Z10.00000 E0.40686 F2400.00000
G1 X103.68400 Y150.31599 Z10.00000 E0.40686 F2400.00000
G1 X103.68400 Y162.64500 Z10.00000 E0.40686 F2400.00000
G1 X91.35500 Y162.64500 Z10.00000 E0.40686 F2400.00000
G1 X91.35500 Y159.93556 Z10.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 398
G0 X91.35500 Y162.64500 Z10.40000 F20000.00000
G0 X91.59800 Y89.59800 Z10.40000 F20000.00000
G0 X91.59800 Y89.59800 Z10.20000 F20000.00000
; Layers: 399
G0 X91.59800 Y89.59800 Z10.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.92600 Y89.59800 Z10.20000 E0.40682 F2400.00000
G1 X103.92600 Y101.92600 Z10.20000 E0.40682 F2400.00000
G1 X91.59800 Y101.92600 Z10.20000 E0.40682 F2400.00000
G1 X91.59800 Y89.59800 Z10.20000 E0.40682 F2400.00000
G1 X94.30745 Y89.59800 Z10.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 400
G0 X91.59800 Y89.59800 Z10.60000 F20000.00000
G0 X164.40199 Y89.59800 Z10.60000 F20000.00000
G0 X164.40199 Y89.59800 Z10.40000 F20000.00000
G0 X164.40199 Y89.59800 Z10.20000 F20000.00000
; Layers: 401
G0 X164.40199 Y89.59800 Z10.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.40199 Y101.92600 Z10.20000 E0.40682 F2400.00000
G1 X152.07401 Y101.92600 Z10.20000 E0.40682 F2400.00000
G1 X152.07401 Y89.59800 Z10.20000 E0.40682 F2400.00000
G1 X164.40199 Y89.59800 Z10.20000 E0.40682 F2400.00000
G1 X164.40199 Y92.30745 Z10.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 402
G0 X164.40199 Y89.59800 Z10.60000 F20000.00000
G0 X164.40199 Y162.40199 Z10.60000 F20000.00000
G0 X164.40199 Y162.40199 Z10.40000 F20000.00000
G0 X164.40199 Y162.40199 Z10.20000 F20000.00000
; Layers: 403
G0 X164.40199 Y162.40199 Z10.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.07401 Y162.40199 Z10.20000 E0.40682 F2400.00000
G1 X152.07401 Y150.07401 Z10.20000 E0.40682 F2400.00000
G1 X164.40199 Y150.07401 Z10.20000 E0.40682 F2400.00000
G1 X164.40199 Y162.40199 Z10.20000 E0.40682 F2400.00000
G1 X161.69255 Y162.40199 Z10.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 404
G0 X164.40199 Y162.40199 Z10.60000 F20000.00000
G0 X91.59800 Y162.40199 Z10.60000 F20000.00000
G0 X91.59800 Y162.40199 Z10.40000 F20000.00000
G0 X91.59800 Y162.40199 Z10.20000 F20000.00000
; Layers: 405
G0 X91.59800 Y162.40199 Z10.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.59800 Y150.07401 Z10.20000 E0.40682 F2400.00000
G1 X103.92600 Y150.07401 Z10.20000 E0.40682 F2400.00000
G1 X103.92600 Y162.40199 Z10.20000 E0.40682 F2400.00000
G1 X91.59800 Y162.40199 Z10.20000 E0.40682 F2400.00000
G1 X91.59800 Y159.69255 Z10.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 406
G0 X91.59800 Y162.40199 Z10.60000 F20000.00000
G0 X91.84100 Y89.84100 Z10.60000 F20000.00000
G0 X91.84100 Y89.84100 Z10.40000 F20000.00000
; Layers: 407
G0 X91.84100 Y89.84100 Z10.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.16900 Y89.84100 Z10.40000 E0.40682 F2400.00000
G1 X104.16900 Y102.16900 Z10.40000 E0.40682 F2400.00000
G1 X91.84100 Y102.16900 Z10.40000 E0.40682 F2400.00000
G1 X91.84100 Y89.84100 Z10.40000 E0.40682 F2400.00000
G1 X94.55045 Y89.84100 Z10.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 408
G0 X91.84100 Y89.84100 Z10.80000 F20000.00000
G0 X164.15900 Y89.84100 Z10.80000 F20000.00000
G0 X164.15900 Y89.84100 Z10.60000 F20000.00000
G0 X164.15900 Y89.84100 Z10.40000 F20000.00000
; Layers: 409
G0 X164.15900 Y89.84100 Z10.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.15900 Y102.16900 Z10.40000 E0.40682 F2400.00000
G1 X151.83099 Y102.16900 Z10.40000 E0.40682 F2400.00000
G1 X151.83099 Y89.84100 Z10.40000 E0.40682 F2400.00000
G1 X164.15900 Y89.84100 Z10.40000 E0.40682 F2400.00000
G1 X164.15900 Y92.55045 Z10.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 410
G0 X164.15900 Y89.84100 Z10.80000 F20000.00000
G0 X164.15900 Y162.15900 Z10.80000 F20000.00000
G0 X164.15900 Y162.15900 Z10.60000 F20000.00000
G0 X164.15900 Y162.15900 Z10.40000 F20000.00000
; Layers: 411
G0 X164.15900 Y162.15900 Z10.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.83099 Y162.15900 Z10.40000 E0.40682 F2400.00000
G1 X151.83099 Y149.83099 Z10.40000 E0.40682 F2400.00000
G1 X164.15900 Y149.83099 Z10.40000 E0.40682 F2400.00000
G1 X164.15900 Y162.15900 Z10.40000 E0.40682 F2400.00000
G1 X161.44955 Y162.15900 Z10.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 412
G0 X164.15900 Y162.15900 Z10.80000 F20000.00000
G0 X91.84100 Y162.15900 Z10.80000 F20000.00000
G0 X91.84100 Y162.15900 Z10.60000 F20000.00000
G0 X91.84100 Y162.15900 Z10.40000 F20000.00000
; Layers: 413
G0 X91.84100 Y162.15900 Z10.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.84100 Y149.83099 Z10.40000 E0.40682 F2400.00000
G1 X104.16900 Y149.83099 Z10.40000 E0.40682 F2400.00000
G1 X104.16900 Y162.15900 Z10.40000 E0.40682 F2400.00000
G1 X91.84100 Y162.15900 Z10.40000 E0.40682 F2400.00000
G1 X91.84100 Y159.44955 Z10.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 414
G0 X91.84100 Y162.15900 Z10.80000 F20000.00000
G0 X92.08400 Y90.08400 Z10.80000 F20000.00000
G0 X92.08400 Y90.08400 Z10.60000 F20000.00000
; Layers: 415
G0 X92.08400 Y90.08400 Z10.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.41200 Y90.08400 Z10.60000 E0.40682 F2400.00000
G1 X104.41200 Y102.41200 Z10.60000 E0.40682 F2400.00000
G1 X92.08400 Y102.41200 Z10.60000 E0.40682 F2400.00000
G1 X92.08400 Y90.08400 Z10.60000 E0.40682 F2400.00000
G1 X94.79345 Y90.08400 Z10.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 416
G0 X92.08400 Y90.08400 Z11.00000 F20000.00000
G0 X163.91600 Y90.08400 Z11.00000 F20000.00000
G0 X163.91600 Y90.08400 Z10.80000 F20000.00000
G0 X163.91600 Y90.08400 Z10.60000 F20000.00000
; Layers: 417
G0 X163.91600 Y90.08400 Z10.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.91600 Y102.41200 Z10.60000 E0.40682 F2400.00000
G1 X151.58800 Y102.41200 Z10.60000 E0.40682 F2400.00000
G1 X151.58800 Y90.08400 Z10.60000 E0.40682 F2400.00000
G1 X163.91600 Y90.08400 Z10.60000 E0.40682 F2400.00000
G1 X163.91600 Y92.79345 Z10.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 418
G0 X163.91600 Y90.08400 Z11.00000 F20000.00000
G0 X163.91600 Y161.91600 Z11.00000 F20000.00000
G0 X163.91600 Y161.91600 Z10.80000 F20000.00000
G0 X163.91600 Y161.91600 Z10.60000 F20000.00000
; Layers: 419
G0 X163.91600 Y161.91600 Z10.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.58800 Y161.91600 Z10.60000 E0.40682 F2400.00000
G1 X151.58800 Y149.58800 Z10.60000 E0.40682 F2400.00000
G1 X163.91600 Y149.58800 Z10.60000 E0.40682 F2400.00000
G1 X163.91600 Y161.91600 Z10.60000 E0.40682 F2400.00000
G1 X161.20655 Y161.91600 Z10.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 420
G0 X163.91600 Y161.91600 Z11.00000 F20000.00000
G0 X92.08400 Y161.91600 Z11.00000 F20000.00000
G0 X92.08400 Y161.91600 Z10.80000 F20000.00000
G0 X92.08400 Y161.91600 Z10.60000 F20000.00000
; Layers: 421
G0 X92.08400 Y161.91600 Z10.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.08400 Y149.58800 Z10.60000 E0.40682 F2400.00000
G1 X104.41200 Y149.58800 Z10.60000 E0.40682 F2400.00000
G1 X104.41200 Y161.91600 Z10.60000 E0.40682 F2400.00000
G1 X92.08400 Y161.91600 Z10.60000 E0.40682 F2400.00000
G1 X92.08400 Y159.20655 Z10.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 422
G0 X92.08400 Y161.91600 Z11.00000 F20000.00000
G0 X92.32600 Y90.32600 Z11.00000 F20000.00000
G0 X92.32600 Y90.32600 Z10.80000 F20000.00000
; Layers: 423
G0 X92.32600 Y90.32600 Z10.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.65500 Y90.32600 Z10.80000 E0.40686 F2400.00000
G1 X104.65500 Y102.65500 Z10.80000 E0.40686 F2400.00000
G1 X92.32600 Y102.65500 Z10.80000 E0.40686 F2400.00000
G1 X92.32600 Y90.32600 Z10.80000 E0.40686 F2400.00000
G1 X95.03544 Y90.32600 Z10.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 424
G0 X92.32600 Y90.32600 Z11.20000 F20000.00000
G0 X163.67400 Y90.32600 Z11.20000 F20000.00000
G0 X163.67400 Y90.32600 Z11.00000 F20000.00000
G0 X163.67400 Y90.32600 Z10.80000 F20000.00000
; Layers: 425
G0 X163.67400 Y90.32600 Z10.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.67400 Y102.65500 Z10.80000 E0.40686 F2400.00000
G1 X151.34500 Y102.65500 Z10.80000 E0.40686 F2400.00000
G1 X151.34500 Y90.32600 Z10.80000 E0.40686 F2400.00000
G1 X163.67400 Y90.32600 Z10.80000 E0.40686 F2400.00000
G1 X163.67400 Y93.03544 Z10.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 426
G0 X163.67400 Y90.32600 Z11.20000 F20000.00000
G0 X163.67400 Y161.67400 Z11.20000 F20000.00000
G0 X163.67400 Y161.67400 Z11.00000 F20000.00000
G0 X163.67400 Y161.67400 Z10.80000 F20000.00000
; Layers: 427
G0 X163.67400 Y161.67400 Z10.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.34500 Y161.67400 Z10.80000 E0.40686 F2400.00000
G1 X151.34500 Y149.34500 Z10.80000 E0.40686 F2400.00000
G1 X163.67400 Y149.34500 Z10.80000 E0.40686 F2400.00000
G1 X163.67400 Y161.67400 Z10.80000 E0.40686 F2400.00000
G1 X160.96455 Y161.67400 Z10.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 428
G0 X163.67400 Y161.67400 Z11.20000 F20000.00000
G0 X92.32600 Y161.67400 Z11.20000 F20000.00000
G0 X92.32600 Y161.67400 Z11.00000 F20000.00000
G0 X92.32600 Y161.67400 Z10.80000 F20000.00000
; Layers: 429
G0 X92.32600 Y161.67400 Z10.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.32600 Y149.34500 Z10.80000 E0.40686 F2400.00000
G1 X104.65500 Y149.34500 Z10.80000 E0.40686 F2400.00000
G1 X104.65500 Y161.67400 Z10.80000 E0.40686 F2400.00000
G1 X92.32600 Y161.67400 Z10.80000 E0.40686 F2400.00000
G1 X92.32600 Y158.96455 Z10.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 430
G0 X92.32600 Y161.67400 Z11.20000 F20000.00000
G0 X92.56900 Y90.56900 Z11.20000 F20000.00000
G0 X92.56900 Y90.56900 Z11.00000 F20000.00000
; Layers: 431
G0 X92.56900 Y90.56900 Z11.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.89800 Y90.56900 Z11.00000 E0.40686 F2400.00000
G1 X104.89800 Y102.89800 Z11.00000 E0.40686 F2400.00000
G1 X92.56900 Y102.89800 Z11.00000 E0.40686 F2400.00000
G1 X92.56900 Y90.56900 Z11.00000 E0.40686 F2400.00000
G1 X95.27845 Y90.56900 Z11.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 432
G0 X92.56900 Y90.56900 Z11.40000 F20000.00000
G0 X163.43100 Y90.56900 Z11.40000 F20000.00000
G0 X163.43100 Y90.56900 Z11.20000 F20000.00000
G0 X163.43100 Y90.56900 Z11.00000 F20000.00000
; Layers: 433
G0 X163.43100 Y90.56900 Z11.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.43100 Y102.89800 Z11.00000 E0.40686 F2400.00000
G1 X151.10201 Y102.89800 Z11.00000 E0.40686 F2400.00000
G1 X151.10201 Y90.56900 Z11.00000 E0.40686 F2400.00000
G1 X163.43100 Y90.56900 Z11.00000 E0.40686 F2400.00000
G1 X163.43100 Y93.27845 Z11.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 434
G0 X163.43100 Y90.56900 Z11.40000 F20000.00000
G0 X163.43100 Y161.43100 Z11.40000 F20000.00000
G0 X163.43100 Y161.43100 Z11.20000 F20000.00000
G0 X163.43100 Y161.43100 Z11.00000 F20000.00000
; Layers: 435
G0 X163.43100 Y161.43100 Z11.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.10201 Y161.43100 Z11.00000 E0.40686 F2400.00000
G1 X151.10201 Y149.10201 Z11.00000 E0.40686 F2400.00000
G1 X163.43100 Y149.10201 Z11.00000 E0.40686 F2400.00000
G1 X163.43100 Y161.43100 Z11.00000 E0.40686 F2400.00000
G1 X160.72155 Y161.43100 Z11.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 436
G0 X163.43100 Y161.43100 Z11.40000 F20000.00000
G0 X92.56900 Y161.43100 Z11.40000 F20000.00000
G0 X92.56900 Y161.43100 Z11.20000 F20000.00000
G0 X92.56900 Y161.43100 Z11.00000 F20000.00000
; Layers: 437
G0 X92.56900 Y161.43100 Z11.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.56900 Y149.10201 Z11.00000 E0.40686 F2400.00000
G1 X104.89800 Y149.10201 Z11.00000 E0.40686 F2400.00000
G1 X104.89800 Y161.43100 Z11.00000 E0.40686 F2400.00000
G1 X92.56900 Y161.43100 Z11.00000 E0.40686 F2400.00000
G1 X92.56900 Y158.72155 Z11.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 438
G0 X92.56900 Y161.43100 Z11.40000 F20000.00000
G0 X92.81200 Y90.81200 Z11.40000 F20000.00000
G0 X92.81200 Y90.81200 Z11.20000 F20000.00000
; Layers: 439
G0 X92.81200 Y90.81200 Z11.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.14100 Y90.81200 Z11.20000 E0.40686 F2400.00000
G1 X105.14100 Y103.14100 Z11.20000 E0.40686 F2400.00000
G1 X92.81200 Y103.14100 Z11.20000 E0.40686 F2400.00000
G1 X92.81200 Y90.81200 Z11.20000 E0.40686 F2400.00000
G1 X95.52144 Y90.81200 Z11.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 440
G0 X92.81200 Y90.81200 Z11.60000 F20000.00000
G0 X163.18800 Y90.81200 Z11.60000 F20000.00000
G0 X163.18800 Y90.81200 Z11.40000 F20000.00000
G0 X163.18800 Y90.81200 Z11.20000 F20000.00000
; Layers: 441
G0 X163.18800 Y90.81200 Z11.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.18800 Y103.14100 Z11.20000 E0.40686 F2400.00000
G1 X150.85899 Y103.14100 Z11.20000 E0.40686 F2400.00000
G1 X150.85899 Y90.81200 Z11.20000 E0.40686 F2400.00000
G1 X163.18800 Y90.81200 Z11.20000 E0.40686 F2400.00000
G1 X163.18800 Y93.52144 Z11.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 442
G0 X163.18800 Y90.81200 Z11.60000 F20000.00000
G0 X163.18800 Y161.18800 Z11.60000 F20000.00000
G0 X163.18800 Y161.18800 Z11.40000 F20000.00000
G0 X163.18800 Y161.18800 Z11.20000 F20000.00000
; Layers: 443
G0 X163.18800 Y161.18800 Z11.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.85899 Y161.18800 Z11.20000 E0.40686 F2400.00000
G1 X150.85899 Y148.85899 Z11.20000 E0.40686 F2400.00000
G1 X163.18800 Y148.85899 Z11.20000 E0.40686 F2400.00000
G1 X163.18800 Y161.18800 Z11.20000 E0.40686 F2400.00000
G1 X160.47856 Y161.18800 Z11.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 444
G0 X163.18800 Y161.18800 Z11.60000 F20000.00000
G0 X92.81200 Y161.18800 Z11.60000 F20000.00000
G0 X92.81200 Y161.18800 Z11.40000 F20000.00000
G0 X92.81200 Y161.18800 Z11.20000 F20000.00000
; Layers: 445
G0 X92.81200 Y161.18800 Z11.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.81200 Y148.85899 Z11.20000 E0.40686 F2400.00000
G1 X105.14100 Y148.85899 Z11.20000 E0.40686 F2400.00000
G1 X105.14100 Y161.18800 Z11.20000 E0.40686 F2400.00000
G1 X92.81200 Y161.18800 Z11.20000 E0.40686 F2400.00000
G1 X92.81200 Y158.47856 Z11.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 446
G0 X92.81200 Y161.18800 Z11.60000 F20000.00000
G0 X93.05400 Y91.05400 Z11.60000 F20000.00000
G0 X93.05400 Y91.05400 Z11.40000 F20000.00000
; Layers: 447
G0 X93.05400 Y91.05400 Z11.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.38400 Y91.05400 Z11.40000 E0.40689 F2400.00000
G1 X105.38400 Y103.38400 Z11.40000 E0.40689 F2400.00000
G1 X93.05400 Y103.38400 Z11.40000 E0.40689 F2400.00000
G1 X93.05400 Y91.05400 Z11.40000 E0.40689 F2400.00000
G1 X95.76345 Y91.05400 Z11.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 448
G0 X93.05400 Y91.05400 Z11.80000 F20000.00000
G0 X162.94600 Y91.05400 Z11.80000 F20000.00000
G0 X162.94600 Y91.05400 Z11.60000 F20000.00000
G0 X162.94600 Y91.05400 Z11.40000 F20000.00000
; Layers: 449
G0 X162.94600 Y91.05400 Z11.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.94600 Y103.38400 Z11.40000 E0.40689 F2400.00000
G1 X150.61600 Y103.38400 Z11.40000 E0.40689 F2400.00000
G1 X150.61600 Y91.05400 Z11.40000 E0.40689 F2400.00000
G1 X162.94600 Y91.05400 Z11.40000 E0.40689 F2400.00000
G1 X162.94600 Y93.76345 Z11.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 450
G0 X162.94600 Y91.05400 Z11.80000 F20000.00000
G0 X162.94600 Y160.94600 Z11.80000 F20000.00000
G0 X162.94600 Y160.94600 Z11.60000 F20000.00000
G0 X162.94600 Y160.94600 Z11.40000 F20000.00000
; Layers: 451
G0 X162.94600 Y160.94600 Z11.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.61600 Y160.94600 Z11.40000 E0.40689 F2400.00000
G1 X150.61600 Y148.61600 Z11.40000 E0.40689 F2400.00000
G1 X162.94600 Y148.61600 Z11.40000 E0.40689 F2400.00000
G1 X162.94600 Y160.94600 Z11.40000 E0.40689 F2400.00000
G1 X160.23655 Y160.94600 Z11.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 452
G0 X162.94600 Y160.94600 Z11.80000 F20000.00000
G0 X93.05400 Y160.94600 Z11.80000 F20000.00000
G0 X93.05400 Y160.94600 Z11.60000 F20000.00000
G0 X93.05400 Y160.94600 Z11.40000 F20000.00000
; Layers: 453
G0 X93.05400 Y160.94600 Z11.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.05400 Y148.61600 Z11.40000 E0.40689 F2400.00000
G1 X105.38400 Y148.61600 Z11.40000 E0.40689 F2400.00000
G1 X105.38400 Y160.94600 Z11.40000 E0.40689 F2400.00000
G1 X93.05400 Y160.94600 Z11.40000 E0.40689 F2400.00000
G1 X93.05400 Y158.23655 Z11.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 454
G0 X93.05400 Y160.94600 Z11.80000 F20000.00000
G0 X93.29700 Y91.29700 Z11.80000 F20000.00000
G0 X93.29700 Y91.29700 Z11.60000 F20000.00000
; Layers: 455
G0 X93.29700 Y91.29700 Z11.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.62600 Y91.29700 Z11.60000 E0.40686 F2400.00000
G1 X105.62600 Y103.62600 Z11.60000 E0.40686 F2400.00000
G1 X93.29700 Y103.62600 Z11.60000 E0.40686 F2400.00000
G1 X93.29700 Y91.29700 Z11.60000 E0.40686 F2400.00000
G1 X96.00644 Y91.29700 Z11.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 456
G0 X93.29700 Y91.29700 Z12.00000 F20000.00000
G0 X162.70300 Y91.29700 Z12.00000 F20000.00000
G0 X162.70300 Y91.29700 Z11.80000 F20000.00000
G0 X162.70300 Y91.29700 Z11.60000 F20000.00000
; Layers: 457
G0 X162.70300 Y91.29700 Z11.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.70300 Y103.62600 Z11.60000 E0.40686 F2400.00000
G1 X150.37399 Y103.62600 Z11.60000 E0.40686 F2400.00000
G1 X150.37399 Y91.29700 Z11.60000 E0.40686 F2400.00000
G1 X162.70300 Y91.29700 Z11.60000 E0.40686 F2400.00000
G1 X162.70300 Y94.00644 Z11.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 458
G0 X162.70300 Y91.29700 Z12.00000 F20000.00000
G0 X162.70300 Y160.70300 Z12.00000 F20000.00000
G0 X162.70300 Y160.70300 Z11.80000 F20000.00000
G0 X162.70300 Y160.70300 Z11.60000 F20000.00000
; Layers: 459
G0 X162.70300 Y160.70300 Z11.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.37399 Y160.70300 Z11.60000 E0.40686 F2400.00000
G1 X150.37399 Y148.37399 Z11.60000 E0.40686 F2400.00000
G1 X162.70300 Y148.37399 Z11.60000 E0.40686 F2400.00000
G1 X162.70300 Y160.70300 Z11.60000 E0.40686 F2400.00000
G1 X159.99356 Y160.70300 Z11.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 460
G0 X162.70300 Y160.70300 Z12.00000 F20000.00000
G0 X93.29700 Y160.70300 Z12.00000 F20000.00000
G0 X93.29700 Y160.70300 Z11.80000 F20000.00000
G0 X93.29700 Y160.70300 Z11.60000 F20000.00000
; Layers: 461
G0 X93.29700 Y160.70300 Z11.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.29700 Y148.37399 Z11.60000 E0.40686 F2400.00000
G1 X105.62600 Y148.37399 Z11.60000 E0.40686 F2400.00000
G1 X105.62600 Y160.70300 Z11.60000 E0.40686 F2400.00000
G1 X93.29700 Y160.70300 Z11.60000 E0.40686 F2400.00000
G1 X93.29700 Y157.99356 Z11.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 462
G0 X93.29700 Y160.70300 Z12.00000 F20000.00000
G0 X93.54000 Y91.54000 Z12.00000 F20000.00000
G0 X93.54000 Y91.54000 Z11.80000 F20000.00000
; Layers: 463
G0 X93.54000 Y91.54000 Z11.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.86900 Y91.54000 Z11.80000 E0.40686 F2400.00000
G1 X105.86900 Y103.86900 Z11.80000 E0.40686 F2400.00000
G1 X93.54000 Y103.86900 Z11.80000 E0.40686 F2400.00000
G1 X93.54000 Y91.54000 Z11.80000 E0.40686 F2400.00000
G1 X96.24945 Y91.54000 Z11.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 464
G0 X93.54000 Y91.54000 Z12.20000 F20000.00000
G0 X162.46001 Y91.54000 Z12.20000 F20000.00000
G0 X162.46001 Y91.54000 Z12.00000 F20000.00000
G0 X162.46001 Y91.54000 Z11.80000 F20000.00000
; Layers: 465
G0 X162.46001 Y91.54000 Z11.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.46001 Y103.86900 Z11.80000 E0.40686 F2400.00000
G1 X150.13100 Y103.86900 Z11.80000 E0.40686 F2400.00000
G1 X150.13100 Y91.54000 Z11.80000 E0.40686 F2400.00000
G1 X162.46001 Y91.54000 Z11.80000 E0.40686 F2400.00000
G1 X162.46001 Y94.24945 Z11.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 466
G0 X162.46001 Y91.54000 Z12.20000 F20000.00000
G0 X162.46001 Y160.46001 Z12.20000 F20000.00000
G0 X162.46001 Y160.46001 Z12.00000 F20000.00000
G0 X162.46001 Y160.46001 Z11.80000 F20000.00000
; Layers: 467
G0 X162.46001 Y160.46001 Z11.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.13100 Y160.46001 Z11.80000 E0.40686 F2400.00000
G1 X150.13100 Y148.13100 Z11.80000 E0.40686 F2400.00000
G1 X162.46001 Y148.13100 Z11.80000 E0.40686 F2400.00000
G1 X162.46001 Y160.46001 Z11.80000 E0.40686 F2400.00000
G1 X159.75056 Y160.46001 Z11.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 468
G0 X162.46001 Y160.46001 Z12.20000 F20000.00000
G0 X93.54000 Y160.46001 Z12.20000 F20000.00000
G0 X93.54000 Y160.46001 Z12.00000 F20000.00000
G0 X93.54000 Y160.46001 Z11.80000 F20000.00000
; Layers: 469
G0 X93.54000 Y160.46001 Z11.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.54000 Y148.13100 Z11.80000 E0.40686 F2400.00000
G1 X105.86900 Y148.13100 Z11.80000 E0.40686 F2400.00000
G1 X105.86900 Y160.46001 Z11.80000 E0.40686 F2400.00000
G1 X93.54000 Y160.46001 Z11.80000 E0.40686 F2400.00000
G1 X93.54000 Y157.75056 Z11.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 470
G0 X93.54000 Y160.46001 Z12.20000 F20000.00000
G0 X93.78200 Y91.78200 Z12.20000 F20000.00000
G0 X93.78200 Y91.78200 Z12.00000 F20000.00000
; Layers: 471
G0 X93.78200 Y91.78200 Z12.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.11200 Y91.78200 Z12.00000 E0.40689 F2400.00000
G1 X106.11200 Y104.11200 Z12.00000 E0.40689 F2400.00000
G1 X93.78200 Y104.11200 Z12.00000 E0.40689 F2400.00000
G1 X93.78200 Y91.78200 Z12.00000 E0.40689 F2400.00000
G1 X96.49145 Y91.78200 Z12.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 472
G0 X93.78200 Y91.78200 Z12.40000 F20000.00000
G0 X162.21800 Y91.78200 Z12.40000 F20000.00000
G0 X162.21800 Y91.78200 Z12.20000 F20000.00000
G0 X162.21800 Y91.78200 Z12.00000 F20000.00000
; Layers: 473
G0 X162.21800 Y91.78200 Z12.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.21800 Y104.11200 Z12.00000 E0.40689 F2400.00000
G1 X149.88800 Y104.11200 Z12.00000 E0.40689 F2400.00000
G1 X149.88800 Y91.78200 Z12.00000 E0.40689 F2400.00000
G1 X162.21800 Y91.78200 Z12.00000 E0.40689 F2400.00000
G1 X162.21800 Y94.49145 Z12.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 474
G0 X162.21800 Y91.78200 Z12.40000 F20000.00000
G0 X162.21800 Y160.21800 Z12.40000 F20000.00000
G0 X162.21800 Y160.21800 Z12.20000 F20000.00000
G0 X162.21800 Y160.21800 Z12.00000 F20000.00000
; Layers: 475
G0 X162.21800 Y160.21800 Z12.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.88800 Y160.21800 Z12.00000 E0.40689 F2400.00000
G1 X149.88800 Y147.88800 Z12.00000 E0.40689 F2400.00000
G1 X162.21800 Y147.88800 Z12.00000 E0.40689 F2400.00000
G1 X162.21800 Y160.21800 Z12.00000 E0.40689 F2400.00000
G1 X159.50855 Y160.21800 Z12.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 476
G0 X162.21800 Y160.21800 Z12.40000 F20000.00000
G0 X93.78200 Y160.21800 Z12.40000 F20000.00000
G0 X93.78200 Y160.21800 Z12.20000 F20000.00000
G0 X93.78200 Y160.21800 Z12.00000 F20000.00000
; Layers: 477
G0 X93.78200 Y160.21800 Z12.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.78200 Y147.88800 Z12.00000 E0.40689 F2400.00000
G1 X106.11200 Y147.88800 Z12.00000 E0.40689 F2400.00000
G1 X106.11200 Y160.21800 Z12.00000 E0.40689 F2400.00000
G1 X93.78200 Y160.21800 Z12.00000 E0.40689 F2400.00000
G1 X93.78200 Y157.50855 Z12.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 478
G0 X93.78200 Y160.21800 Z12.40000 F20000.00000
G0 X94.02500 Y92.02500 Z12.40000 F20000.00000
G0 X94.02500 Y92.02500 Z12.20000 F20000.00000
; Layers: 479
G0 X94.02500 Y92.02500 Z12.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.35500 Y92.02500 Z12.20000 E0.40689 F2400.00000
G1 X106.35500 Y104.35500 Z12.20000 E0.40689 F2400.00000
G1 X94.02500 Y104.35500 Z12.20000 E0.40689 F2400.00000
G1 X94.02500 Y92.02500 Z12.20000 E0.40689 F2400.00000
G1 X96.73445 Y92.02500 Z12.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 480
G0 X94.02500 Y92.02500 Z12.60000 F20000.00000
G0 X161.97501 Y92.02500 Z12.60000 F20000.00000
G0 X161.97501 Y92.02500 Z12.40000 F20000.00000
G0 X161.97501 Y92.02500 Z12.20000 F20000.00000
; Layers: 481
G0 X161.97501 Y92.02500 Z12.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.97501 Y104.35500 Z12.20000 E0.40689 F2400.00000
G1 X149.64500 Y104.35500 Z12.20000 E0.40689 F2400.00000
G1 X149.64500 Y92.02500 Z12.20000 E0.40689 F2400.00000
G1 X161.97501 Y92.02500 Z12.20000 E0.40689 F2400.00000
G1 X161.97501 Y94.73445 Z12.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 482
G0 X161.97501 Y92.02500 Z12.60000 F20000.00000
G0 X161.97501 Y159.97501 Z12.60000 F20000.00000
G0 X161.97501 Y159.97501 Z12.40000 F20000.00000
G0 X161.97501 Y159.97501 Z12.20000 F20000.00000
; Layers: 483
G0 X161.97501 Y159.97501 Z12.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.64500 Y159.97501 Z12.20000 E0.40689 F2400.00000
G1 X149.64500 Y147.64500 Z12.20000 E0.40689 F2400.00000
G1 X161.97501 Y147.64500 Z12.20000 E0.40689 F2400.00000
G1 X161.97501 Y159.97501 Z12.20000 E0.40689 F2400.00000
G1 X159.26556 Y159.97501 Z12.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 484
G0 X161.97501 Y159.97501 Z12.60000 F20000.00000
G0 X94.02500 Y159.97501 Z12.60000 F20000.00000
G0 X94.02500 Y159.97501 Z12.40000 F20000.00000
G0 X94.02500 Y159.97501 Z12.20000 F20000.00000
; Layers: 485
G0 X94.02500 Y159.97501 Z12.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.02500 Y147.64500 Z12.20000 E0.40689 F2400.00000
G1 X106.35500 Y147.64500 Z12.20000 E0.40689 F2400.00000
G1 X106.35500 Y159.97501 Z12.20000 E0.40689 F2400.00000
G1 X94.02500 Y159.97501 Z12.20000 E0.40689 F2400.00000
G1 X94.02500 Y157.26556 Z12.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 486
G0 X94.02500 Y159.97501 Z12.60000 F20000.00000
G0 X94.26800 Y92.26800 Z12.60000 F20000.00000
G0 X94.26800 Y92.26800 Z12.40000 F20000.00000
; Layers: 487
G0 X94.26800 Y92.26800 Z12.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.59800 Y92.26800 Z12.40000 E0.40689 F2400.00000
G1 X106.59800 Y104.59800 Z12.40000 E0.40689 F2400.00000
G1 X94.26800 Y104.59800 Z12.40000 E0.40689 F2400.00000
G1 X94.26800 Y92.26800 Z12.40000 E0.40689 F2400.00000
G1 X96.97745 Y92.26800 Z12.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 488
G0 X94.26800 Y92.26800 Z12.80000 F20000.00000
G0 X161.73199 Y92.26800 Z12.80000 F20000.00000
G0 X161.73199 Y92.26800 Z12.60000 F20000.00000
G0 X161.73199 Y92.26800 Z12.40000 F20000.00000
; Layers: 489
G0 X161.73199 Y92.26800 Z12.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.73199 Y104.59800 Z12.40000 E0.40689 F2400.00000
G1 X149.40199 Y104.59800 Z12.40000 E0.40689 F2400.00000
G1 X149.40199 Y92.26800 Z12.40000 E0.40689 F2400.00000
G1 X161.73199 Y92.26800 Z12.40000 E0.40689 F2400.00000
G1 X161.73199 Y94.97745 Z12.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 490
G0 X161.73199 Y92.26800 Z12.80000 F20000.00000
G0 X161.73199 Y159.73199 Z12.80000 F20000.00000
G0 X161.73199 Y159.73199 Z12.60000 F20000.00000
G0 X161.73199 Y159.73199 Z12.40000 F20000.00000
; Layers: 491
G0 X161.73199 Y159.73199 Z12.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.40199 Y159.73199 Z12.40000 E0.40689 F2400.00000
G1 X149.40199 Y147.40199 Z12.40000 E0.40689 F2400.00000
G1 X161.73199 Y147.40199 Z12.40000 E0.40689 F2400.00000
G1 X161.73199 Y159.73199 Z12.40000 E0.40689 F2400.00000
G1 X159.02255 Y159.73199 Z12.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 492
G0 X161.73199 Y159.73199 Z12.80000 F20000.00000
G0 X94.26800 Y159.73199 Z12.80000 F20000.00000
G0 X94.26800 Y159.73199 Z12.60000 F20000.00000
G0 X94.26800 Y159.73199 Z12.40000 F20000.00000
; Layers: 493
G0 X94.26800 Y159.73199 Z12.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.26800 Y147.40199 Z12.40000 E0.40689 F2400.00000
G1 X106.59800 Y147.40199 Z12.40000 E0.40689 F2400.00000
G1 X106.59800 Y159.73199 Z12.40000 E0.40689 F2400.00000
G1 X94.26800 Y159.73199 Z12.40000 E0.40689 F2400.00000
G1 X94.26800 Y157.02255 Z12.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 494
G0 X94.26800 Y159.73199 Z12.80000 F20000.00000
G0 X94.51000 Y92.51000 Z12.80000 F20000.00000
G0 X94.51000 Y92.51000 Z12.60000 F20000.00000
; Layers: 495
G0 X94.51000 Y92.51000 Z12.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.84100 Y92.51000 Z12.60000 E0.40692 F2400.00000
G1 X106.84100 Y104.84100 Z12.60000 E0.40692 F2400.00000
G1 X94.51000 Y104.84100 Z12.60000 E0.40692 F2400.00000
G1 X94.51000 Y92.51000 Z12.60000 E0.40692 F2400.00000
G1 X97.21945 Y92.51000 Z12.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 496
G0 X94.51000 Y92.51000 Z13.00000 F20000.00000
G0 X161.49001 Y92.51000 Z13.00000 F20000.00000
G0 X161.49001 Y92.51000 Z12.80000 F20000.00000
G0 X161.49001 Y92.51000 Z12.60000 F20000.00000
; Layers: 497
G0 X161.49001 Y92.51000 Z12.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.49001 Y104.84100 Z12.60000 E0.40692 F2400.00000
G1 X149.15900 Y104.84100 Z12.60000 E0.40692 F2400.00000
G1 X149.15900 Y92.51000 Z12.60000 E0.40692 F2400.00000
G1 X161.49001 Y92.51000 Z12.60000 E0.40692 F2400.00000
G1 X161.49001 Y95.21945 Z12.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 498
G0 X161.49001 Y92.51000 Z13.00000 F20000.00000
G0 X161.49001 Y159.49001 Z13.00000 F20000.00000
G0 X161.49001 Y159.49001 Z12.80000 F20000.00000
G0 X161.49001 Y159.49001 Z12.60000 F20000.00000
; Layers: 499
G0 X161.49001 Y159.49001 Z12.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.15900 Y159.49001 Z12.60000 E0.40692 F2400.00000
G1 X149.15900 Y147.15900 Z12.60000 E0.40692 F2400.00000
G1 X161.49001 Y147.15900 Z12.60000 E0.40692 F2400.00000
G1 X161.49001 Y159.49001 Z12.60000 E0.40692 F2400.00000
G1 X158.78056 Y159.49001 Z12.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 500
G0 X161.49001 Y159.49001 Z13.00000 F20000.00000
G0 X94.51000 Y159.49001 Z13.00000 F20000.00000
G0 X94.51000 Y159.49001 Z12.80000 F20000.00000
G0 X94.51000 Y159.49001 Z12.60000 F20000.00000
; Layers: 501
G0 X94.51000 Y159.49001 Z12.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.51000 Y147.15900 Z12.60000 E0.40692 F2400.00000
G1 X106.84100 Y147.15900 Z12.60000 E0.40692 F2400.00000
G1 X106.84100 Y159.49001 Z12.60000 E0.40692 F2400.00000
G1 X94.51000 Y159.49001 Z12.60000 E0.40692 F2400.00000
G1 X94.51000 Y156.78056 Z12.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 502
G0 X94.51000 Y159.49001 Z13.00000 F20000.00000
G0 X94.75300 Y92.75300 Z13.00000 F20000.00000
G0 X94.75300 Y92.75300 Z12.80000 F20000.00000
; Layers: 503
G0 X94.75300 Y92.75300 Z12.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.08400 Y92.75300 Z12.80000 E0.40692 F2400.00000
G1 X107.08400 Y105.08400 Z12.80000 E0.40692 F2400.00000
G1 X94.75300 Y105.08400 Z12.80000 E0.40692 F2400.00000
G1 X94.75300 Y92.75300 Z12.80000 E0.40692 F2400.00000
G1 X97.46245 Y92.75300 Z12.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 504
G0 X94.75300 Y92.75300 Z13.20000 F20000.00000
G0 X161.24699 Y92.75300 Z13.20000 F20000.00000
G0 X161.24699 Y92.75300 Z13.00000 F20000.00000
G0 X161.24699 Y92.75300 Z12.80000 F20000.00000
; Layers: 505
G0 X161.24699 Y92.75300 Z12.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.24699 Y105.08400 Z12.80000 E0.40692 F2400.00000
G1 X148.91600 Y105.08400 Z12.80000 E0.40692 F2400.00000
G1 X148.91600 Y92.75300 Z12.80000 E0.40692 F2400.00000
G1 X161.24699 Y92.75300 Z12.80000 E0.40692 F2400.00000
G1 X161.24699 Y95.46245 Z12.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 506
G0 X161.24699 Y92.75300 Z13.20000 F20000.00000
G0 X161.24699 Y159.24699 Z13.20000 F20000.00000
G0 X161.24699 Y159.24699 Z13.00000 F20000.00000
G0 X161.24699 Y159.24699 Z12.80000 F20000.00000
; Layers: 507
G0 X161.24699 Y159.24699 Z12.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.91600 Y159.24699 Z12.80000 E0.40692 F2400.00000
G1 X148.91600 Y146.91600 Z12.80000 E0.40692 F2400.00000
G1 X161.24699 Y146.91600 Z12.80000 E0.40692 F2400.00000
G1 X161.24699 Y159.24699 Z12.80000 E0.40692 F2400.00000
G1 X158.53755 Y159.24699 Z12.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 508
G0 X161.24699 Y159.24699 Z13.20000 F20000.00000
G0 X94.75300 Y159.24699 Z13.20000 F20000.00000
G0 X94.75300 Y159.24699 Z13.00000 F20000.00000
G0 X94.75300 Y159.24699 Z12.80000 F20000.00000
; Layers: 509
G0 X94.75300 Y159.24699 Z12.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.75300 Y146.91600 Z12.80000 E0.40692 F2400.00000
G1 X107.08400 Y146.91600 Z12.80000 E0.40692 F2400.00000
G1 X107.08400 Y159.24699 Z12.80000 E0.40692 F2400.00000
G1 X94.75300 Y159.24699 Z12.80000 E0.40692 F2400.00000
G1 X94.75300 Y156.53755 Z12.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 510
G0 X94.75300 Y159.24699 Z13.20000 F20000.00000
G0 X94.99600 Y92.99600 Z13.20000 F20000.00000
G0 X94.99600 Y92.99600 Z13.00000 F20000.00000
; Layers: 511
G0 X94.99600 Y92.99600 Z13.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.32600 Y92.99600 Z13.00000 E0.40689 F2400.00000
G1 X107.32600 Y105.32600 Z13.00000 E0.40689 F2400.00000
G1 X94.99600 Y105.32600 Z13.00000 E0.40689 F2400.00000
G1 X94.99600 Y92.99600 Z13.00000 E0.40689 F2400.00000
G1 X97.70545 Y92.99600 Z13.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 512
G0 X94.99600 Y92.99600 Z13.40000 F20000.00000
G0 X161.00400 Y92.99600 Z13.40000 F20000.00000
G0 X161.00400 Y92.99600 Z13.20000 F20000.00000
G0 X161.00400 Y92.99600 Z13.00000 F20000.00000
; Layers: 513
G0 X161.00400 Y92.99600 Z13.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.00400 Y105.32600 Z13.00000 E0.40689 F2400.00000
G1 X148.67400 Y105.32600 Z13.00000 E0.40689 F2400.00000
G1 X148.67400 Y92.99600 Z13.00000 E0.40689 F2400.00000
G1 X161.00400 Y92.99600 Z13.00000 E0.40689 F2400.00000
G1 X161.00400 Y95.70545 Z13.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 514
G0 X161.00400 Y92.99600 Z13.40000 F20000.00000
G0 X161.00400 Y159.00400 Z13.40000 F20000.00000
G0 X161.00400 Y159.00400 Z13.20000 F20000.00000
G0 X161.00400 Y159.00400 Z13.00000 F20000.00000
; Layers: 515
G0 X161.00400 Y159.00400 Z13.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.67400 Y159.00400 Z13.00000 E0.40689 F2400.00000
G1 X148.67400 Y146.67400 Z13.00000 E0.40689 F2400.00000
G1 X161.00400 Y146.67400 Z13.00000 E0.40689 F2400.00000
G1 X161.00400 Y159.00400 Z13.00000 E0.40689 F2400.00000
G1 X158.29455 Y159.00400 Z13.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 516
G0 X161.00400 Y159.00400 Z13.40000 F20000.00000
G0 X94.99600 Y159.00400 Z13.40000 F20000.00000
G0 X94.99600 Y159.00400 Z13.20000 F20000.00000
G0 X94.99600 Y159.00400 Z13.00000 F20000.00000
; Layers: 517
G0 X94.99600 Y159.00400 Z13.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.99600 Y146.67400 Z13.00000 E0.40689 F2400.00000
G1 X107.32600 Y146.67400 Z13.00000 E0.40689 F2400.00000
G1 X107.32600 Y159.00400 Z13.00000 E0.40689 F2400.00000
G1 X94.99600 Y159.00400 Z13.00000 E0.40689 F2400.00000
G1 X94.99600 Y156.29455 Z13.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 518
G0 X94.99600 Y159.00400 Z13.40000 F20000.00000
G0 X95.23900 Y93.23900 Z13.40000 F20000.00000
G0 X95.23900 Y93.23900 Z13.20000 F20000.00000
; Layers: 519
G0 X95.23900 Y93.23900 Z13.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.56900 Y93.23900 Z13.20000 E0.40689 F2400.00000
G1 X107.56900 Y105.56900 Z13.20000 E0.40689 F2400.00000
G1 X95.23900 Y105.56900 Z13.20000 E0.40689 F2400.00000
G1 X95.23900 Y93.23900 Z13.20000 E0.40689 F2400.00000
G1 X97.94845 Y93.23900 Z13.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 520
G0 X95.23900 Y93.23900 Z13.60000 F20000.00000
G0 X160.76100 Y93.23900 Z13.60000 F20000.00000
G0 X160.76100 Y93.23900 Z13.40000 F20000.00000
G0 X160.76100 Y93.23900 Z13.20000 F20000.00000
; Layers: 521
G0 X160.76100 Y93.23900 Z13.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.76100 Y105.56900 Z13.20000 E0.40689 F2400.00000
G1 X148.43100 Y105.56900 Z13.20000 E0.40689 F2400.00000
G1 X148.43100 Y93.23900 Z13.20000 E0.40689 F2400.00000
G1 X160.76100 Y93.23900 Z13.20000 E0.40689 F2400.00000
G1 X160.76100 Y95.94845 Z13.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 522
G0 X160.76100 Y93.23900 Z13.60000 F20000.00000
G0 X160.76100 Y158.76100 Z13.60000 F20000.00000
G0 X160.76100 Y158.76100 Z13.40000 F20000.00000
G0 X160.76100 Y158.76100 Z13.20000 F20000.00000
; Layers: 523
G0 X160.76100 Y158.76100 Z13.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.43100 Y158.76100 Z13.20000 E0.40689 F2400.00000
G1 X148.43100 Y146.43100 Z13.20000 E0.40689 F2400.00000
G1 X160.76100 Y146.43100 Z13.20000 E0.40689 F2400.00000
G1 X160.76100 Y158.76100 Z13.20000 E0.40689 F2400.00000
G1 X158.05155 Y158.76100 Z13.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 524
G0 X160.76100 Y158.76100 Z13.60000 F20000.00000
G0 X95.23900 Y158.76100 Z13.60000 F20000.00000
G0 X95.23900 Y158.76100 Z13.40000 F20000.00000
G0 X95.23900 Y158.76100 Z13.20000 F20000.00000
; Layers: 525
G0 X95.23900 Y158.76100 Z13.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.23900 Y146.43100 Z13.20000 E0.40689 F2400.00000
G1 X107.56900 Y146.43100 Z13.20000 E0.40689 F2400.00000
G1 X107.56900 Y158.76100 Z13.20000 E0.40689 F2400.00000
G1 X95.23900 Y158.76100 Z13.20000 E0.40689 F2400.00000
G1 X95.23900 Y156.05155 Z13.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 526
G0 X95.23900 Y158.76100 Z13.60000 F20000.00000
G0 X95.48100 Y93.48100 Z13.60000 F20000.00000
G0 X95.48100 Y93.48100 Z13.40000 F20000.00000
; Layers: 527
G0 X95.48100 Y93.48100 Z13.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.81200 Y93.48100 Z13.40000 E0.40692 F2400.00000
G1 X107.81200 Y105.81200 Z13.40000 E0.40692 F2400.00000
G1 X95.48100 Y105.81200 Z13.40000 E0.40692 F2400.00000
G1 X95.48100 Y93.48100 Z13.40000 E0.40692 F2400.00000
G1 X98.19045 Y93.48100 Z13.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 528
G0 X95.48100 Y93.48100 Z13.80000 F20000.00000
G0 X160.51900 Y93.48100 Z13.80000 F20000.00000
G0 X160.51900 Y93.48100 Z13.60000 F20000.00000
G0 X160.51900 Y93.48100 Z13.40000 F20000.00000
; Layers: 529
G0 X160.51900 Y93.48100 Z13.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.51900 Y105.81200 Z13.40000 E0.40692 F2400.00000
G1 X148.18800 Y105.81200 Z13.40000 E0.40692 F2400.00000
G1 X148.18800 Y93.48100 Z13.40000 E0.40692 F2400.00000
G1 X160.51900 Y93.48100 Z13.40000 E0.40692 F2400.00000
G1 X160.51900 Y96.19045 Z13.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 530
G0 X160.51900 Y93.48100 Z13.80000 F20000.00000
G0 X160.51900 Y158.51900 Z13.80000 F20000.00000
G0 X160.51900 Y158.51900 Z13.60000 F20000.00000
G0 X160.51900 Y158.51900 Z13.40000 F20000.00000
; Layers: 531
G0 X160.51900 Y158.51900 Z13.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.18800 Y158.51900 Z13.40000 E0.40692 F2400.00000
G1 X148.18800 Y146.18800 Z13.40000 E0.40692 F2400.00000
G1 X160.51900 Y146.18800 Z13.40000 E0.40692 F2400.00000
G1 X160.51900 Y158.51900 Z13.40000 E0.40692 F2400.00000
G1 X157.80955 Y158.51900 Z13.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 532
G0 X160.51900 Y158.51900 Z13.80000 F20000.00000
G0 X95.48100 Y158.51900 Z13.80000 F20000.00000
G0 X95.48100 Y158.51900 Z13.60000 F20000.00000
G0 X95.48100 Y158.51900 Z13.40000 F20000.00000
; Layers: 533
G0 X95.48100 Y158.51900 Z13.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.48100 Y146.18800 Z13.40000 E0.40692 F2400.00000
G1 X107.81200 Y146.18800 Z13.40000 E0.40692 F2400.00000
G1 X107.81200 Y158.51900 Z13.40000 E0.40692 F2400.00000
G1 X95.48100 Y158.51900 Z13.40000 E0.40692 F2400.00000
G1 X95.48100 Y155.80955 Z13.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 534
G0 X95.48100 Y158.51900 Z13.80000 F20000.00000
G0 X95.72400 Y93.72400 Z13.80000 F20000.00000
G0 X95.72400 Y93.72400 Z13.60000 F20000.00000
; Layers: 535
G0 X95.72400 Y93.72400 Z13.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.05500 Y93.72400 Z13.60000 E0.40692 F2400.00000
G1 X108.05500 Y106.05500 Z13.60000 E0.40692 F2400.00000
G1 X95.72400 Y106.05500 Z13.60000 E0.40692 F2400.00000
G1 X95.72400 Y93.72400 Z13.60000 E0.40692 F2400.00000
G1 X98.43345 Y93.72400 Z13.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 536
G0 X95.72400 Y93.72400 Z14.00000 F20000.00000
G0 X160.27600 Y93.72400 Z14.00000 F20000.00000
G0 X160.27600 Y93.72400 Z13.80000 F20000.00000
G0 X160.27600 Y93.72400 Z13.60000 F20000.00000
; Layers: 537
G0 X160.27600 Y93.72400 Z13.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.27600 Y106.05500 Z13.60000 E0.40692 F2400.00000
G1 X147.94501 Y106.05500 Z13.60000 E0.40692 F2400.00000
G1 X147.94501 Y93.72400 Z13.60000 E0.40692 F2400.00000
G1 X160.27600 Y93.72400 Z13.60000 E0.40692 F2400.00000
G1 X160.27600 Y96.43345 Z13.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 538
G0 X160.27600 Y93.72400 Z14.00000 F20000.00000
G0 X160.27600 Y158.27600 Z14.00000 F20000.00000
G0 X160.27600 Y158.27600 Z13.80000 F20000.00000
G0 X160.27600 Y158.27600 Z13.60000 F20000.00000
; Layers: 539
G0 X160.27600 Y158.27600 Z13.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.94501 Y158.27600 Z13.60000 E0.40692 F2400.00000
G1 X147.94501 Y145.94501 Z13.60000 E0.40692 F2400.00000
G1 X160.27600 Y145.94501 Z13.60000 E0.40692 F2400.00000
G1 X160.27600 Y158.27600 Z13.60000 E0.40692 F2400.00000
G1 X157.56655 Y158.27600 Z13.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 540
G0 X160.27600 Y158.27600 Z14.00000 F20000.00000
G0 X95.72400 Y158.27600 Z14.00000 F20000.00000
G0 X95.72400 Y158.27600 Z13.80000 F20000.00000
G0 X95.72400 Y158.27600 Z13.60000 F20000.00000
; Layers: 541
G0 X95.72400 Y158.27600 Z13.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.72400 Y145.94501 Z13.60000 E0.40692 F2400.00000
G1 X108.05500 Y145.94501 Z13.60000 E0.40692 F2400.00000
G1 X108.05500 Y158.27600 Z13.60000 E0.40692 F2400.00000
G1 X95.72400 Y158.27600 Z13.60000 E0.40692 F2400.00000
G1 X95.72400 Y155.56655 Z13.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 542
G0 X95.72400 Y158.27600 Z14.00000 F20000.00000
G0 X95.96700 Y93.96700 Z14.00000 F20000.00000
G0 X95.96700 Y93.96700 Z13.80000 F20000.00000
; Layers: 543
G0 X95.96700 Y93.96700 Z13.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.29800 Y93.96700 Z13.80000 E0.40692 F2400.00000
G1 X108.29800 Y106.29800 Z13.80000 E0.40692 F2400.00000
G1 X95.96700 Y106.29800 Z13.80000 E0.40692 F2400.00000
G1 X95.96700 Y93.96700 Z13.80000 E0.40692 F2400.00000
G1 X98.67645 Y93.96700 Z13.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 544
G0 X95.96700 Y93.96700 Z14.20000 F20000.00000
G0 X160.03300 Y93.96700 Z14.20000 F20000.00000
G0 X160.03300 Y93.96700 Z14.00000 F20000.00000
G0 X160.03300 Y93.96700 Z13.80000 F20000.00000
; Layers: 545
G0 X160.03300 Y93.96700 Z13.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.03300 Y106.29800 Z13.80000 E0.40692 F2400.00000
G1 X147.70200 Y106.29800 Z13.80000 E0.40692 F2400.00000
G1 X147.70200 Y93.96700 Z13.80000 E0.40692 F2400.00000
G1 X160.03300 Y93.96700 Z13.80000 E0.40692 F2400.00000
G1 X160.03300 Y96.67645 Z13.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 546
G0 X160.03300 Y93.96700 Z14.20000 F20000.00000
G0 X160.03300 Y158.03300 Z14.20000 F20000.00000
G0 X160.03300 Y158.03300 Z14.00000 F20000.00000
G0 X160.03300 Y158.03300 Z13.80000 F20000.00000
; Layers: 547
G0 X160.03300 Y158.03300 Z13.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.70200 Y158.03300 Z13.80000 E0.40692 F2400.00000
G1 X147.70200 Y145.70200 Z13.80000 E0.40692 F2400.00000
G1 X160.03300 Y145.70200 Z13.80000 E0.40692 F2400.00000
G1 X160.03300 Y158.03300 Z13.80000 E0.40692 F2400.00000
G1 X157.32356 Y158.03300 Z13.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 548
G0 X160.03300 Y158.03300 Z14.20000 F20000.00000
G0 X95.96700 Y158.03300 Z14.20000 F20000.00000
G0 X95.96700 Y158.03300 Z14.00000 F20000.00000
G0 X95.96700 Y158.03300 Z13.80000 F20000.00000
; Layers: 549
G0 X95.96700 Y158.03300 Z13.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.96700 Y145.70200 Z13.80000 E0.40692 F2400.00000
G1 X108.29800 Y145.70200 Z13.80000 E0.40692 F2400.00000
G1 X108.29800 Y158.03300 Z13.80000 E0.40692 F2400.00000
G1 X95.96700 Y158.03300 Z13.80000 E0.40692 F2400.00000
G1 X95.96700 Y155.32356 Z13.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 550
G0 X95.96700 Y158.03300 Z14.20000 F20000.00000
G0 X96.21000 Y94.21000 Z14.20000 F20000.00000
G0 X96.21000 Y94.21000 Z14.00000 F20000.00000
; Layers: 551
G0 X96.21000 Y94.21000 Z14.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.54100 Y94.21000 Z14.00000 E0.40692 F2400.00000
G1 X108.54100 Y106.54100 Z14.00000 E0.40692 F2400.00000
G1 X96.21000 Y106.54100 Z14.00000 E0.40692 F2400.00000
G1 X96.21000 Y94.21000 Z14.00000 E0.40692 F2400.00000
G1 X98.91945 Y94.21000 Z14.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 552
G0 X96.21000 Y94.21000 Z14.40000 F20000.00000
G0 X159.78999 Y94.21000 Z14.40000 F20000.00000
G0 X159.78999 Y94.21000 Z14.20000 F20000.00000
G0 X159.78999 Y94.21000 Z14.00000 F20000.00000
; Layers: 553
G0 X159.78999 Y94.21000 Z14.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.78999 Y106.54100 Z14.00000 E0.40692 F2400.00000
G1 X147.45900 Y106.54100 Z14.00000 E0.40692 F2400.00000
G1 X147.45900 Y94.21000 Z14.00000 E0.40692 F2400.00000
G1 X159.78999 Y94.21000 Z14.00000 E0.40692 F2400.00000
G1 X159.78999 Y96.91945 Z14.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 554
G0 X159.78999 Y94.21000 Z14.40000 F20000.00000
G0 X159.78999 Y157.78999 Z14.40000 F20000.00000
G0 X159.78999 Y157.78999 Z14.20000 F20000.00000
G0 X159.78999 Y157.78999 Z14.00000 F20000.00000
; Layers: 555
G0 X159.78999 Y157.78999 Z14.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.45900 Y157.78999 Z14.00000 E0.40692 F2400.00000
G1 X147.45900 Y145.45900 Z14.00000 E0.40692 F2400.00000
G1 X159.78999 Y145.45900 Z14.00000 E0.40692 F2400.00000
G1 X159.78999 Y157.78999 Z14.00000 E0.40692 F2400.00000
G1 X157.08055 Y157.78999 Z14.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 556
G0 X159.78999 Y157.78999 Z14.40000 F20000.00000
G0 X96.21000 Y157.78999 Z14.40000 F20000.00000
G0 X96.21000 Y157.78999 Z14.20000 F20000.00000
G0 X96.21000 Y157.78999 Z14.00000 F20000.00000
; Layers: 557
G0 X96.21000 Y157.78999 Z14.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.21000 Y145.45900 Z14.00000 E0.40692 F2400.00000
G1 X108.54100 Y145.45900 Z14.00000 E0.40692 F2400.00000
G1 X108.54100 Y157.78999 Z14.00000 E0.40692 F2400.00000
G1 X96.21000 Y157.78999 Z14.00000 E0.40692 F2400.00000
G1 X96.21000 Y155.08055 Z14.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 558
G0 X96.21000 Y157.78999 Z14.40000 F20000.00000
G0 X96.45300 Y94.45300 Z14.40000 F20000.00000
G0 X96.45300 Y94.45300 Z14.20000 F20000.00000
; Layers: 559
G0 X96.45300 Y94.45300 Z14.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.78400 Y94.45300 Z14.20000 E0.40692 F2400.00000
G1 X108.78400 Y106.78400 Z14.20000 E0.40692 F2400.00000
G1 X96.45300 Y106.78400 Z14.20000 E0.40692 F2400.00000
G1 X96.45300 Y94.45300 Z14.20000 E0.40692 F2400.00000
G1 X99.16245 Y94.45300 Z14.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 560
G0 X96.45300 Y94.45300 Z14.60000 F20000.00000
G0 X159.54700 Y94.45300 Z14.60000 F20000.00000
G0 X159.54700 Y94.45300 Z14.40000 F20000.00000
G0 X159.54700 Y94.45300 Z14.20000 F20000.00000
; Layers: 561
G0 X159.54700 Y94.45300 Z14.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.54700 Y106.78400 Z14.20000 E0.40692 F2400.00000
G1 X147.21600 Y106.78400 Z14.20000 E0.40692 F2400.00000
G1 X147.21600 Y94.45300 Z14.20000 E0.40692 F2400.00000
G1 X159.54700 Y94.45300 Z14.20000 E0.40692 F2400.00000
G1 X159.54700 Y97.16245 Z14.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 562
G0 X159.54700 Y94.45300 Z14.60000 F20000.00000
G0 X159.54700 Y157.54700 Z14.60000 F20000.00000
G0 X159.54700 Y157.54700 Z14.40000 F20000.00000
G0 X159.54700 Y157.54700 Z14.20000 F20000.00000
; Layers: 563
G0 X159.54700 Y157.54700 Z14.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.21600 Y157.54700 Z14.20000 E0.40692 F2400.00000
G1 X147.21600 Y145.21600 Z14.20000 E0.40692 F2400.00000
G1 X159.54700 Y145.21600 Z14.20000 E0.40692 F2400.00000
G1 X159.54700 Y157.54700 Z14.20000 E0.40692 F2400.00000
G1 X156.83755 Y157.54700 Z14.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 564
G0 X159.54700 Y157.54700 Z14.60000 F20000.00000
G0 X96.45300 Y157.54700 Z14.60000 F20000.00000
G0 X96.45300 Y157.54700 Z14.40000 F20000.00000
G0 X96.45300 Y157.54700 Z14.20000 F20000.00000
; Layers: 565
G0 X96.45300 Y157.54700 Z14.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.45300 Y145.21600 Z14.20000 E0.40692 F2400.00000
G1 X108.78400 Y145.21600 Z14.20000 E0.40692 F2400.00000
G1 X108.78400 Y157.54700 Z14.20000 E0.40692 F2400.00000
G1 X96.45300 Y157.54700 Z14.20000 E0.40692 F2400.00000
G1 X96.45300 Y154.83755 Z14.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 566
G0 X96.45300 Y157.54700 Z14.60000 F20000.00000
G0 X96.69600 Y94.69600 Z14.60000 F20000.00000
G0 X96.69600 Y94.69600 Z14.40000 F20000.00000
; Layers: 567
G0 X96.69600 Y94.69600 Z14.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.02700 Y94.69600 Z14.40000 E0.40692 F2400.00000
G1 X109.02700 Y107.02700 Z14.40000 E0.40692 F2400.00000
G1 X96.69600 Y107.02700 Z14.40000 E0.40692 F2400.00000
G1 X96.69600 Y94.69600 Z14.40000 E0.40692 F2400.00000
G1 X99.40545 Y94.69600 Z14.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 568
G0 X96.69600 Y94.69600 Z14.80000 F20000.00000
G0 X159.30400 Y94.69600 Z14.80000 F20000.00000
G0 X159.30400 Y94.69600 Z14.60000 F20000.00000
G0 X159.30400 Y94.69600 Z14.40000 F20000.00000
; Layers: 569
G0 X159.30400 Y94.69600 Z14.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.30400 Y107.02700 Z14.40000 E0.40692 F2400.00000
G1 X146.97301 Y107.02700 Z14.40000 E0.40692 F2400.00000
G1 X146.97301 Y94.69600 Z14.40000 E0.40692 F2400.00000
G1 X159.30400 Y94.69600 Z14.40000 E0.40692 F2400.00000
G1 X159.30400 Y97.40545 Z14.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 570
G0 X159.30400 Y94.69600 Z14.80000 F20000.00000
G0 X159.30400 Y157.30400 Z14.80000 F20000.00000
G0 X159.30400 Y157.30400 Z14.60000 F20000.00000
G0 X159.30400 Y157.30400 Z14.40000 F20000.00000
; Layers: 571
G0 X159.30400 Y157.30400 Z14.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.97301 Y157.30400 Z14.40000 E0.40692 F2400.00000
G1 X146.97301 Y144.97301 Z14.40000 E0.40692 F2400.00000
G1 X159.30400 Y144.97301 Z14.40000 E0.40692 F2400.00000
G1 X159.30400 Y157.30400 Z14.40000 E0.40692 F2400.00000
G1 X156.59455 Y157.30400 Z14.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 572
G0 X159.30400 Y157.30400 Z14.80000 F20000.00000
G0 X96.69600 Y157.30400 Z14.80000 F20000.00000
G0 X96.69600 Y157.30400 Z14.60000 F20000.00000
G0 X96.69600 Y157.30400 Z14.40000 F20000.00000
; Layers: 573
G0 X96.69600 Y157.30400 Z14.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.69600 Y144.97301 Z14.40000 E0.40692 F2400.00000
G1 X109.02700 Y144.97301 Z14.40000 E0.40692 F2400.00000
G1 X109.02700 Y157.30400 Z14.40000 E0.40692 F2400.00000
G1 X96.69600 Y157.30400 Z14.40000 E0.40692 F2400.00000
G1 X96.69600 Y154.59455 Z14.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 574
G0 X96.69600 Y157.30400 Z14.80000 F20000.00000
G0 X96.93900 Y94.93900 Z14.80000 F20000.00000
G0 X96.93900 Y94.93900 Z14.60000 F20000.00000
; Layers: 575
G0 X96.93900 Y94.93900 Z14.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.27000 Y94.93900 Z14.60000 E0.40692 F2400.00000
G1 X109.27000 Y107.27000 Z14.60000 E0.40692 F2400.00000
G1 X96.93900 Y107.27000 Z14.60000 E0.40692 F2400.00000
G1 X96.93900 Y94.93900 Z14.60000 E0.40692 F2400.00000
G1 X99.64845 Y94.93900 Z14.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 576
G0 X96.93900 Y94.93900 Z15.00000 F20000.00000
G0 X159.06100 Y94.93900 Z15.00000 F20000.00000
G0 X159.06100 Y94.93900 Z14.80000 F20000.00000
G0 X159.06100 Y94.93900 Z14.60000 F20000.00000
; Layers: 577
G0 X159.06100 Y94.93900 Z14.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.06100 Y107.27000 Z14.60000 E0.40692 F2400.00000
G1 X146.73000 Y107.27000 Z14.60000 E0.40692 F2400.00000
G1 X146.73000 Y94.93900 Z14.60000 E0.40692 F2400.00000
G1 X159.06100 Y94.93900 Z14.60000 E0.40692 F2400.00000
G1 X159.06100 Y97.64845 Z14.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 578
G0 X159.06100 Y94.93900 Z15.00000 F20000.00000
G0 X159.06100 Y157.06100 Z15.00000 F20000.00000
G0 X159.06100 Y157.06100 Z14.80000 F20000.00000
G0 X159.06100 Y157.06100 Z14.60000 F20000.00000
; Layers: 579
G0 X159.06100 Y157.06100 Z14.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.73000 Y157.06100 Z14.60000 E0.40692 F2400.00000
G1 X146.73000 Y144.73000 Z14.60000 E0.40692 F2400.00000
G1 X159.06100 Y144.73000 Z14.60000 E0.40692 F2400.00000
G1 X159.06100 Y157.06100 Z14.60000 E0.40692 F2400.00000
G1 X156.35156 Y157.06100 Z14.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 580
G0 X159.06100 Y157.06100 Z15.00000 F20000.00000
G0 X96.93900 Y157.06100 Z15.00000 F20000.00000
G0 X96.93900 Y157.06100 Z14.80000 F20000.00000
G0 X96.93900 Y157.06100 Z14.60000 F20000.00000
; Layers: 581
G0 X96.93900 Y157.06100 Z14.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.93900 Y144.73000 Z14.60000 E0.40692 F2400.00000
G1 X109.27000 Y144.73000 Z14.60000 E0.40692 F2400.00000
G1 X109.27000 Y157.06100 Z14.60000 E0.40692 F2400.00000
G1 X96.93900 Y157.06100 Z14.60000 E0.40692 F2400.00000
G1 X96.93900 Y154.35156 Z14.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 582
G0 X96.93900 Y157.06100 Z15.00000 F20000.00000
G0 X97.18200 Y95.18200 Z15.00000 F20000.00000
G0 X97.18200 Y95.18200 Z14.80000 F20000.00000
; Layers: 583
G0 X97.18200 Y95.18200 Z14.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.51300 Y95.18200 Z14.80000 E0.40692 F2400.00000
G1 X109.51300 Y107.51300 Z14.80000 E0.40692 F2400.00000
G1 X97.18200 Y107.51300 Z14.80000 E0.40692 F2400.00000
G1 X97.18200 Y95.18200 Z14.80000 E0.40692 F2400.00000
G1 X99.89145 Y95.18200 Z14.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 584
G0 X97.18200 Y95.18200 Z15.20000 F20000.00000
G0 X158.81799 Y95.18200 Z15.20000 F20000.00000
G0 X158.81799 Y95.18200 Z15.00000 F20000.00000
G0 X158.81799 Y95.18200 Z14.80000 F20000.00000
; Layers: 585
G0 X158.81799 Y95.18200 Z14.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.81799 Y107.51300 Z14.80000 E0.40692 F2400.00000
G1 X146.48700 Y107.51300 Z14.80000 E0.40692 F2400.00000
G1 X146.48700 Y95.18200 Z14.80000 E0.40692 F2400.00000
G1 X158.81799 Y95.18200 Z14.80000 E0.40692 F2400.00000
G1 X158.81799 Y97.89145 Z14.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 586
G0 X158.81799 Y95.18200 Z15.20000 F20000.00000
G0 X158.81799 Y156.81799 Z15.20000 F20000.00000
G0 X158.81799 Y156.81799 Z15.00000 F20000.00000
G0 X158.81799 Y156.81799 Z14.80000 F20000.00000
; Layers: 587
G0 X158.81799 Y156.81799 Z14.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.48700 Y156.81799 Z14.80000 E0.40692 F2400.00000
G1 X146.48700 Y144.48700 Z14.80000 E0.40692 F2400.00000
G1 X158.81799 Y144.48700 Z14.80000 E0.40692 F2400.00000
G1 X158.81799 Y156.81799 Z14.80000 E0.40692 F2400.00000
G1 X156.10855 Y156.81799 Z14.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 588
G0 X158.81799 Y156.81799 Z15.20000 F20000.00000
G0 X97.18200 Y156.81799 Z15.20000 F20000.00000
G0 X97.18200 Y156.81799 Z15.00000 F20000.00000
G0 X97.18200 Y156.81799 Z14.80000 F20000.00000
; Layers: 589
G0 X97.18200 Y156.81799 Z14.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.18200 Y144.48700 Z14.80000 E0.40692 F2400.00000
G1 X109.51300 Y144.48700 Z14.80000 E0.40692 F2400.00000
G1 X109.51300 Y156.81799 Z14.80000 E0.40692 F2400.00000
G1 X97.18200 Y156.81799 Z14.80000 E0.40692 F2400.00000
G1 X97.18200 Y154.10855 Z14.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 590
G0 X97.18200 Y156.81799 Z15.20000 F20000.00000
G0 X97.42500 Y95.42500 Z15.20000 F20000.00000
G0 X97.42500 Y95.42500 Z15.00000 F20000.00000
; Layers: 591
G0 X97.42500 Y95.42500 Z15.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.75600 Y95.42500 Z15.00000 E0.40692 F2400.00000
G1 X109.75600 Y107.75600 Z15.00000 E0.40692 F2400.00000
G1 X97.42500 Y107.75600 Z15.00000 E0.40692 F2400.00000
G1 X97.42500 Y95.42500 Z15.00000 E0.40692 F2400.00000
G1 X100.13445 Y95.42500 Z15.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 592
G0 X97.42500 Y95.42500 Z15.40000 F20000.00000
G0 X158.57500 Y95.42500 Z15.40000 F20000.00000
G0 X158.57500 Y95.42500 Z15.20000 F20000.00000
G0 X158.57500 Y95.42500 Z15.00000 F20000.00000
; Layers: 593
G0 X158.57500 Y95.42500 Z15.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.57500 Y107.75600 Z15.00000 E0.40692 F2400.00000
G1 X146.24400 Y107.75600 Z15.00000 E0.40692 F2400.00000
G1 X146.24400 Y95.42500 Z15.00000 E0.40692 F2400.00000
G1 X158.57500 Y95.42500 Z15.00000 E0.40692 F2400.00000
G1 X158.57500 Y98.13445 Z15.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 594
G0 X158.57500 Y95.42500 Z15.40000 F20000.00000
G0 X158.57500 Y156.57500 Z15.40000 F20000.00000
G0 X158.57500 Y156.57500 Z15.20000 F20000.00000
G0 X158.57500 Y156.57500 Z15.00000 F20000.00000
; Layers: 595
G0 X158.57500 Y156.57500 Z15.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.24400 Y156.57500 Z15.00000 E0.40692 F2400.00000
G1 X146.24400 Y144.24400 Z15.00000 E0.40692 F2400.00000
G1 X158.57500 Y144.24400 Z15.00000 E0.40692 F2400.00000
G1 X158.57500 Y156.57500 Z15.00000 E0.40692 F2400.00000
G1 X155.86555 Y156.57500 Z15.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 596
G0 X158.57500 Y156.57500 Z15.40000 F20000.00000
G0 X97.42500 Y156.57500 Z15.40000 F20000.00000
G0 X97.42500 Y156.57500 Z15.20000 F20000.00000
G0 X97.42500 Y156.57500 Z15.00000 F20000.00000
; Layers: 597
G0 X97.42500 Y156.57500 Z15.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.42500 Y144.24400 Z15.00000 E0.40692 F2400.00000
G1 X109.75600 Y144.24400 Z15.00000 E0.40692 F2400.00000
G1 X109.75600 Y156.57500 Z15.00000 E0.40692 F2400.00000
G1 X97.42500 Y156.57500 Z15.00000 E0.40692 F2400.00000
G1 X97.42500 Y153.86555 Z15.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 598
G0 X97.42500 Y156.57500 Z15.40000 F20000.00000
G0 X97.66800 Y95.66800 Z15.40000 F20000.00000
G0 X97.66800 Y95.66800 Z15.20000 F20000.00000
; Layers: 599
G0 X97.66800 Y95.66800 Z15.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.99900 Y95.66800 Z15.20000 E0.40692 F2400.00000
G1 X109.99900 Y107.99900 Z15.20000 E0.40692 F2400.00000
G1 X97.66800 Y107.99900 Z15.20000 E0.40692 F2400.00000
G1 X97.66800 Y95.66800 Z15.20000 E0.40692 F2400.00000
G1 X100.37745 Y95.66800 Z15.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 600
G0 X97.66800 Y95.66800 Z15.60000 F20000.00000
G0 X158.33200 Y95.66800 Z15.60000 F20000.00000
G0 X158.33200 Y95.66800 Z15.40000 F20000.00000
G0 X158.33200 Y95.66800 Z15.20000 F20000.00000
; Layers: 601
G0 X158.33200 Y95.66800 Z15.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.33200 Y107.99900 Z15.20000 E0.40692 F2400.00000
G1 X146.00101 Y107.99900 Z15.20000 E0.40692 F2400.00000
G1 X146.00101 Y95.66800 Z15.20000 E0.40692 F2400.00000
G1 X158.33200 Y95.66800 Z15.20000 E0.40692 F2400.00000
G1 X158.33200 Y98.37745 Z15.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 602
G0 X158.33200 Y95.66800 Z15.60000 F20000.00000
G0 X158.33200 Y156.33200 Z15.60000 F20000.00000
G0 X158.33200 Y156.33200 Z15.40000 F20000.00000
G0 X158.33200 Y156.33200 Z15.20000 F20000.00000
; Layers: 603
G0 X158.33200 Y156.33200 Z15.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.00101 Y156.33200 Z15.20000 E0.40692 F2400.00000
G1 X146.00101 Y144.00101 Z15.20000 E0.40692 F2400.00000
G1 X158.33200 Y144.00101 Z15.20000 E0.40692 F2400.00000
G1 X158.33200 Y156.33200 Z15.20000 E0.40692 F2400.00000
G1 X155.62255 Y156.33200 Z15.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 604
G0 X158.33200 Y156.33200 Z15.60000 F20000.00000
G0 X97.66800 Y156.33200 Z15.60000 F20000.00000
G0 X97.66800 Y156.33200 Z15.40000 F20000.00000
G0 X97.66800 Y156.33200 Z15.20000 F20000.00000
; Layers: 605
G0 X97.66800 Y156.33200 Z15.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.66800 Y144.00101 Z15.20000 E0.40692 F2400.00000
G1 X109.99900 Y144.00101 Z15.20000 E0.40692 F2400.00000
G1 X109.99900 Y156.33200 Z15.20000 E0.40692 F2400.00000
G1 X97.66800 Y156.33200 Z15.20000 E0.40692 F2400.00000
G1 X97.66800 Y153.62255 Z15.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 606
G0 X97.66800 Y156.33200 Z15.60000 F20000.00000
G0 X97.91100 Y95.91100 Z15.60000 F20000.00000
G0 X97.91100 Y95.91100 Z15.40000 F20000.00000
; Layers: 607
G0 X97.91100 Y95.91100 Z15.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.24200 Y95.91100 Z15.40000 E0.40692 F2400.00000
G1 X110.24200 Y108.24200 Z15.40000 E0.40692 F2400.00000
G1 X97.91100 Y108.24200 Z15.40000 E0.40692 F2400.00000
G1 X97.91100 Y95.91100 Z15.40000 E0.40692 F2400.00000
G1 X100.62045 Y95.91100 Z15.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 608
G0 X97.91100 Y95.91100 Z15.80000 F20000.00000
G0 X158.08900 Y95.91100 Z15.80000 F20000.00000
G0 X158.08900 Y95.91100 Z15.60000 F20000.00000
G0 X158.08900 Y95.91100 Z15.40000 F20000.00000
; Layers: 609
G0 X158.08900 Y95.91100 Z15.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.08900 Y108.24200 Z15.40000 E0.40692 F2400.00000
G1 X145.75800 Y108.24200 Z15.40000 E0.40692 F2400.00000
G1 X145.75800 Y95.91100 Z15.40000 E0.40692 F2400.00000
G1 X158.08900 Y95.91100 Z15.40000 E0.40692 F2400.00000
G1 X158.08900 Y98.62045 Z15.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 610
G0 X158.08900 Y95.91100 Z15.80000 F20000.00000
G0 X158.08900 Y156.08900 Z15.80000 F20000.00000
G0 X158.08900 Y156.08900 Z15.60000 F20000.00000
G0 X158.08900 Y156.08900 Z15.40000 F20000.00000
; Layers: 611
G0 X158.08900 Y156.08900 Z15.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.75800 Y156.08900 Z15.40000 E0.40692 F2400.00000
G1 X145.75800 Y143.75800 Z15.40000 E0.40692 F2400.00000
G1 X158.08900 Y143.75800 Z15.40000 E0.40692 F2400.00000
G1 X158.08900 Y156.08900 Z15.40000 E0.40692 F2400.00000
G1 X155.37956 Y156.08900 Z15.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 612
G0 X158.08900 Y156.08900 Z15.80000 F20000.00000
G0 X97.91100 Y156.08900 Z15.80000 F20000.00000
G0 X97.91100 Y156.08900 Z15.60000 F20000.00000
G0 X97.91100 Y156.08900 Z15.40000 F20000.00000
; Layers: 613
G0 X97.91100 Y156.08900 Z15.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.91100 Y143.75800 Z15.40000 E0.40692 F2400.00000
G1 X110.24200 Y143.75800 Z15.40000 E0.40692 F2400.00000
G1 X110.24200 Y156.08900 Z15.40000 E0.40692 F2400.00000
G1 X97.91100 Y156.08900 Z15.40000 E0.40692 F2400.00000
G1 X97.91100 Y153.37956 Z15.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 614
G0 X97.91100 Y156.08900 Z15.80000 F20000.00000
G0 X98.15400 Y96.15400 Z15.80000 F20000.00000
G0 X98.15400 Y96.15400 Z15.60000 F20000.00000
; Layers: 615
G0 X98.15400 Y96.15400 Z15.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.48500 Y96.15400 Z15.60000 E0.40692 F2400.00000
G1 X110.48500 Y108.48500 Z15.60000 E0.40692 F2400.00000
G1 X98.15400 Y108.48500 Z15.60000 E0.40692 F2400.00000
G1 X98.15400 Y96.15400 Z15.60000 E0.40692 F2400.00000
G1 X100.86345 Y96.15400 Z15.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 616
G0 X98.15400 Y96.15400 Z16.00000 F20000.00000
G0 X157.84599 Y96.15400 Z16.00000 F20000.00000
G0 X157.84599 Y96.15400 Z15.80000 F20000.00000
G0 X157.84599 Y96.15400 Z15.60000 F20000.00000
; Layers: 617
G0 X157.84599 Y96.15400 Z15.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.84599 Y108.48500 Z15.60000 E0.40692 F2400.00000
G1 X145.51500 Y108.48500 Z15.60000 E0.40692 F2400.00000
G1 X145.51500 Y96.15400 Z15.60000 E0.40692 F2400.00000
G1 X157.84599 Y96.15400 Z15.60000 E0.40692 F2400.00000
G1 X157.84599 Y98.86345 Z15.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 618
G0 X157.84599 Y96.15400 Z16.00000 F20000.00000
G0 X157.84599 Y155.84599 Z16.00000 F20000.00000
G0 X157.84599 Y155.84599 Z15.80000 F20000.00000
G0 X157.84599 Y155.84599 Z15.60000 F20000.00000
; Layers: 619
G0 X157.84599 Y155.84599 Z15.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.51500 Y155.84599 Z15.60000 E0.40692 F2400.00000
G1 X145.51500 Y143.51500 Z15.60000 E0.40692 F2400.00000
G1 X157.84599 Y143.51500 Z15.60000 E0.40692 F2400.00000
G1 X157.84599 Y155.84599 Z15.60000 E0.40692 F2400.00000
G1 X155.13655 Y155.84599 Z15.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 620
G0 X157.84599 Y155.84599 Z16.00000 F20000.00000
G0 X98.15400 Y155.84599 Z16.00000 F20000.00000
G0 X98.15400 Y155.84599 Z15.80000 F20000.00000
G0 X98.15400 Y155.84599 Z15.60000 F20000.00000
; Layers: 621
G0 X98.15400 Y155.84599 Z15.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.15400 Y143.51500 Z15.60000 E0.40692 F2400.00000
G1 X110.48500 Y143.51500 Z15.60000 E0.40692 F2400.00000
G1 X110.48500 Y155.84599 Z15.60000 E0.40692 F2400.00000
G1 X98.15400 Y155.84599 Z15.60000 E0.40692 F2400.00000
G1 X98.15400 Y153.13655 Z15.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 622
G0 X98.15400 Y155.84599 Z16.00000 F20000.00000
G0 X98.39700 Y96.39700 Z16.00000 F20000.00000
G0 X98.39700 Y96.39700 Z15.80000 F20000.00000
; Layers: 623
G0 X98.39700 Y96.39700 Z15.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.72800 Y96.39700 Z15.80000 E0.40692 F2400.00000
G1 X110.72800 Y108.72800 Z15.80000 E0.40692 F2400.00000
G1 X98.39700 Y108.72800 Z15.80000 E0.40692 F2400.00000
G1 X98.39700 Y96.39700 Z15.80000 E0.40692 F2400.00000
G1 X101.10645 Y96.39700 Z15.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 624
G0 X98.39700 Y96.39700 Z16.20000 F20000.00000
G0 X157.60300 Y96.39700 Z16.20000 F20000.00000
G0 X157.60300 Y96.39700 Z16.00000 F20000.00000
G0 X157.60300 Y96.39700 Z15.80000 F20000.00000
; Layers: 625
G0 X157.60300 Y96.39700 Z15.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.60300 Y108.72800 Z15.80000 E0.40692 F2400.00000
G1 X145.27200 Y108.72800 Z15.80000 E0.40692 F2400.00000
G1 X145.27200 Y96.39700 Z15.80000 E0.40692 F2400.00000
G1 X157.60300 Y96.39700 Z15.80000 E0.40692 F2400.00000
G1 X157.60300 Y99.10645 Z15.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 626
G0 X157.60300 Y96.39700 Z16.20000 F20000.00000
G0 X157.60300 Y155.60300 Z16.20000 F20000.00000
G0 X157.60300 Y155.60300 Z16.00000 F20000.00000
G0 X157.60300 Y155.60300 Z15.80000 F20000.00000
; Layers: 627
G0 X157.60300 Y155.60300 Z15.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.27200 Y155.60300 Z15.80000 E0.40692 F2400.00000
G1 X145.27200 Y143.27200 Z15.80000 E0.40692 F2400.00000
G1 X157.60300 Y143.27200 Z15.80000 E0.40692 F2400.00000
G1 X157.60300 Y155.60300 Z15.80000 E0.40692 F2400.00000
G1 X154.89355 Y155.60300 Z15.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 628
G0 X157.60300 Y155.60300 Z16.20000 F20000.00000
G0 X98.39700 Y155.60300 Z16.20000 F20000.00000
G0 X98.39700 Y155.60300 Z16.00000 F20000.00000
G0 X98.39700 Y155.60300 Z15.80000 F20000.00000
; Layers: 629
G0 X98.39700 Y155.60300 Z15.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.39700 Y143.27200 Z15.80000 E0.40692 F2400.00000
G1 X110.72800 Y143.27200 Z15.80000 E0.40692 F2400.00000
G1 X110.72800 Y155.60300 Z15.80000 E0.40692 F2400.00000
G1 X98.39700 Y155.60300 Z15.80000 E0.40692 F2400.00000
G1 X98.39700 Y152.89355 Z15.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 630
G0 X98.39700 Y155.60300 Z16.20000 F20000.00000
G0 X98.64000 Y96.64000 Z16.20000 F20000.00000
G0 X98.64000 Y96.64000 Z16.00000 F20000.00000
; Layers: 631
G0 X98.64000 Y96.64000 Z16.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.97100 Y96.64000 Z16.00000 E0.40692 F2400.00000
G1 X110.97100 Y108.97100 Z16.00000 E0.40692 F2400.00000
G1 X98.64000 Y108.97100 Z16.00000 E0.40692 F2400.00000
G1 X98.64000 Y96.64000 Z16.00000 E0.40692 F2400.00000
G1 X101.34945 Y96.64000 Z16.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 632
G0 X98.64000 Y96.64000 Z16.40000 F20000.00000
G0 X157.36000 Y96.64000 Z16.40000 F20000.00000
G0 X157.36000 Y96.64000 Z16.20000 F20000.00000
G0 X157.36000 Y96.64000 Z16.00000 F20000.00000
; Layers: 633
G0 X157.36000 Y96.64000 Z16.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.36000 Y108.97100 Z16.00000 E0.40692 F2400.00000
G1 X145.02901 Y108.97100 Z16.00000 E0.40692 F2400.00000
G1 X145.02901 Y96.64000 Z16.00000 E0.40692 F2400.00000
G1 X157.36000 Y96.64000 Z16.00000 E0.40692 F2400.00000
G1 X157.36000 Y99.34945 Z16.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 634
G0 X157.36000 Y96.64000 Z16.40000 F20000.00000
G0 X157.36000 Y155.36000 Z16.40000 F20000.00000
G0 X157.36000 Y155.36000 Z16.20000 F20000.00000
G0 X157.36000 Y155.36000 Z16.00000 F20000.00000
; Layers: 635
G0 X157.36000 Y155.36000 Z16.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.02901 Y155.36000 Z16.00000 E0.40692 F2400.00000
G1 X145.02901 Y143.02901 Z16.00000 E0.40692 F2400.00000
G1 X157.36000 Y143.02901 Z16.00000 E0.40692 F2400.00000
G1 X157.36000 Y155.36000 Z16.00000 E0.40692 F2400.00000
G1 X154.65055 Y155.36000 Z16.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 636
G0 X157.36000 Y155.36000 Z16.40000 F20000.00000
G0 X98.64000 Y155.36000 Z16.40000 F20000.00000
G0 X98.64000 Y155.36000 Z16.20000 F20000.00000
G0 X98.64000 Y155.36000 Z16.00000 F20000.00000
; Layers: 637
G0 X98.64000 Y155.36000 Z16.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.64000 Y143.02901 Z16.00000 E0.40692 F2400.00000
G1 X110.97100 Y143.02901 Z16.00000 E0.40692 F2400.00000
G1 X110.97100 Y155.36000 Z16.00000 E0.40692 F2400.00000
G1 X98.64000 Y155.36000 Z16.00000 E0.40692 F2400.00000
G1 X98.64000 Y152.65055 Z16.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 638
G0 X98.64000 Y155.36000 Z16.40000 F20000.00000
G0 X98.88300 Y96.88300 Z16.40000 F20000.00000
G0 X98.88300 Y96.88300 Z16.20000 F20000.00000
; Layers: 639
G0 X98.88300 Y96.88300 Z16.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.21400 Y96.88300 Z16.20000 E0.40692 F2400.00000
G1 X111.21400 Y109.21400 Z16.20000 E0.40692 F2400.00000
G1 X98.88300 Y109.21400 Z16.20000 E0.40692 F2400.00000
G1 X98.88300 Y96.88300 Z16.20000 E0.40692 F2400.00000
G1 X101.59245 Y96.88300 Z16.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 640
G0 X98.88300 Y96.88300 Z16.60000 F20000.00000
G0 X157.11700 Y96.88300 Z16.60000 F20000.00000
G0 X157.11700 Y96.88300 Z16.40000 F20000.00000
G0 X157.11700 Y96.88300 Z16.20000 F20000.00000
; Layers: 641
G0 X157.11700 Y96.88300 Z16.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.11700 Y109.21400 Z16.20000 E0.40692 F2400.00000
G1 X144.78600 Y109.21400 Z16.20000 E0.40692 F2400.00000
G1 X144.78600 Y96.88300 Z16.20000 E0.40692 F2400.00000
G1 X157.11700 Y96.88300 Z16.20000 E0.40692 F2400.00000
G1 X157.11700 Y99.59245 Z16.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 642
G0 X157.11700 Y96.88300 Z16.60000 F20000.00000
G0 X157.11700 Y155.11700 Z16.60000 F20000.00000
G0 X157.11700 Y155.11700 Z16.40000 F20000.00000
G0 X157.11700 Y155.11700 Z16.20000 F20000.00000
; Layers: 643
G0 X157.11700 Y155.11700 Z16.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.78600 Y155.11700 Z16.20000 E0.40692 F2400.00000
G1 X144.78600 Y142.78600 Z16.20000 E0.40692 F2400.00000
G1 X157.11700 Y142.78600 Z16.20000 E0.40692 F2400.00000
G1 X157.11700 Y155.11700 Z16.20000 E0.40692 F2400.00000
G1 X154.40756 Y155.11700 Z16.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 644
G0 X157.11700 Y155.11700 Z16.60000 F20000.00000
G0 X98.88300 Y155.11700 Z16.60000 F20000.00000
G0 X98.88300 Y155.11700 Z16.40000 F20000.00000
G0 X98.88300 Y155.11700 Z16.20000 F20000.00000
; Layers: 645
G0 X98.88300 Y155.11700 Z16.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.88300 Y142.78600 Z16.20000 E0.40692 F2400.00000
G1 X111.21400 Y142.78600 Z16.20000 E0.40692 F2400.00000
G1 X111.21400 Y155.11700 Z16.20000 E0.40692 F2400.00000
G1 X98.88300 Y155.11700 Z16.20000 E0.40692 F2400.00000
G1 X98.88300 Y152.40756 Z16.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 646
G0 X98.88300 Y155.11700 Z16.60000 F20000.00000
G0 X99.12600 Y97.12600 Z16.60000 F20000.00000
G0 X99.12600 Y97.12600 Z16.40000 F20000.00000
; Layers: 647
G0 X99.12600 Y97.12600 Z16.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.45700 Y97.12600 Z16.40000 E0.40692 F2400.00000
G1 X111.45700 Y109.45700 Z16.40000 E0.40692 F2400.00000
G1 X99.12600 Y109.45700 Z16.40000 E0.40692 F2400.00000
G1 X99.12600 Y97.12600 Z16.40000 E0.40692 F2400.00000
G1 X101.83545 Y97.12600 Z16.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 648
G0 X99.12600 Y97.12600 Z16.80000 F20000.00000
G0 X156.87399 Y97.12600 Z16.80000 F20000.00000
G0 X156.87399 Y97.12600 Z16.60000 F20000.00000
G0 X156.87399 Y97.12600 Z16.40000 F20000.00000
; Layers: 649
G0 X156.87399 Y97.12600 Z16.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.87399 Y109.45700 Z16.40000 E0.40692 F2400.00000
G1 X144.54300 Y109.45700 Z16.40000 E0.40692 F2400.00000
G1 X144.54300 Y97.12600 Z16.40000 E0.40692 F2400.00000
G1 X156.87399 Y97.12600 Z16.40000 E0.40692 F2400.00000
G1 X156.87399 Y99.83545 Z16.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 650
G0 X156.87399 Y97.12600 Z16.80000 F20000.00000
G0 X156.87399 Y154.87399 Z16.80000 F20000.00000
G0 X156.87399 Y154.87399 Z16.60000 F20000.00000
G0 X156.87399 Y154.87399 Z16.40000 F20000.00000
; Layers: 651
G0 X156.87399 Y154.87399 Z16.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.54300 Y154.87399 Z16.40000 E0.40692 F2400.00000
G1 X144.54300 Y142.54300 Z16.40000 E0.40692 F2400.00000
G1 X156.87399 Y142.54300 Z16.40000 E0.40692 F2400.00000
G1 X156.87399 Y154.87399 Z16.40000 E0.40692 F2400.00000
G1 X154.16455 Y154.87399 Z16.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 652
G0 X156.87399 Y154.87399 Z16.80000 F20000.00000
G0 X99.12600 Y154.87399 Z16.80000 F20000.00000
G0 X99.12600 Y154.87399 Z16.60000 F20000.00000
G0 X99.12600 Y154.87399 Z16.40000 F20000.00000
; Layers: 653
G0 X99.12600 Y154.87399 Z16.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.12600 Y142.54300 Z16.40000 E0.40692 F2400.00000
G1 X111.45700 Y142.54300 Z16.40000 E0.40692 F2400.00000
G1 X111.45700 Y154.87399 Z16.40000 E0.40692 F2400.00000
G1 X99.12600 Y154.87399 Z16.40000 E0.40692 F2400.00000
G1 X99.12600 Y152.16455 Z16.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 654
G0 X99.12600 Y154.87399 Z16.80000 F20000.00000
G0 X99.36900 Y97.36900 Z16.80000 F20000.00000
G0 X99.36900 Y97.36900 Z16.60000 F20000.00000
; Layers: 655
G0 X99.36900 Y97.36900 Z16.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.70000 Y97.36900 Z16.60000 E0.40692 F2400.00000
G1 X111.70000 Y109.70000 Z16.60000 E0.40692 F2400.00000
G1 X99.36900 Y109.70000 Z16.60000 E0.40692 F2400.00000
G1 X99.36900 Y97.36900 Z16.60000 E0.40692 F2400.00000
G1 X102.07845 Y97.36900 Z16.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 656
G0 X99.36900 Y97.36900 Z17.00000 F20000.00000
G0 X156.63100 Y97.36900 Z17.00000 F20000.00000
G0 X156.63100 Y97.36900 Z16.80000 F20000.00000
G0 X156.63100 Y97.36900 Z16.60000 F20000.00000
; Layers: 657
G0 X156.63100 Y97.36900 Z16.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.63100 Y109.70000 Z16.60000 E0.40692 F2400.00000
G1 X144.30000 Y109.70000 Z16.60000 E0.40692 F2400.00000
G1 X144.30000 Y97.36900 Z16.60000 E0.40692 F2400.00000
G1 X156.63100 Y97.36900 Z16.60000 E0.40692 F2400.00000
G1 X156.63100 Y100.07845 Z16.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 658
G0 X156.63100 Y97.36900 Z17.00000 F20000.00000
G0 X156.63100 Y154.63100 Z17.00000 F20000.00000
G0 X156.63100 Y154.63100 Z16.80000 F20000.00000
G0 X156.63100 Y154.63100 Z16.60000 F20000.00000
; Layers: 659
G0 X156.63100 Y154.63100 Z16.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.30000 Y154.63100 Z16.60000 E0.40692 F2400.00000
G1 X144.30000 Y142.30000 Z16.60000 E0.40692 F2400.00000
G1 X156.63100 Y142.30000 Z16.60000 E0.40692 F2400.00000
G1 X156.63100 Y154.63100 Z16.60000 E0.40692 F2400.00000
G1 X153.92155 Y154.63100 Z16.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 660
G0 X156.63100 Y154.63100 Z17.00000 F20000.00000
G0 X99.36900 Y154.63100 Z17.00000 F20000.00000
G0 X99.36900 Y154.63100 Z16.80000 F20000.00000
G0 X99.36900 Y154.63100 Z16.60000 F20000.00000
; Layers: 661
G0 X99.36900 Y154.63100 Z16.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.36900 Y142.30000 Z16.60000 E0.40692 F2400.00000
G1 X111.70000 Y142.30000 Z16.60000 E0.40692 F2400.00000
G1 X111.70000 Y154.63100 Z16.60000 E0.40692 F2400.00000
G1 X99.36900 Y154.63100 Z16.60000 E0.40692 F2400.00000
G1 X99.36900 Y151.92155 Z16.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 662
G0 X99.36900 Y154.63100 Z17.00000 F20000.00000
G0 X99.61200 Y97.61200 Z17.00000 F20000.00000
G0 X99.61200 Y97.61200 Z16.80000 F20000.00000
; Layers: 663
G0 X99.61200 Y97.61200 Z16.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.94300 Y97.61200 Z16.80000 E0.40692 F2400.00000
G1 X111.94300 Y109.94300 Z16.80000 E0.40692 F2400.00000
G1 X99.61200 Y109.94300 Z16.80000 E0.40692 F2400.00000
G1 X99.61200 Y97.61200 Z16.80000 E0.40692 F2400.00000
G1 X102.32145 Y97.61200 Z16.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 664
G0 X99.61200 Y97.61200 Z17.20000 F20000.00000
G0 X156.38800 Y97.61200 Z17.20000 F20000.00000
G0 X156.38800 Y97.61200 Z17.00000 F20000.00000
G0 X156.38800 Y97.61200 Z16.80000 F20000.00000
; Layers: 665
G0 X156.38800 Y97.61200 Z16.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.38800 Y109.94300 Z16.80000 E0.40692 F2400.00000
G1 X144.05701 Y109.94300 Z16.80000 E0.40692 F2400.00000
G1 X144.05701 Y97.61200 Z16.80000 E0.40692 F2400.00000
G1 X156.38800 Y97.61200 Z16.80000 E0.40692 F2400.00000
G1 X156.38800 Y100.32145 Z16.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 666
G0 X156.38800 Y97.61200 Z17.20000 F20000.00000
G0 X156.38800 Y154.38800 Z17.20000 F20000.00000
G0 X156.38800 Y154.38800 Z17.00000 F20000.00000
G0 X156.38800 Y154.38800 Z16.80000 F20000.00000
; Layers: 667
G0 X156.38800 Y154.38800 Z16.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.05701 Y154.38800 Z16.80000 E0.40692 F2400.00000
G1 X144.05701 Y142.05701 Z16.80000 E0.40692 F2400.00000
G1 X156.38800 Y142.05701 Z16.80000 E0.40692 F2400.00000
G1 X156.38800 Y154.38800 Z16.80000 E0.40692 F2400.00000
G1 X153.67855 Y154.38800 Z16.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 668
G0 X156.38800 Y154.38800 Z17.20000 F20000.00000
G0 X99.61200 Y154.38800 Z17.20000 F20000.00000
G0 X99.61200 Y154.38800 Z17.00000 F20000.00000
G0 X99.61200 Y154.38800 Z16.80000 F20000.00000
; Layers: 669
G0 X99.61200 Y154.38800 Z16.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.61200 Y142.05701 Z16.80000 E0.40692 F2400.00000
G1 X111.94300 Y142.05701 Z16.80000 E0.40692 F2400.00000
G1 X111.94300 Y154.38800 Z16.80000 E0.40692 F2400.00000
G1 X99.61200 Y154.38800 Z16.80000 E0.40692 F2400.00000
G1 X99.61200 Y151.67855 Z16.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 670
G0 X99.61200 Y154.38800 Z17.20000 F20000.00000
G0 X99.85500 Y97.85500 Z17.20000 F20000.00000
G0 X99.85500 Y97.85500 Z17.00000 F20000.00000
; Layers: 671
G0 X99.85500 Y97.85500 Z17.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.18600 Y97.85500 Z17.00000 E0.40692 F2400.00000
G1 X112.18600 Y110.18600 Z17.00000 E0.40692 F2400.00000
G1 X99.85500 Y110.18600 Z17.00000 E0.40692 F2400.00000
G1 X99.85500 Y97.85500 Z17.00000 E0.40692 F2400.00000
G1 X102.56445 Y97.85500 Z17.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 672
G0 X99.85500 Y97.85500 Z17.40000 F20000.00000
G0 X156.14500 Y97.85500 Z17.40000 F20000.00000
G0 X156.14500 Y97.85500 Z17.20000 F20000.00000
G0 X156.14500 Y97.85500 Z17.00000 F20000.00000
; Layers: 673
G0 X156.14500 Y97.85500 Z17.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.14500 Y110.18600 Z17.00000 E0.40692 F2400.00000
G1 X143.81400 Y110.18600 Z17.00000 E0.40692 F2400.00000
G1 X143.81400 Y97.85500 Z17.00000 E0.40692 F2400.00000
G1 X156.14500 Y97.85500 Z17.00000 E0.40692 F2400.00000
G1 X156.14500 Y100.56445 Z17.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 674
G0 X156.14500 Y97.85500 Z17.40000 F20000.00000
G0 X156.14500 Y154.14500 Z17.40000 F20000.00000
G0 X156.14500 Y154.14500 Z17.20000 F20000.00000
G0 X156.14500 Y154.14500 Z17.00000 F20000.00000
; Layers: 675
G0 X156.14500 Y154.14500 Z17.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.81400 Y154.14500 Z17.00000 E0.40692 F2400.00000
G1 X143.81400 Y141.81400 Z17.00000 E0.40692 F2400.00000
G1 X156.14500 Y141.81400 Z17.00000 E0.40692 F2400.00000
G1 X156.14500 Y154.14500 Z17.00000 E0.40692 F2400.00000
G1 X153.43556 Y154.14500 Z17.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 676
G0 X156.14500 Y154.14500 Z17.40000 F20000.00000
G0 X99.85500 Y154.14500 Z17.40000 F20000.00000
G0 X99.85500 Y154.14500 Z17.20000 F20000.00000
G0 X99.85500 Y154.14500 Z17.00000 F20000.00000
; Layers: 677
G0 X99.85500 Y154.14500 Z17.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.85500 Y141.81400 Z17.00000 E0.40692 F2400.00000
G1 X112.18600 Y141.81400 Z17.00000 E0.40692 F2400.00000
G1 X112.18600 Y154.14500 Z17.00000 E0.40692 F2400.00000
G1 X99.85500 Y154.14500 Z17.00000 E0.40692 F2400.00000
G1 X99.85500 Y151.43556 Z17.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 678
G0 X99.85500 Y154.14500 Z17.40000 F20000.00000
G0 X100.09800 Y98.09800 Z17.40000 F20000.00000
G0 X100.09800 Y98.09800 Z17.20000 F20000.00000
; Layers: 679
G0 X100.09800 Y98.09800 Z17.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.42900 Y98.09800 Z17.20000 E0.40692 F2400.00000
G1 X112.42900 Y110.42900 Z17.20000 E0.40692 F2400.00000
G1 X100.09800 Y110.42900 Z17.20000 E0.40692 F2400.00000
G1 X100.09800 Y98.09800 Z17.20000 E0.40692 F2400.00000
G1 X102.80745 Y98.09800 Z17.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 680
G0 X100.09800 Y98.09800 Z17.60000 F20000.00000
G0 X155.90199 Y98.09800 Z17.60000 F20000.00000
G0 X155.90199 Y98.09800 Z17.40000 F20000.00000
G0 X155.90199 Y98.09800 Z17.20000 F20000.00000
; Layers: 681
G0 X155.90199 Y98.09800 Z17.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.90199 Y110.42900 Z17.20000 E0.40692 F2400.00000
G1 X143.57100 Y110.42900 Z17.20000 E0.40692 F2400.00000
G1 X143.57100 Y98.09800 Z17.20000 E0.40692 F2400.00000
G1 X155.90199 Y98.09800 Z17.20000 E0.40692 F2400.00000
G1 X155.90199 Y100.80745 Z17.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 682
G0 X155.90199 Y98.09800 Z17.60000 F20000.00000
G0 X155.90199 Y153.90199 Z17.60000 F20000.00000
G0 X155.90199 Y153.90199 Z17.40000 F20000.00000
G0 X155.90199 Y153.90199 Z17.20000 F20000.00000
; Layers: 683
G0 X155.90199 Y153.90199 Z17.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.57100 Y153.90199 Z17.20000 E0.40692 F2400.00000
G1 X143.57100 Y141.57100 Z17.20000 E0.40692 F2400.00000
G1 X155.90199 Y141.57100 Z17.20000 E0.40692 F2400.00000
G1 X155.90199 Y153.90199 Z17.20000 E0.40692 F2400.00000
G1 X153.19255 Y153.90199 Z17.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 684
G0 X155.90199 Y153.90199 Z17.60000 F20000.00000
G0 X100.09800 Y153.90199 Z17.60000 F20000.00000
G0 X100.09800 Y153.90199 Z17.40000 F20000.00000
G0 X100.09800 Y153.90199 Z17.20000 F20000.00000
; Layers: 685
G0 X100.09800 Y153.90199 Z17.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.09800 Y141.57100 Z17.20000 E0.40692 F2400.00000
G1 X112.42900 Y141.57100 Z17.20000 E0.40692 F2400.00000
G1 X112.42900 Y153.90199 Z17.20000 E0.40692 F2400.00000
G1 X100.09800 Y153.90199 Z17.20000 E0.40692 F2400.00000
G1 X100.09800 Y151.19255 Z17.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 686
G0 X100.09800 Y153.90199 Z17.60000 F20000.00000
G0 X100.34100 Y98.34100 Z17.60000 F20000.00000
G0 X100.34100 Y98.34100 Z17.40000 F20000.00000
; Layers: 687
G0 X100.34100 Y98.34100 Z17.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.67200 Y98.34100 Z17.40000 E0.40692 F2400.00000
G1 X112.67200 Y110.67200 Z17.40000 E0.40692 F2400.00000
G1 X100.34100 Y110.67200 Z17.40000 E0.40692 F2400.00000
G1 X100.34100 Y98.34100 Z17.40000 E0.40692 F2400.00000
G1 X103.05045 Y98.34100 Z17.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 688
G0 X100.34100 Y98.34100 Z17.80000 F20000.00000
G0 X155.65900 Y98.34100 Z17.80000 F20000.00000
G0 X155.65900 Y98.34100 Z17.60000 F20000.00000
G0 X155.65900 Y98.34100 Z17.40000 F20000.00000
; Layers: 689
G0 X155.65900 Y98.34100 Z17.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.65900 Y110.67200 Z17.40000 E0.40692 F2400.00000
G1 X143.32800 Y110.67200 Z17.40000 E0.40692 F2400.00000
G1 X143.32800 Y98.34100 Z17.40000 E0.40692 F2400.00000
G1 X155.65900 Y98.34100 Z17.40000 E0.40692 F2400.00000
G1 X155.65900 Y101.05045 Z17.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 690
G0 X155.65900 Y98.34100 Z17.80000 F20000.00000
G0 X155.65900 Y153.65900 Z17.80000 F20000.00000
G0 X155.65900 Y153.65900 Z17.60000 F20000.00000
G0 X155.65900 Y153.65900 Z17.40000 F20000.00000
; Layers: 691
G0 X155.65900 Y153.65900 Z17.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.32800 Y153.65900 Z17.40000 E0.40692 F2400.00000
G1 X143.32800 Y141.32800 Z17.40000 E0.40692 F2400.00000
G1 X155.65900 Y141.32800 Z17.40000 E0.40692 F2400.00000
G1 X155.65900 Y153.65900 Z17.40000 E0.40692 F2400.00000
G1 X152.94955 Y153.65900 Z17.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 692
G0 X155.65900 Y153.65900 Z17.80000 F20000.00000
G0 X100.34100 Y153.65900 Z17.80000 F20000.00000
G0 X100.34100 Y153.65900 Z17.60000 F20000.00000
G0 X100.34100 Y153.65900 Z17.40000 F20000.00000
; Layers: 693
G0 X100.34100 Y153.65900 Z17.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.34100 Y141.32800 Z17.40000 E0.40692 F2400.00000
G1 X112.67200 Y141.32800 Z17.40000 E0.40692 F2400.00000
G1 X112.67200 Y153.65900 Z17.40000 E0.40692 F2400.00000
G1 X100.34100 Y153.65900 Z17.40000 E0.40692 F2400.00000
G1 X100.34100 Y150.94955 Z17.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 694
G0 X100.34100 Y153.65900 Z17.80000 F20000.00000
G0 X100.58400 Y98.58400 Z17.80000 F20000.00000
G0 X100.58400 Y98.58400 Z17.60000 F20000.00000
; Layers: 695
G0 X100.58400 Y98.58400 Z17.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.91500 Y98.58400 Z17.60000 E0.40692 F2400.00000
G1 X112.91500 Y110.91500 Z17.60000 E0.40692 F2400.00000
G1 X100.58400 Y110.91500 Z17.60000 E0.40692 F2400.00000
G1 X100.58400 Y98.58400 Z17.60000 E0.40692 F2400.00000
G1 X103.29345 Y98.58400 Z17.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 696
G0 X100.58400 Y98.58400 Z18.00000 F20000.00000
G0 X155.41600 Y98.58400 Z18.00000 F20000.00000
G0 X155.41600 Y98.58400 Z17.80000 F20000.00000
G0 X155.41600 Y98.58400 Z17.60000 F20000.00000
; Layers: 697
G0 X155.41600 Y98.58400 Z17.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.41600 Y110.91500 Z17.60000 E0.40692 F2400.00000
G1 X143.08400 Y110.91500 Z17.60000 E0.40696 F2400.00000
G1 X143.08400 Y98.58400 Z17.60000 E0.40692 F2400.00000
G1 X155.41600 Y98.58400 Z17.60000 E0.40696 F2400.00000
G1 X155.41600 Y101.29345 Z17.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 698
G0 X155.41600 Y98.58400 Z18.00000 F20000.00000
G0 X155.41600 Y153.41600 Z18.00000 F20000.00000
G0 X155.41600 Y153.41600 Z17.80000 F20000.00000
G0 X155.41600 Y153.41600 Z17.60000 F20000.00000
; Layers: 699
G0 X155.41600 Y153.41600 Z17.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.08400 Y153.41600 Z17.60000 E0.40696 F2400.00000
G1 X143.08400 Y141.08400 Z17.60000 E0.40696 F2400.00000
G1 X155.41600 Y141.08400 Z17.60000 E0.40696 F2400.00000
G1 X155.41600 Y153.41600 Z17.60000 E0.40696 F2400.00000
G1 X152.70655 Y153.41600 Z17.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 700
G0 X155.41600 Y153.41600 Z18.00000 F20000.00000
G0 X100.58400 Y153.41600 Z18.00000 F20000.00000
G0 X100.58400 Y153.41600 Z17.80000 F20000.00000
G0 X100.58400 Y153.41600 Z17.60000 F20000.00000
; Layers: 701
G0 X100.58400 Y153.41600 Z17.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.58400 Y141.08400 Z17.60000 E0.40696 F2400.00000
G1 X112.91500 Y141.08400 Z17.60000 E0.40692 F2400.00000
G1 X112.91500 Y153.41600 Z17.60000 E0.40696 F2400.00000
G1 X100.58400 Y153.41600 Z17.60000 E0.40692 F2400.00000
G1 X100.58400 Y150.70655 Z17.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 702
G0 X100.58400 Y153.41600 Z18.00000 F20000.00000
G0 X100.82800 Y98.82800 Z18.00000 F20000.00000
G0 X100.82800 Y98.82800 Z17.80000 F20000.00000
; Layers: 703
G0 X100.82800 Y98.82800 Z17.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.15900 Y98.82800 Z17.80000 E0.40692 F2400.00000
G1 X113.15900 Y111.15900 Z17.80000 E0.40692 F2400.00000
G1 X100.82800 Y111.15900 Z17.80000 E0.40692 F2400.00000
G1 X100.82800 Y98.82800 Z17.80000 E0.40692 F2400.00000
G1 X103.53745 Y98.82800 Z17.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 704
G0 X100.82800 Y98.82800 Z18.20000 F20000.00000
G0 X155.17200 Y98.82800 Z18.20000 F20000.00000
G0 X155.17200 Y98.82800 Z18.00000 F20000.00000
G0 X155.17200 Y98.82800 Z17.80000 F20000.00000
; Layers: 705
G0 X155.17200 Y98.82800 Z17.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.17200 Y111.15900 Z17.80000 E0.40692 F2400.00000
G1 X142.84100 Y111.15900 Z17.80000 E0.40692 F2400.00000
G1 X142.84100 Y98.82800 Z17.80000 E0.40692 F2400.00000
G1 X155.17200 Y98.82800 Z17.80000 E0.40692 F2400.00000
G1 X155.17200 Y101.53745 Z17.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 706
G0 X155.17200 Y98.82800 Z18.20000 F20000.00000
G0 X155.17200 Y153.17200 Z18.20000 F20000.00000
G0 X155.17200 Y153.17200 Z18.00000 F20000.00000
G0 X155.17200 Y153.17200 Z17.80000 F20000.00000
; Layers: 707
G0 X155.17200 Y153.17200 Z17.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.84100 Y153.17200 Z17.80000 E0.40692 F2400.00000
G1 X142.84100 Y140.84100 Z17.80000 E0.40692 F2400.00000
G1 X155.17200 Y140.84100 Z17.80000 E0.40692 F2400.00000
G1 X155.17200 Y153.17200 Z17.80000 E0.40692 F2400.00000
G1 X152.46255 Y153.17200 Z17.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 708
G0 X155.17200 Y153.17200 Z18.20000 F20000.00000
G0 X100.82800 Y153.17200 Z18.20000 F20000.00000
G0 X100.82800 Y153.17200 Z18.00000 F20000.00000
G0 X100.82800 Y153.17200 Z17.80000 F20000.00000
; Layers: 709
G0 X100.82800 Y153.17200 Z17.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.82800 Y140.84100 Z17.80000 E0.40692 F2400.00000
G1 X113.15900 Y140.84100 Z17.80000 E0.40692 F2400.00000
G1 X113.15900 Y153.17200 Z17.80000 E0.40692 F2400.00000
G1 X100.82800 Y153.17200 Z17.80000 E0.40692 F2400.00000
G1 X100.82800 Y150.46255 Z17.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 710
G0 X100.82800 Y153.17200 Z18.20000 F20000.00000
G0 X101.07100 Y99.07100 Z18.20000 F20000.00000
G0 X101.07100 Y99.07100 Z18.00000 F20000.00000
; Layers: 711
G0 X101.07100 Y99.07100 Z18.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.40200 Y99.07100 Z18.00000 E0.40692 F2400.00000
G1 X113.40200 Y111.40200 Z18.00000 E0.40692 F2400.00000
G1 X101.07100 Y111.40200 Z18.00000 E0.40692 F2400.00000
G1 X101.07100 Y99.07100 Z18.00000 E0.40692 F2400.00000
G1 X103.78045 Y99.07100 Z18.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 712
G0 X101.07100 Y99.07100 Z18.40000 F20000.00000
G0 X154.92900 Y99.07100 Z18.40000 F20000.00000
G0 X154.92900 Y99.07100 Z18.20000 F20000.00000
G0 X154.92900 Y99.07100 Z18.00000 F20000.00000
; Layers: 713
G0 X154.92900 Y99.07100 Z18.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.92900 Y111.40200 Z18.00000 E0.40692 F2400.00000
G1 X142.59801 Y111.40200 Z18.00000 E0.40692 F2400.00000
G1 X142.59801 Y99.07100 Z18.00000 E0.40692 F2400.00000
G1 X154.92900 Y99.07100 Z18.00000 E0.40692 F2400.00000
G1 X154.92900 Y101.78045 Z18.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 714
G0 X154.92900 Y99.07100 Z18.40000 F20000.00000
G0 X154.92900 Y152.92900 Z18.40000 F20000.00000
G0 X154.92900 Y152.92900 Z18.20000 F20000.00000
G0 X154.92900 Y152.92900 Z18.00000 F20000.00000
; Layers: 715
G0 X154.92900 Y152.92900 Z18.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.59801 Y152.92900 Z18.00000 E0.40692 F2400.00000
G1 X142.59801 Y140.59801 Z18.00000 E0.40692 F2400.00000
G1 X154.92900 Y140.59801 Z18.00000 E0.40692 F2400.00000
G1 X154.92900 Y152.92900 Z18.00000 E0.40692 F2400.00000
G1 X152.21955 Y152.92900 Z18.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 716
G0 X154.92900 Y152.92900 Z18.40000 F20000.00000
G0 X101.07100 Y152.92900 Z18.40000 F20000.00000
G0 X101.07100 Y152.92900 Z18.20000 F20000.00000
G0 X101.07100 Y152.92900 Z18.00000 F20000.00000
; Layers: 717
G0 X101.07100 Y152.92900 Z18.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.07100 Y140.59801 Z18.00000 E0.40692 F2400.00000
G1 X113.40200 Y140.59801 Z18.00000 E0.40692 F2400.00000
G1 X113.40200 Y152.92900 Z18.00000 E0.40692 F2400.00000
G1 X101.07100 Y152.92900 Z18.00000 E0.40692 F2400.00000
G1 X101.07100 Y150.21955 Z18.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 718
G0 X101.07100 Y152.92900 Z18.40000 F20000.00000
G0 X101.31400 Y99.31400 Z18.40000 F20000.00000
G0 X101.31400 Y99.31400 Z18.20000 F20000.00000
; Layers: 719
G0 X101.31400 Y99.31400 Z18.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.64500 Y99.31400 Z18.20000 E0.40692 F2400.00000
G1 X113.64500 Y111.64500 Z18.20000 E0.40692 F2400.00000
G1 X101.31400 Y111.64500 Z18.20000 E0.40692 F2400.00000
G1 X101.31400 Y99.31400 Z18.20000 E0.40692 F2400.00000
G1 X104.02345 Y99.31400 Z18.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 720
G0 X101.31400 Y99.31400 Z18.60000 F20000.00000
G0 X154.68600 Y99.31400 Z18.60000 F20000.00000
G0 X154.68600 Y99.31400 Z18.40000 F20000.00000
G0 X154.68600 Y99.31400 Z18.20000 F20000.00000
; Layers: 721
G0 X154.68600 Y99.31400 Z18.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.68600 Y111.64500 Z18.20000 E0.40692 F2400.00000
G1 X142.35500 Y111.64500 Z18.20000 E0.40692 F2400.00000
G1 X142.35500 Y99.31400 Z18.20000 E0.40692 F2400.00000
G1 X154.68600 Y99.31400 Z18.20000 E0.40692 F2400.00000
G1 X154.68600 Y102.02345 Z18.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 722
G0 X154.68600 Y99.31400 Z18.60000 F20000.00000
G0 X154.68600 Y152.68600 Z18.60000 F20000.00000
G0 X154.68600 Y152.68600 Z18.40000 F20000.00000
G0 X154.68600 Y152.68600 Z18.20000 F20000.00000
; Layers: 723
G0 X154.68600 Y152.68600 Z18.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.35500 Y152.68600 Z18.20000 E0.40692 F2400.00000
G1 X142.35500 Y140.35500 Z18.20000 E0.40692 F2400.00000
G1 X154.68600 Y140.35500 Z18.20000 E0.40692 F2400.00000
G1 X154.68600 Y152.68600 Z18.20000 E0.40692 F2400.00000
G1 X151.97656 Y152.68600 Z18.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 724
G0 X154.68600 Y152.68600 Z18.60000 F20000.00000
G0 X101.31400 Y152.68600 Z18.60000 F20000.00000
G0 X101.31400 Y152.68600 Z18.40000 F20000.00000
G0 X101.31400 Y152.68600 Z18.20000 F20000.00000
; Layers: 725
G0 X101.31400 Y152.68600 Z18.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.31400 Y140.35500 Z18.20000 E0.40692 F2400.00000
G1 X113.64500 Y140.35500 Z18.20000 E0.40692 F2400.00000
G1 X113.64500 Y152.68600 Z18.20000 E0.40692 F2400.00000
G1 X101.31400 Y152.68600 Z18.20000 E0.40692 F2400.00000
G1 X101.31400 Y149.97656 Z18.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 726
G0 X101.31400 Y152.68600 Z18.60000 F20000.00000
G0 X101.55700 Y99.55700 Z18.60000 F20000.00000
G0 X101.55700 Y99.55700 Z18.40000 F20000.00000
; Layers: 727
G0 X101.55700 Y99.55700 Z18.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.88800 Y99.55700 Z18.40000 E0.40692 F2400.00000
G1 X113.88800 Y111.88800 Z18.40000 E0.40692 F2400.00000
G1 X101.55700 Y111.88800 Z18.40000 E0.40692 F2400.00000
G1 X101.55700 Y99.55700 Z18.40000 E0.40692 F2400.00000
G1 X104.26645 Y99.55700 Z18.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 728
G0 X101.55700 Y99.55700 Z18.80000 F20000.00000
G0 X154.44299 Y99.55700 Z18.80000 F20000.00000
G0 X154.44299 Y99.55700 Z18.60000 F20000.00000
G0 X154.44299 Y99.55700 Z18.40000 F20000.00000
; Layers: 729
G0 X154.44299 Y99.55700 Z18.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.44299 Y111.88800 Z18.40000 E0.40692 F2400.00000
G1 X142.11200 Y111.88800 Z18.40000 E0.40692 F2400.00000
G1 X142.11200 Y99.55700 Z18.40000 E0.40692 F2400.00000
G1 X154.44299 Y99.55700 Z18.40000 E0.40692 F2400.00000
G1 X154.44299 Y102.26645 Z18.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 730
G0 X154.44299 Y99.55700 Z18.80000 F20000.00000
G0 X154.44299 Y152.44299 Z18.80000 F20000.00000
G0 X154.44299 Y152.44299 Z18.60000 F20000.00000
G0 X154.44299 Y152.44299 Z18.40000 F20000.00000
; Layers: 731
G0 X154.44299 Y152.44299 Z18.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.11200 Y152.44299 Z18.40000 E0.40692 F2400.00000
G1 X142.11200 Y140.11200 Z18.40000 E0.40692 F2400.00000
G1 X154.44299 Y140.11200 Z18.40000 E0.40692 F2400.00000
G1 X154.44299 Y152.44299 Z18.40000 E0.40692 F2400.00000
G1 X151.73355 Y152.44299 Z18.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 732
G0 X154.44299 Y152.44299 Z18.80000 F20000.00000
G0 X101.55700 Y152.44299 Z18.80000 F20000.00000
G0 X101.55700 Y152.44299 Z18.60000 F20000.00000
G0 X101.55700 Y152.44299 Z18.40000 F20000.00000
; Layers: 733
G0 X101.55700 Y152.44299 Z18.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.55700 Y140.11200 Z18.40000 E0.40692 F2400.00000
G1 X113.88800 Y140.11200 Z18.40000 E0.40692 F2400.00000
G1 X113.88800 Y152.44299 Z18.40000 E0.40692 F2400.00000
G1 X101.55700 Y152.44299 Z18.40000 E0.40692 F2400.00000
G1 X101.55700 Y149.73355 Z18.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 734
G0 X101.55700 Y152.44299 Z18.80000 F20000.00000
G0 X101.80000 Y99.80000 Z18.80000 F20000.00000
G0 X101.80000 Y99.80000 Z18.60000 F20000.00000
; Layers: 735
G0 X101.80000 Y99.80000 Z18.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.13100 Y99.80000 Z18.60000 E0.40692 F2400.00000
G1 X114.13100 Y112.13100 Z18.60000 E0.40692 F2400.00000
G1 X101.80000 Y112.13100 Z18.60000 E0.40692 F2400.00000
G1 X101.80000 Y99.80000 Z18.60000 E0.40692 F2400.00000
G1 X104.50945 Y99.80000 Z18.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 736
G0 X101.80000 Y99.80000 Z19.00000 F20000.00000
G0 X154.20000 Y99.80000 Z19.00000 F20000.00000
G0 X154.20000 Y99.80000 Z18.80000 F20000.00000
G0 X154.20000 Y99.80000 Z18.60000 F20000.00000
; Layers: 737
G0 X154.20000 Y99.80000 Z18.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.20000 Y112.13100 Z18.60000 E0.40692 F2400.00000
G1 X141.86900 Y112.13100 Z18.60000 E0.40692 F2400.00000
G1 X141.86900 Y99.80000 Z18.60000 E0.40692 F2400.00000
G1 X154.20000 Y99.80000 Z18.60000 E0.40692 F2400.00000
G1 X154.20000 Y102.50945 Z18.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 738
G0 X154.20000 Y99.80000 Z19.00000 F20000.00000
G0 X154.20000 Y152.20000 Z19.00000 F20000.00000
G0 X154.20000 Y152.20000 Z18.80000 F20000.00000
G0 X154.20000 Y152.20000 Z18.60000 F20000.00000
; Layers: 739
G0 X154.20000 Y152.20000 Z18.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.86900 Y152.20000 Z18.60000 E0.40692 F2400.00000
G1 X141.86900 Y139.86900 Z18.60000 E0.40692 F2400.00000
G1 X154.20000 Y139.86900 Z18.60000 E0.40692 F2400.00000
G1 X154.20000 Y152.20000 Z18.60000 E0.40692 F2400.00000
G1 X151.49055 Y152.20000 Z18.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 740
G0 X154.20000 Y152.20000 Z19.00000 F20000.00000
G0 X101.80000 Y152.20000 Z19.00000 F20000.00000
G0 X101.80000 Y152.20000 Z18.80000 F20000.00000
G0 X101.80000 Y152.20000 Z18.60000 F20000.00000
; Layers: 741
G0 X101.80000 Y152.20000 Z18.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.80000 Y139.86900 Z18.60000 E0.40692 F2400.00000
G1 X114.13100 Y139.86900 Z18.60000 E0.40692 F2400.00000
G1 X114.13100 Y152.20000 Z18.60000 E0.40692 F2400.00000
G1 X101.80000 Y152.20000 Z18.60000 E0.40692 F2400.00000
G1 X101.80000 Y149.49055 Z18.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 742
G0 X101.80000 Y152.20000 Z19.00000 F20000.00000
G0 X102.04300 Y100.04300 Z19.00000 F20000.00000
G0 X102.04300 Y100.04300 Z18.80000 F20000.00000
; Layers: 743
G0 X102.04300 Y100.04300 Z18.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.37400 Y100.04300 Z18.80000 E0.40692 F2400.00000
G1 X114.37400 Y112.37400 Z18.80000 E0.40692 F2400.00000
G1 X102.04300 Y112.37400 Z18.80000 E0.40692 F2400.00000
G1 X102.04300 Y100.04300 Z18.80000 E0.40692 F2400.00000
G1 X104.75245 Y100.04300 Z18.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 744
G0 X102.04300 Y100.04300 Z19.20000 F20000.00000
G0 X153.95700 Y100.04300 Z19.20000 F20000.00000
G0 X153.95700 Y100.04300 Z19.00000 F20000.00000
G0 X153.95700 Y100.04300 Z18.80000 F20000.00000
; Layers: 745
G0 X153.95700 Y100.04300 Z18.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.95700 Y112.37400 Z18.80000 E0.40692 F2400.00000
G1 X141.62601 Y112.37400 Z18.80000 E0.40692 F2400.00000
G1 X141.62601 Y100.04300 Z18.80000 E0.40692 F2400.00000
G1 X153.95700 Y100.04300 Z18.80000 E0.40692 F2400.00000
G1 X153.95700 Y102.75245 Z18.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 746
G0 X153.95700 Y100.04300 Z19.20000 F20000.00000
G0 X153.95700 Y151.95700 Z19.20000 F20000.00000
G0 X153.95700 Y151.95700 Z19.00000 F20000.00000
G0 X153.95700 Y151.95700 Z18.80000 F20000.00000
; Layers: 747
G0 X153.95700 Y151.95700 Z18.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.62601 Y151.95700 Z18.80000 E0.40692 F2400.00000
G1 X141.62601 Y139.62601 Z18.80000 E0.40692 F2400.00000
G1 X153.95700 Y139.62601 Z18.80000 E0.40692 F2400.00000
G1 X153.95700 Y151.95700 Z18.80000 E0.40692 F2400.00000
G1 X151.24755 Y151.95700 Z18.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 748
G0 X153.95700 Y151.95700 Z19.20000 F20000.00000
G0 X102.04300 Y151.95700 Z19.20000 F20000.00000
G0 X102.04300 Y151.95700 Z19.00000 F20000.00000
G0 X102.04300 Y151.95700 Z18.80000 F20000.00000
; Layers: 749
G0 X102.04300 Y151.95700 Z18.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.04300 Y139.62601 Z18.80000 E0.40692 F2400.00000
G1 X114.37400 Y139.62601 Z18.80000 E0.40692 F2400.00000
G1 X114.37400 Y151.95700 Z18.80000 E0.40692 F2400.00000
G1 X102.04300 Y151.95700 Z18.80000 E0.40692 F2400.00000
G1 X102.04300 Y149.24755 Z18.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 750
G0 X102.04300 Y151.95700 Z19.20000 F20000.00000
G0 X102.28600 Y100.28600 Z19.20000 F20000.00000
G0 X102.28600 Y100.28600 Z19.00000 F20000.00000
; Layers: 751
G0 X102.28600 Y100.28600 Z19.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.61700 Y100.28600 Z19.00000 E0.40692 F2400.00000
G1 X114.61700 Y112.61700 Z19.00000 E0.40692 F2400.00000
G1 X102.28600 Y112.61700 Z19.00000 E0.40692 F2400.00000
G1 X102.28600 Y100.28600 Z19.00000 E0.40692 F2400.00000
G1 X104.99545 Y100.28600 Z19.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 752
G0 X102.28600 Y100.28600 Z19.40000 F20000.00000
G0 X153.71400 Y100.28600 Z19.40000 F20000.00000
G0 X153.71400 Y100.28600 Z19.20000 F20000.00000
G0 X153.71400 Y100.28600 Z19.00000 F20000.00000
; Layers: 753
G0 X153.71400 Y100.28600 Z19.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.71400 Y112.61700 Z19.00000 E0.40692 F2400.00000
G1 X141.38300 Y112.61700 Z19.00000 E0.40692 F2400.00000
G1 X141.38300 Y100.28600 Z19.00000 E0.40692 F2400.00000
G1 X153.71400 Y100.28600 Z19.00000 E0.40692 F2400.00000
G1 X153.71400 Y102.99545 Z19.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 754
G0 X153.71400 Y100.28600 Z19.40000 F20000.00000
G0 X153.71400 Y151.71400 Z19.40000 F20000.00000
G0 X153.71400 Y151.71400 Z19.20000 F20000.00000
G0 X153.71400 Y151.71400 Z19.00000 F20000.00000
; Layers: 755
G0 X153.71400 Y151.71400 Z19.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.38300 Y151.71400 Z19.00000 E0.40692 F2400.00000
G1 X141.38300 Y139.38300 Z19.00000 E0.40692 F2400.00000
G1 X153.71400 Y139.38300 Z19.00000 E0.40692 F2400.00000
G1 X153.71400 Y151.71400 Z19.00000 E0.40692 F2400.00000
G1 X151.00456 Y151.71400 Z19.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 756
G0 X153.71400 Y151.71400 Z19.40000 F20000.00000
G0 X102.28600 Y151.71400 Z19.40000 F20000.00000
G0 X102.28600 Y151.71400 Z19.20000 F20000.00000
G0 X102.28600 Y151.71400 Z19.00000 F20000.00000
; Layers: 757
G0 X102.28600 Y151.71400 Z19.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.28600 Y139.38300 Z19.00000 E0.40692 F2400.00000
G1 X114.61700 Y139.38300 Z19.00000 E0.40692 F2400.00000
G1 X114.61700 Y151.71400 Z19.00000 E0.40692 F2400.00000
G1 X102.28600 Y151.71400 Z19.00000 E0.40692 F2400.00000
G1 X102.28600 Y149.00456 Z19.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 758
G0 X102.28600 Y151.71400 Z19.40000 F20000.00000
G0 X102.52900 Y100.52900 Z19.40000 F20000.00000
G0 X102.52900 Y100.52900 Z19.20000 F20000.00000
; Layers: 759
G0 X102.52900 Y100.52900 Z19.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.86000 Y100.52900 Z19.20000 E0.40692 F2400.00000
G1 X114.86000 Y112.86000 Z19.20000 E0.40692 F2400.00000
G1 X102.52900 Y112.86000 Z19.20000 E0.40692 F2400.00000
G1 X102.52900 Y100.52900 Z19.20000 E0.40692 F2400.00000
G1 X105.23845 Y100.52900 Z19.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 760
G0 X102.52900 Y100.52900 Z19.60000 F20000.00000
G0 X153.47099 Y100.52900 Z19.60000 F20000.00000
G0 X153.47099 Y100.52900 Z19.40000 F20000.00000
G0 X153.47099 Y100.52900 Z19.20000 F20000.00000
; Layers: 761
G0 X153.47099 Y100.52900 Z19.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.47099 Y112.86000 Z19.20000 E0.40692 F2400.00000
G1 X141.14000 Y112.86000 Z19.20000 E0.40692 F2400.00000
G1 X141.14000 Y100.52900 Z19.20000 E0.40692 F2400.00000
G1 X153.47099 Y100.52900 Z19.20000 E0.40692 F2400.00000
G1 X153.47099 Y103.23845 Z19.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 762
G0 X153.47099 Y100.52900 Z19.60000 F20000.00000
G0 X153.47099 Y151.47099 Z19.60000 F20000.00000
G0 X153.47099 Y151.47099 Z19.40000 F20000.00000
G0 X153.47099 Y151.47099 Z19.20000 F20000.00000
; Layers: 763
G0 X153.47099 Y151.47099 Z19.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.14000 Y151.47099 Z19.20000 E0.40692 F2400.00000
G1 X141.14000 Y139.14000 Z19.20000 E0.40692 F2400.00000
G1 X153.47099 Y139.14000 Z19.20000 E0.40692 F2400.00000
G1 X153.47099 Y151.47099 Z19.20000 E0.40692 F2400.00000
G1 X150.76155 Y151.47099 Z19.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 764
G0 X153.47099 Y151.47099 Z19.60000 F20000.00000
G0 X102.52900 Y151.47099 Z19.60000 F20000.00000
G0 X102.52900 Y151.47099 Z19.40000 F20000.00000
G0 X102.52900 Y151.47099 Z19.20000 F20000.00000
; Layers: 765
G0 X102.52900 Y151.47099 Z19.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.52900 Y139.14000 Z19.20000 E0.40692 F2400.00000
G1 X114.86000 Y139.14000 Z19.20000 E0.40692 F2400.00000
G1 X114.86000 Y151.47099 Z19.20000 E0.40692 F2400.00000
G1 X102.52900 Y151.47099 Z19.20000 E0.40692 F2400.00000
G1 X102.52900 Y148.76155 Z19.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 766
G0 X102.52900 Y151.47099 Z19.60000 F20000.00000
G0 X102.77200 Y100.77200 Z19.60000 F20000.00000
G0 X102.77200 Y100.77200 Z19.40000 F20000.00000
; Layers: 767
G0 X102.77200 Y100.77200 Z19.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.10300 Y100.77200 Z19.40000 E0.40692 F2400.00000
G1 X115.10300 Y113.10300 Z19.40000 E0.40692 F2400.00000
G1 X102.77200 Y113.10300 Z19.40000 E0.40692 F2400.00000
G1 X102.77200 Y100.77200 Z19.40000 E0.40692 F2400.00000
G1 X105.48145 Y100.77200 Z19.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 768
G0 X102.77200 Y100.77200 Z19.80000 F20000.00000
G0 X153.22800 Y100.77200 Z19.80000 F20000.00000
G0 X153.22800 Y100.77200 Z19.60000 F20000.00000
G0 X153.22800 Y100.77200 Z19.40000 F20000.00000
; Layers: 769
G0 X153.22800 Y100.77200 Z19.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.22800 Y113.10300 Z19.40000 E0.40692 F2400.00000
G1 X140.89700 Y113.10300 Z19.40000 E0.40692 F2400.00000
G1 X140.89700 Y100.77200 Z19.40000 E0.40692 F2400.00000
G1 X153.22800 Y100.77200 Z19.40000 E0.40692 F2400.00000
G1 X153.22800 Y103.48145 Z19.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 770
G0 X153.22800 Y100.77200 Z19.80000 F20000.00000
G0 X153.22800 Y151.22800 Z19.80000 F20000.00000
G0 X153.22800 Y151.22800 Z19.60000 F20000.00000
G0 X153.22800 Y151.22800 Z19.40000 F20000.00000
; Layers: 771
G0 X153.22800 Y151.22800 Z19.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.89700 Y151.22800 Z19.40000 E0.40692 F2400.00000
G1 X140.89700 Y138.89700 Z19.40000 E0.40692 F2400.00000
G1 X153.22800 Y138.89700 Z19.40000 E0.40692 F2400.00000
G1 X153.22800 Y151.22800 Z19.40000 E0.40692 F2400.00000
G1 X150.51855 Y151.22800 Z19.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 772
G0 X153.22800 Y151.22800 Z19.80000 F20000.00000
G0 X102.77200 Y151.22800 Z19.80000 F20000.00000
G0 X102.77200 Y151.22800 Z19.60000 F20000.00000
G0 X102.77200 Y151.22800 Z19.40000 F20000.00000
; Layers: 773
G0 X102.77200 Y151.22800 Z19.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.77200 Y138.89700 Z19.40000 E0.40692 F2400.00000
G1 X115.10300 Y138.89700 Z19.40000 E0.40692 F2400.00000
G1 X115.10300 Y151.22800 Z19.40000 E0.40692 F2400.00000
G1 X102.77200 Y151.22800 Z19.40000 E0.40692 F2400.00000
G1 X102.77200 Y148.51855 Z19.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 774
G0 X102.77200 Y151.22800 Z19.80000 F20000.00000
G0 X103.01500 Y101.01500 Z19.80000 F20000.00000
G0 X103.01500 Y101.01500 Z19.60000 F20000.00000
; Layers: 775
G0 X103.01500 Y101.01500 Z19.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.34600 Y101.01500 Z19.60000 E0.40692 F2400.00000
G1 X115.34600 Y113.34600 Z19.60000 E0.40692 F2400.00000
G1 X103.01500 Y113.34600 Z19.60000 E0.40692 F2400.00000
G1 X103.01500 Y101.01500 Z19.60000 E0.40692 F2400.00000
G1 X105.72445 Y101.01500 Z19.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 776
G0 X103.01500 Y101.01500 Z20.00000 F20000.00000
G0 X152.98500 Y101.01500 Z20.00000 F20000.00000
G0 X152.98500 Y101.01500 Z19.80000 F20000.00000
G0 X152.98500 Y101.01500 Z19.60000 F20000.00000
; Layers: 777
G0 X152.98500 Y101.01500 Z19.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.98500 Y113.34600 Z19.60000 E0.40692 F2400.00000
G1 X140.65401 Y113.34600 Z19.60000 E0.40692 F2400.00000
G1 X140.65401 Y101.01500 Z19.60000 E0.40692 F2400.00000
G1 X152.98500 Y101.01500 Z19.60000 E0.40692 F2400.00000
G1 X152.98500 Y103.72445 Z19.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 778
G0 X152.98500 Y101.01500 Z20.00000 F20000.00000
G0 X152.98500 Y150.98500 Z20.00000 F20000.00000
G0 X152.98500 Y150.98500 Z19.80000 F20000.00000
G0 X152.98500 Y150.98500 Z19.60000 F20000.00000
; Layers: 779
G0 X152.98500 Y150.98500 Z19.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.65401 Y150.98500 Z19.60000 E0.40692 F2400.00000
G1 X140.65401 Y138.65401 Z19.60000 E0.40692 F2400.00000
G1 X152.98500 Y138.65401 Z19.60000 E0.40692 F2400.00000
G1 X152.98500 Y150.98500 Z19.60000 E0.40692 F2400.00000
G1 X150.27555 Y150.98500 Z19.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 780
G0 X152.98500 Y150.98500 Z20.00000 F20000.00000
G0 X103.01500 Y150.98500 Z20.00000 F20000.00000
G0 X103.01500 Y150.98500 Z19.80000 F20000.00000
G0 X103.01500 Y150.98500 Z19.60000 F20000.00000
; Layers: 781
G0 X103.01500 Y150.98500 Z19.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.01500 Y138.65401 Z19.60000 E0.40692 F2400.00000
G1 X115.34600 Y138.65401 Z19.60000 E0.40692 F2400.00000
G1 X115.34600 Y150.98500 Z19.60000 E0.40692 F2400.00000
G1 X103.01500 Y150.98500 Z19.60000 E0.40692 F2400.00000
G1 X103.01500 Y148.27555 Z19.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 782
G0 X103.01500 Y150.98500 Z20.00000 F20000.00000
G0 X103.25800 Y101.25800 Z20.00000 F20000.00000
G0 X103.25800 Y101.25800 Z19.80000 F20000.00000
; Layers: 783
G0 X103.25800 Y101.25800 Z19.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.58900 Y101.25800 Z19.80000 E0.40692 F2400.00000
G1 X115.58900 Y113.58900 Z19.80000 E0.40692 F2400.00000
G1 X103.25800 Y113.58900 Z19.80000 E0.40692 F2400.00000
G1 X103.25800 Y101.25800 Z19.80000 E0.40692 F2400.00000
G1 X105.96745 Y101.25800 Z19.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 784
G0 X103.25800 Y101.25800 Z20.20000 F20000.00000
G0 X152.74200 Y101.25800 Z20.20000 F20000.00000
G0 X152.74200 Y101.25800 Z20.00000 F20000.00000
G0 X152.74200 Y101.25800 Z19.80000 F20000.00000
; Layers: 785
G0 X152.74200 Y101.25800 Z19.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.74200 Y113.58900 Z19.80000 E0.40692 F2400.00000
G1 X140.41100 Y113.58900 Z19.80000 E0.40692 F2400.00000
G1 X140.41100 Y101.25800 Z19.80000 E0.40692 F2400.00000
G1 X152.74200 Y101.25800 Z19.80000 E0.40692 F2400.00000
G1 X152.74200 Y103.96745 Z19.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 786
G0 X152.74200 Y101.25800 Z20.20000 F20000.00000
G0 X152.74200 Y150.74200 Z20.20000 F20000.00000
G0 X152.74200 Y150.74200 Z20.00000 F20000.00000
G0 X152.74200 Y150.74200 Z19.80000 F20000.00000
; Layers: 787
G0 X152.74200 Y150.74200 Z19.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.41100 Y150.74200 Z19.80000 E0.40692 F2400.00000
G1 X140.41100 Y138.41100 Z19.80000 E0.40692 F2400.00000
G1 X152.74200 Y138.41100 Z19.80000 E0.40692 F2400.00000
G1 X152.74200 Y150.74200 Z19.80000 E0.40692 F2400.00000
G1 X150.03256 Y150.74200 Z19.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 788
G0 X152.74200 Y150.74200 Z20.20000 F20000.00000
G0 X103.25800 Y150.74200 Z20.20000 F20000.00000
G0 X103.25800 Y150.74200 Z20.00000 F20000.00000
G0 X103.25800 Y150.74200 Z19.80000 F20000.00000
; Layers: 789
G0 X103.25800 Y150.74200 Z19.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.25800 Y138.41100 Z19.80000 E0.40692 F2400.00000
G1 X115.58900 Y138.41100 Z19.80000 E0.40692 F2400.00000
G1 X115.58900 Y150.74200 Z19.80000 E0.40692 F2400.00000
G1 X103.25800 Y150.74200 Z19.80000 E0.40692 F2400.00000
G1 X103.25800 Y148.03256 Z19.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 790
G0 X103.25800 Y150.74200 Z20.20000 F20000.00000
G0 X103.50100 Y101.50100 Z20.20000 F20000.00000
G0 X103.50100 Y101.50100 Z20.00000 F20000.00000
; Layers: 791
G0 X103.50100 Y101.50100 Z20.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.83200 Y101.50100 Z20.00000 E0.40692 F2400.00000
G1 X115.83200 Y113.83200 Z20.00000 E0.40692 F2400.00000
G1 X103.50100 Y113.83200 Z20.00000 E0.40692 F2400.00000
G1 X103.50100 Y101.50100 Z20.00000 E0.40692 F2400.00000
G1 X106.21045 Y101.50100 Z20.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 792
G0 X103.50100 Y101.50100 Z20.40000 F20000.00000
G0 X152.49899 Y101.50100 Z20.40000 F20000.00000
G0 X152.49899 Y101.50100 Z20.20000 F20000.00000
G0 X152.49899 Y101.50100 Z20.00000 F20000.00000
; Layers: 793
G0 X152.49899 Y101.50100 Z20.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.49899 Y113.83200 Z20.00000 E0.40692 F2400.00000
G1 X140.16800 Y113.83200 Z20.00000 E0.40692 F2400.00000
G1 X140.16800 Y101.50100 Z20.00000 E0.40692 F2400.00000
G1 X152.49899 Y101.50100 Z20.00000 E0.40692 F2400.00000
G1 X152.49899 Y104.21045 Z20.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 794
G0 X152.49899 Y101.50100 Z20.40000 F20000.00000
G0 X152.49899 Y150.49899 Z20.40000 F20000.00000
G0 X152.49899 Y150.49899 Z20.20000 F20000.00000
G0 X152.49899 Y150.49899 Z20.00000 F20000.00000
; Layers: 795
G0 X152.49899 Y150.49899 Z20.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.16800 Y150.49899 Z20.00000 E0.40692 F2400.00000
G1 X140.16800 Y138.16800 Z20.00000 E0.40692 F2400.00000
G1 X152.49899 Y138.16800 Z20.00000 E0.40692 F2400.00000
G1 X152.49899 Y150.49899 Z20.00000 E0.40692 F2400.00000
G1 X149.78955 Y150.49899 Z20.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 796
G0 X152.49899 Y150.49899 Z20.40000 F20000.00000
G0 X103.50100 Y150.49899 Z20.40000 F20000.00000
G0 X103.50100 Y150.49899 Z20.20000 F20000.00000
G0 X103.50100 Y150.49899 Z20.00000 F20000.00000
; Layers: 797
G0 X103.50100 Y150.49899 Z20.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.50100 Y138.16800 Z20.00000 E0.40692 F2400.00000
G1 X115.83200 Y138.16800 Z20.00000 E0.40692 F2400.00000
G1 X115.83200 Y150.49899 Z20.00000 E0.40692 F2400.00000
G1 X103.50100 Y150.49899 Z20.00000 E0.40692 F2400.00000
G1 X103.50100 Y147.78955 Z20.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 798
G0 X103.50100 Y150.49899 Z20.40000 F20000.00000
G0 X103.74400 Y101.74400 Z20.40000 F20000.00000
G0 X103.74400 Y101.74400 Z20.20000 F20000.00000
; Layers: 799
G0 X103.74400 Y101.74400 Z20.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.07500 Y101.74400 Z20.20000 E0.40692 F2400.00000
G1 X116.07500 Y114.07500 Z20.20000 E0.40692 F2400.00000
G1 X103.74400 Y114.07500 Z20.20000 E0.40692 F2400.00000
G1 X103.74400 Y101.74400 Z20.20000 E0.40692 F2400.00000
G1 X106.45345 Y101.74400 Z20.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 800
G0 X103.74400 Y101.74400 Z20.60000 F20000.00000
G0 X152.25600 Y101.74400 Z20.60000 F20000.00000
G0 X152.25600 Y101.74400 Z20.40000 F20000.00000
G0 X152.25600 Y101.74400 Z20.20000 F20000.00000
; Layers: 801
G0 X152.25600 Y101.74400 Z20.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.25600 Y114.07500 Z20.20000 E0.40692 F2400.00000
G1 X139.92500 Y114.07500 Z20.20000 E0.40692 F2400.00000
G1 X139.92500 Y101.74400 Z20.20000 E0.40692 F2400.00000
G1 X152.25600 Y101.74400 Z20.20000 E0.40692 F2400.00000
G1 X152.25600 Y104.45345 Z20.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 802
G0 X152.25600 Y101.74400 Z20.60000 F20000.00000
G0 X152.25600 Y150.25600 Z20.60000 F20000.00000
G0 X152.25600 Y150.25600 Z20.40000 F20000.00000
G0 X152.25600 Y150.25600 Z20.20000 F20000.00000
; Layers: 803
G0 X152.25600 Y150.25600 Z20.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.92500 Y150.25600 Z20.20000 E0.40692 F2400.00000
G1 X139.92500 Y137.92500 Z20.20000 E0.40692 F2400.00000
G1 X152.25600 Y137.92500 Z20.20000 E0.40692 F2400.00000
G1 X152.25600 Y150.25600 Z20.20000 E0.40692 F2400.00000
G1 X149.54655 Y150.25600 Z20.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 804
G0 X152.25600 Y150.25600 Z20.60000 F20000.00000
G0 X103.74400 Y150.25600 Z20.60000 F20000.00000
G0 X103.74400 Y150.25600 Z20.40000 F20000.00000
G0 X103.74400 Y150.25600 Z20.20000 F20000.00000
; Layers: 805
G0 X103.74400 Y150.25600 Z20.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.74400 Y137.92500 Z20.20000 E0.40692 F2400.00000
G1 X116.07500 Y137.92500 Z20.20000 E0.40692 F2400.00000
G1 X116.07500 Y150.25600 Z20.20000 E0.40692 F2400.00000
G1 X103.74400 Y150.25600 Z20.20000 E0.40692 F2400.00000
G1 X103.74400 Y147.54655 Z20.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 806
G0 X103.74400 Y150.25600 Z20.60000 F20000.00000
G0 X103.98700 Y101.98700 Z20.60000 F20000.00000
G0 X103.98700 Y101.98700 Z20.40000 F20000.00000
; Layers: 807
G0 X103.98700 Y101.98700 Z20.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.31800 Y101.98700 Z20.40000 E0.40692 F2400.00000
G1 X116.31800 Y114.31800 Z20.40000 E0.40692 F2400.00000
G1 X103.98700 Y114.31800 Z20.40000 E0.40692 F2400.00000
G1 X103.98700 Y101.98700 Z20.40000 E0.40692 F2400.00000
G1 X106.69645 Y101.98700 Z20.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 808
G0 X103.98700 Y101.98700 Z20.80000 F20000.00000
G0 X152.01300 Y101.98700 Z20.80000 F20000.00000
G0 X152.01300 Y101.98700 Z20.60000 F20000.00000
G0 X152.01300 Y101.98700 Z20.40000 F20000.00000
; Layers: 809
G0 X152.01300 Y101.98700 Z20.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.01300 Y114.31800 Z20.40000 E0.40692 F2400.00000
G1 X139.68201 Y114.31800 Z20.40000 E0.40692 F2400.00000
G1 X139.68201 Y101.98700 Z20.40000 E0.40692 F2400.00000
G1 X152.01300 Y101.98700 Z20.40000 E0.40692 F2400.00000
G1 X152.01300 Y104.69645 Z20.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 810
G0 X152.01300 Y101.98700 Z20.80000 F20000.00000
G0 X152.01300 Y150.01300 Z20.80000 F20000.00000
G0 X152.01300 Y150.01300 Z20.60000 F20000.00000
G0 X152.01300 Y150.01300 Z20.40000 F20000.00000
; Layers: 811
G0 X152.01300 Y150.01300 Z20.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.68201 Y150.01300 Z20.40000 E0.40692 F2400.00000
G1 X139.68201 Y137.68201 Z20.40000 E0.40692 F2400.00000
G1 X152.01300 Y137.68201 Z20.40000 E0.40692 F2400.00000
G1 X152.01300 Y150.01300 Z20.40000 E0.40692 F2400.00000
G1 X149.30355 Y150.01300 Z20.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 812
G0 X152.01300 Y150.01300 Z20.80000 F20000.00000
G0 X103.98700 Y150.01300 Z20.80000 F20000.00000
G0 X103.98700 Y150.01300 Z20.60000 F20000.00000
G0 X103.98700 Y150.01300 Z20.40000 F20000.00000
; Layers: 813
G0 X103.98700 Y150.01300 Z20.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.98700 Y137.68201 Z20.40000 E0.40692 F2400.00000
G1 X116.31800 Y137.68201 Z20.40000 E0.40692 F2400.00000
G1 X116.31800 Y150.01300 Z20.40000 E0.40692 F2400.00000
G1 X103.98700 Y150.01300 Z20.40000 E0.40692 F2400.00000
G1 X103.98700 Y147.30355 Z20.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 814
G0 X103.98700 Y150.01300 Z20.80000 F20000.00000
G0 X104.23000 Y102.23000 Z20.80000 F20000.00000
G0 X104.23000 Y102.23000 Z20.60000 F20000.00000
; Layers: 815
G0 X104.23000 Y102.23000 Z20.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.56100 Y102.23000 Z20.60000 E0.40692 F2400.00000
G1 X116.56100 Y114.56100 Z20.60000 E0.40692 F2400.00000
G1 X104.23000 Y114.56100 Z20.60000 E0.40692 F2400.00000
G1 X104.23000 Y102.23000 Z20.60000 E0.40692 F2400.00000
G1 X106.93945 Y102.23000 Z20.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 816
G0 X104.23000 Y102.23000 Z21.00000 F20000.00000
G0 X151.77000 Y102.23000 Z21.00000 F20000.00000
G0 X151.77000 Y102.23000 Z20.80000 F20000.00000
G0 X151.77000 Y102.23000 Z20.60000 F20000.00000
; Layers: 817
G0 X151.77000 Y102.23000 Z20.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.77000 Y114.56100 Z20.60000 E0.40692 F2400.00000
G1 X139.43900 Y114.56100 Z20.60000 E0.40692 F2400.00000
G1 X139.43900 Y102.23000 Z20.60000 E0.40692 F2400.00000
G1 X151.77000 Y102.23000 Z20.60000 E0.40692 F2400.00000
G1 X151.77000 Y104.93945 Z20.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 818
G0 X151.77000 Y102.23000 Z21.00000 F20000.00000
G0 X151.77000 Y149.77000 Z21.00000 F20000.00000
G0 X151.77000 Y149.77000 Z20.80000 F20000.00000
G0 X151.77000 Y149.77000 Z20.60000 F20000.00000
; Layers: 819
G0 X151.77000 Y149.77000 Z20.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.43900 Y149.77000 Z20.60000 E0.40692 F2400.00000
G1 X139.43900 Y137.43900 Z20.60000 E0.40692 F2400.00000
G1 X151.77000 Y137.43900 Z20.60000 E0.40692 F2400.00000
G1 X151.77000 Y149.77000 Z20.60000 E0.40692 F2400.00000
G1 X149.06056 Y149.77000 Z20.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 820
G0 X151.77000 Y149.77000 Z21.00000 F20000.00000
G0 X104.23000 Y149.77000 Z21.00000 F20000.00000
G0 X104.23000 Y149.77000 Z20.80000 F20000.00000
G0 X104.23000 Y149.77000 Z20.60000 F20000.00000
; Layers: 821
G0 X104.23000 Y149.77000 Z20.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.23000 Y137.43900 Z20.60000 E0.40692 F2400.00000
G1 X116.56100 Y137.43900 Z20.60000 E0.40692 F2400.00000
G1 X116.56100 Y149.77000 Z20.60000 E0.40692 F2400.00000
G1 X104.23000 Y149.77000 Z20.60000 E0.40692 F2400.00000
G1 X104.23000 Y147.06056 Z20.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 822
G0 X104.23000 Y149.77000 Z21.00000 F20000.00000
G0 X104.47300 Y102.47300 Z21.00000 F20000.00000
G0 X104.47300 Y102.47300 Z20.80000 F20000.00000
; Layers: 823
G0 X104.47300 Y102.47300 Z20.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.80400 Y102.47300 Z20.80000 E0.40692 F2400.00000
G1 X116.80400 Y114.80400 Z20.80000 E0.40692 F2400.00000
G1 X104.47300 Y114.80400 Z20.80000 E0.40692 F2400.00000
G1 X104.47300 Y102.47300 Z20.80000 E0.40692 F2400.00000
G1 X107.18245 Y102.47300 Z20.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 824
G0 X104.47300 Y102.47300 Z21.20000 F20000.00000
G0 X151.52699 Y102.47300 Z21.20000 F20000.00000
G0 X151.52699 Y102.47300 Z21.00000 F20000.00000
G0 X151.52699 Y102.47300 Z20.80000 F20000.00000
; Layers: 825
G0 X151.52699 Y102.47300 Z20.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.52699 Y114.80400 Z20.80000 E0.40692 F2400.00000
G1 X139.19600 Y114.80400 Z20.80000 E0.40692 F2400.00000
G1 X139.19600 Y102.47300 Z20.80000 E0.40692 F2400.00000
G1 X151.52699 Y102.47300 Z20.80000 E0.40692 F2400.00000
G1 X151.52699 Y105.18245 Z20.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 826
G0 X151.52699 Y102.47300 Z21.20000 F20000.00000
G0 X151.52699 Y149.52699 Z21.20000 F20000.00000
G0 X151.52699 Y149.52699 Z21.00000 F20000.00000
G0 X151.52699 Y149.52699 Z20.80000 F20000.00000
; Layers: 827
G0 X151.52699 Y149.52699 Z20.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.19600 Y149.52699 Z20.80000 E0.40692 F2400.00000
G1 X139.19600 Y137.19600 Z20.80000 E0.40692 F2400.00000
G1 X151.52699 Y137.19600 Z20.80000 E0.40692 F2400.00000
G1 X151.52699 Y149.52699 Z20.80000 E0.40692 F2400.00000
G1 X148.81755 Y149.52699 Z20.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 828
G0 X151.52699 Y149.52699 Z21.20000 F20000.00000
G0 X104.47300 Y149.52699 Z21.20000 F20000.00000
G0 X104.47300 Y149.52699 Z21.00000 F20000.00000
G0 X104.47300 Y149.52699 Z20.80000 F20000.00000
; Layers: 829
G0 X104.47300 Y149.52699 Z20.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.47300 Y137.19600 Z20.80000 E0.40692 F2400.00000
G1 X116.80400 Y137.19600 Z20.80000 E0.40692 F2400.00000
G1 X116.80400 Y149.52699 Z20.80000 E0.40692 F2400.00000
G1 X104.47300 Y149.52699 Z20.80000 E0.40692 F2400.00000
G1 X104.47300 Y146.81755 Z20.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 830
G0 X104.47300 Y149.52699 Z21.20000 F20000.00000
G0 X104.71600 Y102.71600 Z21.20000 F20000.00000
G0 X104.71600 Y102.71600 Z21.00000 F20000.00000
; Layers: 831
G0 X104.71600 Y102.71600 Z21.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.04700 Y102.71600 Z21.00000 E0.40692 F2400.00000
G1 X117.04700 Y115.04700 Z21.00000 E0.40692 F2400.00000
G1 X104.71600 Y115.04700 Z21.00000 E0.40692 F2400.00000
G1 X104.71600 Y102.71600 Z21.00000 E0.40692 F2400.00000
G1 X107.42545 Y102.71600 Z21.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 832
G0 X104.71600 Y102.71600 Z21.40000 F20000.00000
G0 X151.28400 Y102.71600 Z21.40000 F20000.00000
G0 X151.28400 Y102.71600 Z21.20000 F20000.00000
G0 X151.28400 Y102.71600 Z21.00000 F20000.00000
; Layers: 833
G0 X151.28400 Y102.71600 Z21.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.28400 Y115.04700 Z21.00000 E0.40692 F2400.00000
G1 X138.95300 Y115.04700 Z21.00000 E0.40692 F2400.00000
G1 X138.95300 Y102.71600 Z21.00000 E0.40692 F2400.00000
G1 X151.28400 Y102.71600 Z21.00000 E0.40692 F2400.00000
G1 X151.28400 Y105.42545 Z21.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 834
G0 X151.28400 Y102.71600 Z21.40000 F20000.00000
G0 X151.28400 Y149.28400 Z21.40000 F20000.00000
G0 X151.28400 Y149.28400 Z21.20000 F20000.00000
G0 X151.28400 Y149.28400 Z21.00000 F20000.00000
; Layers: 835
G0 X151.28400 Y149.28400 Z21.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.95300 Y149.28400 Z21.00000 E0.40692 F2400.00000
G1 X138.95300 Y136.95300 Z21.00000 E0.40692 F2400.00000
G1 X151.28400 Y136.95300 Z21.00000 E0.40692 F2400.00000
G1 X151.28400 Y149.28400 Z21.00000 E0.40692 F2400.00000
G1 X148.57455 Y149.28400 Z21.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 836
G0 X151.28400 Y149.28400 Z21.40000 F20000.00000
G0 X104.71600 Y149.28400 Z21.40000 F20000.00000
G0 X104.71600 Y149.28400 Z21.20000 F20000.00000
G0 X104.71600 Y149.28400 Z21.00000 F20000.00000
; Layers: 837
G0 X104.71600 Y149.28400 Z21.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.71600 Y136.95300 Z21.00000 E0.40692 F2400.00000
G1 X117.04700 Y136.95300 Z21.00000 E0.40692 F2400.00000
G1 X117.04700 Y149.28400 Z21.00000 E0.40692 F2400.00000
G1 X104.71600 Y149.28400 Z21.00000 E0.40692 F2400.00000
G1 X104.71600 Y146.57455 Z21.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 838
G0 X104.71600 Y149.28400 Z21.40000 F20000.00000
G0 X104.95900 Y102.95900 Z21.40000 F20000.00000
G0 X104.95900 Y102.95900 Z21.20000 F20000.00000
; Layers: 839
G0 X104.95900 Y102.95900 Z21.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.29000 Y102.95900 Z21.20000 E0.40692 F2400.00000
G1 X117.29000 Y115.29000 Z21.20000 E0.40692 F2400.00000
G1 X104.95900 Y115.29000 Z21.20000 E0.40692 F2400.00000
G1 X104.95900 Y102.95900 Z21.20000 E0.40692 F2400.00000
G1 X107.66845 Y102.95900 Z21.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 840
G0 X104.95900 Y102.95900 Z21.60000 F20000.00000
G0 X151.04100 Y102.95900 Z21.60000 F20000.00000
G0 X151.04100 Y102.95900 Z21.40000 F20000.00000
G0 X151.04100 Y102.95900 Z21.20000 F20000.00000
; Layers: 841
G0 X151.04100 Y102.95900 Z21.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.04100 Y115.29000 Z21.20000 E0.40692 F2400.00000
G1 X138.71001 Y115.29000 Z21.20000 E0.40692 F2400.00000
G1 X138.71001 Y102.95900 Z21.20000 E0.40692 F2400.00000
G1 X151.04100 Y102.95900 Z21.20000 E0.40692 F2400.00000
G1 X151.04100 Y105.66845 Z21.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 842
G0 X151.04100 Y102.95900 Z21.60000 F20000.00000
G0 X151.04100 Y149.04100 Z21.60000 F20000.00000
G0 X151.04100 Y149.04100 Z21.40000 F20000.00000
G0 X151.04100 Y149.04100 Z21.20000 F20000.00000
; Layers: 843
G0 X151.04100 Y149.04100 Z21.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.71001 Y149.04100 Z21.20000 E0.40692 F2400.00000
G1 X138.71001 Y136.71001 Z21.20000 E0.40692 F2400.00000
G1 X151.04100 Y136.71001 Z21.20000 E0.40692 F2400.00000
G1 X151.04100 Y149.04100 Z21.20000 E0.40692 F2400.00000
G1 X148.33155 Y149.04100 Z21.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 844
G0 X151.04100 Y149.04100 Z21.60000 F20000.00000
G0 X104.95900 Y149.04100 Z21.60000 F20000.00000
G0 X104.95900 Y149.04100 Z21.40000 F20000.00000
G0 X104.95900 Y149.04100 Z21.20000 F20000.00000
; Layers: 845
G0 X104.95900 Y149.04100 Z21.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.95900 Y136.71001 Z21.20000 E0.40692 F2400.00000
G1 X117.29000 Y136.71001 Z21.20000 E0.40692 F2400.00000
G1 X117.29000 Y149.04100 Z21.20000 E0.40692 F2400.00000
G1 X104.95900 Y149.04100 Z21.20000 E0.40692 F2400.00000
G1 X104.95900 Y146.33155 Z21.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 846
G0 X104.95900 Y149.04100 Z21.60000 F20000.00000
G0 X105.20200 Y103.20200 Z21.60000 F20000.00000
G0 X105.20200 Y103.20200 Z21.40000 F20000.00000
; Layers: 847
G0 X105.20200 Y103.20200 Z21.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.53300 Y103.20200 Z21.40000 E0.40692 F2400.00000
G1 X117.53300 Y115.53300 Z21.40000 E0.40692 F2400.00000
G1 X105.20200 Y115.53300 Z21.40000 E0.40692 F2400.00000
G1 X105.20200 Y103.20200 Z21.40000 E0.40692 F2400.00000
G1 X107.91145 Y103.20200 Z21.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 848
G0 X105.20200 Y103.20200 Z21.80000 F20000.00000
G0 X150.79800 Y103.20200 Z21.80000 F20000.00000
G0 X150.79800 Y103.20200 Z21.60000 F20000.00000
G0 X150.79800 Y103.20200 Z21.40000 F20000.00000
; Layers: 849
G0 X150.79800 Y103.20200 Z21.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.79800 Y115.53300 Z21.40000 E0.40692 F2400.00000
G1 X138.46700 Y115.53300 Z21.40000 E0.40692 F2400.00000
G1 X138.46700 Y103.20200 Z21.40000 E0.40692 F2400.00000
G1 X150.79800 Y103.20200 Z21.40000 E0.40692 F2400.00000
G1 X150.79800 Y105.91145 Z21.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 850
G0 X150.79800 Y103.20200 Z21.80000 F20000.00000
G0 X150.79800 Y148.79800 Z21.80000 F20000.00000
G0 X150.79800 Y148.79800 Z21.60000 F20000.00000
G0 X150.79800 Y148.79800 Z21.40000 F20000.00000
; Layers: 851
G0 X150.79800 Y148.79800 Z21.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.46700 Y148.79800 Z21.40000 E0.40692 F2400.00000
G1 X138.46700 Y136.46700 Z21.40000 E0.40692 F2400.00000
G1 X150.79800 Y136.46700 Z21.40000 E0.40692 F2400.00000
G1 X150.79800 Y148.79800 Z21.40000 E0.40692 F2400.00000
G1 X148.08856 Y148.79800 Z21.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 852
G0 X150.79800 Y148.79800 Z21.80000 F20000.00000
G0 X105.20200 Y148.79800 Z21.80000 F20000.00000
G0 X105.20200 Y148.79800 Z21.60000 F20000.00000
G0 X105.20200 Y148.79800 Z21.40000 F20000.00000
; Layers: 853
G0 X105.20200 Y148.79800 Z21.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.20200 Y136.46700 Z21.40000 E0.40692 F2400.00000
G1 X117.53300 Y136.46700 Z21.40000 E0.40692 F2400.00000
G1 X117.53300 Y148.79800 Z21.40000 E0.40692 F2400.00000
G1 X105.20200 Y148.79800 Z21.40000 E0.40692 F2400.00000
G1 X105.20200 Y146.08856 Z21.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 854
G0 X105.20200 Y148.79800 Z21.80000 F20000.00000
G0 X105.44500 Y103.44500 Z21.80000 F20000.00000
G0 X105.44500 Y103.44500 Z21.60000 F20000.00000
; Layers: 855
G0 X105.44500 Y103.44500 Z21.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.77600 Y103.44500 Z21.60000 E0.40692 F2400.00000
G1 X117.77600 Y115.77600 Z21.60000 E0.40692 F2400.00000
G1 X105.44500 Y115.77600 Z21.60000 E0.40692 F2400.00000
G1 X105.44500 Y103.44500 Z21.60000 E0.40692 F2400.00000
G1 X108.15445 Y103.44500 Z21.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 856
G0 X105.44500 Y103.44500 Z22.00000 F20000.00000
G0 X150.55499 Y103.44500 Z22.00000 F20000.00000
G0 X150.55499 Y103.44500 Z21.80000 F20000.00000
G0 X150.55499 Y103.44500 Z21.60000 F20000.00000
; Layers: 857
G0 X150.55499 Y103.44500 Z21.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.55499 Y115.77600 Z21.60000 E0.40692 F2400.00000
G1 X138.22400 Y115.77600 Z21.60000 E0.40692 F2400.00000
G1 X138.22400 Y103.44500 Z21.60000 E0.40692 F2400.00000
G1 X150.55499 Y103.44500 Z21.60000 E0.40692 F2400.00000
G1 X150.55499 Y106.15445 Z21.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 858
G0 X150.55499 Y103.44500 Z22.00000 F20000.00000
G0 X150.55499 Y148.55499 Z22.00000 F20000.00000
G0 X150.55499 Y148.55499 Z21.80000 F20000.00000
G0 X150.55499 Y148.55499 Z21.60000 F20000.00000
; Layers: 859
G0 X150.55499 Y148.55499 Z21.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.22400 Y148.55499 Z21.60000 E0.40692 F2400.00000
G1 X138.22400 Y136.22400 Z21.60000 E0.40692 F2400.00000
G1 X150.55499 Y136.22400 Z21.60000 E0.40692 F2400.00000
G1 X150.55499 Y148.55499 Z21.60000 E0.40692 F2400.00000
G1 X147.84555 Y148.55499 Z21.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 860
G0 X150.55499 Y148.55499 Z22.00000 F20000.00000
G0 X105.44500 Y148.55499 Z22.00000 F20000.00000
G0 X105.44500 Y148.55499 Z21.80000 F20000.00000
G0 X105.44500 Y148.55499 Z21.60000 F20000.00000
; Layers: 861
G0 X105.44500 Y148.55499 Z21.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.44500 Y136.22400 Z21.60000 E0.40692 F2400.00000
G1 X117.77600 Y136.22400 Z21.60000 E0.40692 F2400.00000
G1 X117.77600 Y148.55499 Z21.60000 E0.40692 F2400.00000
G1 X105.44500 Y148.55499 Z21.60000 E0.40692 F2400.00000
G1 X105.68800 Y148.31200 Z21.60000 E0.01056 F2400.00000
; Layers: 862
G0 X105.68800 Y148.31200 Z21.80000 F2400.00000
G1 X105.68800 Y135.98100 Z21.80000 E0.40692 F2400.00000
G1 X118.01900 Y135.98100 Z21.80000 E0.40692 F2400.00000
G1 X118.01900 Y148.31200 Z21.80000 E0.40692 F2400.00000
G1 X105.68800 Y148.31200 Z21.80000 E0.40692 F2400.00000
G1 X105.68800 Y145.60255 Z21.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 863
G0 X105.68800 Y148.31200 Z22.20000 F20000.00000
G0 X150.31200 Y148.31200 Z22.20000 F20000.00000
G0 X150.31200 Y148.31200 Z22.00000 F20000.00000
G0 X150.31200 Y148.31200 Z21.80000 F20000.00000
; Layers: 864
G0 X150.31200 Y148.31200 Z21.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.98100 Y148.31200 Z21.80000 E0.40692 F2400.00000
G1 X137.98100 Y135.98100 Z21.80000 E0.40692 F2400.00000
G1 X150.31200 Y135.98100 Z21.80000 E0.40692 F2400.00000
G1 X150.31200 Y148.31200 Z21.80000 E0.40692 F2400.00000
G1 X147.60255 Y148.31200 Z21.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 865
G0 X150.31200 Y148.31200 Z22.20000 F20000.00000
G0 X150.31200 Y103.68800 Z22.20000 F20000.00000
G0 X150.31200 Y103.68800 Z22.00000 F20000.00000
G0 X150.31200 Y103.68800 Z21.80000 F20000.00000
; Layers: 866
G0 X150.31200 Y103.68800 Z21.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.31200 Y116.01900 Z21.80000 E0.40692 F2400.00000
G1 X137.98100 Y116.01900 Z21.80000 E0.40692 F2400.00000
G1 X137.98100 Y103.68800 Z21.80000 E0.40692 F2400.00000
G1 X150.31200 Y103.68800 Z21.80000 E0.40692 F2400.00000
G1 X150.31200 Y106.39745 Z21.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 867
G0 X150.31200 Y103.68800 Z22.20000 F20000.00000
G0 X105.68800 Y103.68800 Z22.20000 F20000.00000
G0 X105.68800 Y103.68800 Z22.00000 F20000.00000
G0 X105.68800 Y103.68800 Z21.80000 F20000.00000
; Layers: 868
G0 X105.68800 Y103.68800 Z21.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.01900 Y103.68800 Z21.80000 E0.40692 F2400.00000
G1 X118.01900 Y116.01900 Z21.80000 E0.40692 F2400.00000
G1 X105.68800 Y116.01900 Z21.80000 E0.40692 F2400.00000
G1 X105.68800 Y103.68800 Z21.80000 E0.40692 F2400.00000
G1 X108.39745 Y103.68800 Z21.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 869
G0 X105.68800 Y103.68800 Z22.20000 F20000.00000
G0 X105.93000 Y148.07001 Z22.20000 F20000.00000
G0 X105.93000 Y148.07001 Z22.00000 F20000.00000
; Layers: 870
G0 X105.93000 Y148.07001 Z22.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.93000 Y135.73900 Z22.00000 E0.40692 F2400.00000
G1 X118.26200 Y135.73900 Z22.00000 E0.40696 F2400.00000
G1 X118.26200 Y148.07001 Z22.00000 E0.40692 F2400.00000
G1 X105.93000 Y148.07001 Z22.00000 E0.40696 F2400.00000
G1 X105.93000 Y145.36056 Z22.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 871
G0 X105.93000 Y148.07001 Z22.40000 F20000.00000
G0 X150.07001 Y148.07001 Z22.40000 F20000.00000
G0 X150.07001 Y148.07001 Z22.20000 F20000.00000
G0 X150.07001 Y148.07001 Z22.00000 F20000.00000
; Layers: 872
G0 X150.07001 Y148.07001 Z22.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.73900 Y148.07001 Z22.00000 E0.40692 F2400.00000
G1 X137.73900 Y135.73900 Z22.00000 E0.40692 F2400.00000
G1 X150.07001 Y135.73900 Z22.00000 E0.40692 F2400.00000
G1 X150.07001 Y148.07001 Z22.00000 E0.40692 F2400.00000
G1 X147.36056 Y148.07001 Z22.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 873
G0 X150.07001 Y148.07001 Z22.40000 F20000.00000
G0 X150.07001 Y103.93000 Z22.40000 F20000.00000
G0 X150.07001 Y103.93000 Z22.20000 F20000.00000
G0 X150.07001 Y103.93000 Z22.00000 F20000.00000
; Layers: 874
G0 X150.07001 Y103.93000 Z22.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.07001 Y116.26200 Z22.00000 E0.40696 F2400.00000
G1 X137.73900 Y116.26200 Z22.00000 E0.40692 F2400.00000
G1 X137.73900 Y103.93000 Z22.00000 E0.40696 F2400.00000
G1 X150.07001 Y103.93000 Z22.00000 E0.40692 F2400.00000
G1 X150.07001 Y106.63945 Z22.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 875
G0 X150.07001 Y103.93000 Z22.40000 F20000.00000
G0 X105.93000 Y103.93000 Z22.40000 F20000.00000
G0 X105.93000 Y103.93000 Z22.20000 F20000.00000
G0 X105.93000 Y103.93000 Z22.00000 F20000.00000
; Layers: 876
G0 X105.93000 Y103.93000 Z22.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.26200 Y103.93000 Z22.00000 E0.40696 F2400.00000
G1 X118.26200 Y116.26200 Z22.00000 E0.40696 F2400.00000
G1 X105.93000 Y116.26200 Z22.00000 E0.40696 F2400.00000
G1 X105.93000 Y103.93000 Z22.00000 E0.40696 F2400.00000
G1 X108.63945 Y103.93000 Z22.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 877
G0 X105.93000 Y103.93000 Z22.40000 F20000.00000
G0 X106.17300 Y147.82700 Z22.40000 F20000.00000
G0 X106.17300 Y147.82700 Z22.20000 F20000.00000
; Layers: 878
G0 X106.17300 Y147.82700 Z22.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.17300 Y135.49600 Z22.20000 E0.40692 F2400.00000
G1 X118.50500 Y135.49600 Z22.20000 E0.40696 F2400.00000
G1 X118.50500 Y147.82700 Z22.20000 E0.40692 F2400.00000
G1 X106.17300 Y147.82700 Z22.20000 E0.40696 F2400.00000
G1 X106.17300 Y145.11755 Z22.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 879
G0 X106.17300 Y147.82700 Z22.60000 F20000.00000
G0 X149.82700 Y147.82700 Z22.60000 F20000.00000
G0 X149.82700 Y147.82700 Z22.40000 F20000.00000
G0 X149.82700 Y147.82700 Z22.20000 F20000.00000
; Layers: 880
G0 X149.82700 Y147.82700 Z22.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.49600 Y147.82700 Z22.20000 E0.40692 F2400.00000
G1 X137.49600 Y135.49600 Z22.20000 E0.40692 F2400.00000
G1 X149.82700 Y135.49600 Z22.20000 E0.40692 F2400.00000
G1 X149.82700 Y147.82700 Z22.20000 E0.40692 F2400.00000
G1 X147.11755 Y147.82700 Z22.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 881
G0 X149.82700 Y147.82700 Z22.60000 F20000.00000
G0 X149.82700 Y104.17300 Z22.60000 F20000.00000
G0 X149.82700 Y104.17300 Z22.40000 F20000.00000
G0 X149.82700 Y104.17300 Z22.20000 F20000.00000
; Layers: 882
G0 X149.82700 Y104.17300 Z22.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.82700 Y116.50500 Z22.20000 E0.40696 F2400.00000
G1 X137.49600 Y116.50500 Z22.20000 E0.40692 F2400.00000
G1 X137.49600 Y104.17300 Z22.20000 E0.40696 F2400.00000
G1 X149.82700 Y104.17300 Z22.20000 E0.40692 F2400.00000
G1 X149.82700 Y106.88244 Z22.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 883
G0 X149.82700 Y104.17300 Z22.60000 F20000.00000
G0 X106.17300 Y104.17300 Z22.60000 F20000.00000
G0 X106.17300 Y104.17300 Z22.40000 F20000.00000
G0 X106.17300 Y104.17300 Z22.20000 F20000.00000
; Layers: 884
G0 X106.17300 Y104.17300 Z22.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.50500 Y104.17300 Z22.20000 E0.40696 F2400.00000
G1 X118.50500 Y116.50500 Z22.20000 E0.40696 F2400.00000
G1 X106.17300 Y116.50500 Z22.20000 E0.40696 F2400.00000
G1 X106.17300 Y104.17300 Z22.20000 E0.40696 F2400.00000
G1 X108.88244 Y104.17300 Z22.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 885
G0 X106.17300 Y104.17300 Z22.60000 F20000.00000
G0 X106.41600 Y147.58400 Z22.60000 F20000.00000
G0 X106.41600 Y147.58400 Z22.40000 F20000.00000
; Layers: 886
G0 X106.41600 Y147.58400 Z22.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.41600 Y135.25301 Z22.40000 E0.40692 F2400.00000
G1 X118.74700 Y135.25301 Z22.40000 E0.40692 F2400.00000
G1 X118.74700 Y147.58400 Z22.40000 E0.40692 F2400.00000
G1 X106.41600 Y147.58400 Z22.40000 E0.40692 F2400.00000
G1 X106.41600 Y144.87455 Z22.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 887
G0 X106.41600 Y147.58400 Z22.80000 F20000.00000
G0 X149.58400 Y147.58400 Z22.80000 F20000.00000
G0 X149.58400 Y147.58400 Z22.60000 F20000.00000
G0 X149.58400 Y147.58400 Z22.40000 F20000.00000
; Layers: 888
G0 X149.58400 Y147.58400 Z22.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.25301 Y147.58400 Z22.40000 E0.40692 F2400.00000
G1 X137.25301 Y135.25301 Z22.40000 E0.40692 F2400.00000
G1 X149.58400 Y135.25301 Z22.40000 E0.40692 F2400.00000
G1 X149.58400 Y147.58400 Z22.40000 E0.40692 F2400.00000
G1 X146.87455 Y147.58400 Z22.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 889
G0 X149.58400 Y147.58400 Z22.80000 F20000.00000
G0 X149.58400 Y104.41600 Z22.80000 F20000.00000
G0 X149.58400 Y104.41600 Z22.60000 F20000.00000
G0 X149.58400 Y104.41600 Z22.40000 F20000.00000
; Layers: 890
G0 X149.58400 Y104.41600 Z22.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.58400 Y116.74700 Z22.40000 E0.40692 F2400.00000
G1 X137.25301 Y116.74700 Z22.40000 E0.40692 F2400.00000
G1 X137.25301 Y104.41600 Z22.40000 E0.40692 F2400.00000
G1 X149.58400 Y104.41600 Z22.40000 E0.40692 F2400.00000
G1 X149.58400 Y107.12545 Z22.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 891
G0 X149.58400 Y104.41600 Z22.80000 F20000.00000
G0 X106.41600 Y104.41600 Z22.80000 F20000.00000
G0 X106.41600 Y104.41600 Z22.60000 F20000.00000
G0 X106.41600 Y104.41600 Z22.40000 F20000.00000
; Layers: 892
G0 X106.41600 Y104.41600 Z22.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.74700 Y104.41600 Z22.40000 E0.40692 F2400.00000
G1 X118.74700 Y116.74700 Z22.40000 E0.40692 F2400.00000
G1 X106.41600 Y116.74700 Z22.40000 E0.40692 F2400.00000
G1 X106.41600 Y104.41600 Z22.40000 E0.40692 F2400.00000
G1 X109.12545 Y104.41600 Z22.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 893
G0 X106.41600 Y104.41600 Z22.80000 F20000.00000
G0 X106.65900 Y147.34100 Z22.80000 F20000.00000
G0 X106.65900 Y147.34100 Z22.60000 F20000.00000
; Layers: 894
G0 X106.65900 Y147.34100 Z22.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.65900 Y135.00999 Z22.60000 E0.40692 F2400.00000
G1 X118.99000 Y135.00999 Z22.60000 E0.40692 F2400.00000
G1 X118.99000 Y147.34100 Z22.60000 E0.40692 F2400.00000
G1 X106.65900 Y147.34100 Z22.60000 E0.40692 F2400.00000
G1 X106.65900 Y144.63156 Z22.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 895
G0 X106.65900 Y147.34100 Z23.00000 F20000.00000
G0 X149.34100 Y147.34100 Z23.00000 F20000.00000
G0 X149.34100 Y147.34100 Z22.80000 F20000.00000
G0 X149.34100 Y147.34100 Z22.60000 F20000.00000
; Layers: 896
G0 X149.34100 Y147.34100 Z22.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.00999 Y147.34100 Z22.60000 E0.40692 F2400.00000
G1 X137.00999 Y135.00999 Z22.60000 E0.40692 F2400.00000
G1 X149.34100 Y135.00999 Z22.60000 E0.40692 F2400.00000
G1 X149.34100 Y147.34100 Z22.60000 E0.40692 F2400.00000
G1 X146.63156 Y147.34100 Z22.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 897
G0 X149.34100 Y147.34100 Z23.00000 F20000.00000
G0 X149.34100 Y104.65900 Z23.00000 F20000.00000
G0 X149.34100 Y104.65900 Z22.80000 F20000.00000
G0 X149.34100 Y104.65900 Z22.60000 F20000.00000
; Layers: 898
G0 X149.34100 Y104.65900 Z22.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.34100 Y116.99000 Z22.60000 E0.40692 F2400.00000
G1 X137.00999 Y116.99000 Z22.60000 E0.40692 F2400.00000
G1 X137.00999 Y104.65900 Z22.60000 E0.40692 F2400.00000
G1 X149.34100 Y104.65900 Z22.60000 E0.40692 F2400.00000
G1 X149.34100 Y107.36844 Z22.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 899
G0 X149.34100 Y104.65900 Z23.00000 F20000.00000
G0 X106.65900 Y104.65900 Z23.00000 F20000.00000
G0 X106.65900 Y104.65900 Z22.80000 F20000.00000
G0 X106.65900 Y104.65900 Z22.60000 F20000.00000
; Layers: 900
G0 X106.65900 Y104.65900 Z22.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.99000 Y104.65900 Z22.60000 E0.40692 F2400.00000
G1 X118.99000 Y116.99000 Z22.60000 E0.40692 F2400.00000
G1 X106.65900 Y116.99000 Z22.60000 E0.40692 F2400.00000
G1 X106.65900 Y104.65900 Z22.60000 E0.40692 F2400.00000
G1 X109.36844 Y104.65900 Z22.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 901
G0 X106.65900 Y104.65900 Z23.00000 F20000.00000
G0 X106.90100 Y147.09900 Z23.00000 F20000.00000
G0 X106.90100 Y147.09900 Z22.80000 F20000.00000
; Layers: 902
G0 X106.90100 Y147.09900 Z22.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.90100 Y134.76801 Z22.80000 E0.40692 F2400.00000
G1 X119.23300 Y134.76801 Z22.80000 E0.40696 F2400.00000
G1 X119.23300 Y147.09900 Z22.80000 E0.40692 F2400.00000
G1 X106.90100 Y147.09900 Z22.80000 E0.40696 F2400.00000
G1 X106.90100 Y144.38955 Z22.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 903
G0 X106.90100 Y147.09900 Z23.20000 F20000.00000
G0 X149.09900 Y147.09900 Z23.20000 F20000.00000
G0 X149.09900 Y147.09900 Z23.00000 F20000.00000
G0 X149.09900 Y147.09900 Z22.80000 F20000.00000
; Layers: 904
G0 X149.09900 Y147.09900 Z22.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.76801 Y147.09900 Z22.80000 E0.40692 F2400.00000
G1 X136.76801 Y134.76801 Z22.80000 E0.40692 F2400.00000
G1 X149.09900 Y134.76801 Z22.80000 E0.40692 F2400.00000
G1 X149.09900 Y147.09900 Z22.80000 E0.40692 F2400.00000
G1 X146.38955 Y147.09900 Z22.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 905
G0 X149.09900 Y147.09900 Z23.20000 F20000.00000
G0 X149.09900 Y104.90100 Z23.20000 F20000.00000
G0 X149.09900 Y104.90100 Z23.00000 F20000.00000
G0 X149.09900 Y104.90100 Z22.80000 F20000.00000
; Layers: 906
G0 X149.09900 Y104.90100 Z22.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.09900 Y117.23300 Z22.80000 E0.40696 F2400.00000
G1 X136.76801 Y117.23300 Z22.80000 E0.40692 F2400.00000
G1 X136.76801 Y104.90100 Z22.80000 E0.40696 F2400.00000
G1 X149.09900 Y104.90100 Z22.80000 E0.40692 F2400.00000
G1 X149.09900 Y107.61045 Z22.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 907
G0 X149.09900 Y104.90100 Z23.20000 F20000.00000
G0 X106.90100 Y104.90100 Z23.20000 F20000.00000
G0 X106.90100 Y104.90100 Z23.00000 F20000.00000
G0 X106.90100 Y104.90100 Z22.80000 F20000.00000
; Layers: 908
G0 X106.90100 Y104.90100 Z22.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.23300 Y104.90100 Z22.80000 E0.40696 F2400.00000
G1 X119.23300 Y117.23300 Z22.80000 E0.40696 F2400.00000
G1 X106.90100 Y117.23300 Z22.80000 E0.40696 F2400.00000
G1 X106.90100 Y104.90100 Z22.80000 E0.40696 F2400.00000
G1 X109.61045 Y104.90100 Z22.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 909
G0 X106.90100 Y104.90100 Z23.20000 F20000.00000
G0 X107.14400 Y146.85600 Z23.20000 F20000.00000
G0 X107.14400 Y146.85600 Z23.00000 F20000.00000
; Layers: 910
G0 X107.14400 Y146.85600 Z23.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.14400 Y134.52499 Z23.00000 E0.40692 F2400.00000
G1 X119.47600 Y134.52499 Z23.00000 E0.40696 F2400.00000
G1 X119.47600 Y146.85600 Z23.00000 E0.40692 F2400.00000
G1 X107.14400 Y146.85600 Z23.00000 E0.40696 F2400.00000
G1 X107.14400 Y144.14656 Z23.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 911
G0 X107.14400 Y146.85600 Z23.40000 F20000.00000
G0 X148.85600 Y146.85600 Z23.40000 F20000.00000
G0 X148.85600 Y146.85600 Z23.20000 F20000.00000
G0 X148.85600 Y146.85600 Z23.00000 F20000.00000
; Layers: 912
G0 X148.85600 Y146.85600 Z23.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.52499 Y146.85600 Z23.00000 E0.40692 F2400.00000
G1 X136.52499 Y134.52499 Z23.00000 E0.40692 F2400.00000
G1 X148.85600 Y134.52499 Z23.00000 E0.40692 F2400.00000
G1 X148.85600 Y146.85600 Z23.00000 E0.40692 F2400.00000
G1 X146.14656 Y146.85600 Z23.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 913
G0 X148.85600 Y146.85600 Z23.40000 F20000.00000
G0 X148.85600 Y105.14400 Z23.40000 F20000.00000
G0 X148.85600 Y105.14400 Z23.20000 F20000.00000
G0 X148.85600 Y105.14400 Z23.00000 F20000.00000
; Layers: 914
G0 X148.85600 Y105.14400 Z23.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.85600 Y117.47600 Z23.00000 E0.40696 F2400.00000
G1 X136.52499 Y117.47600 Z23.00000 E0.40692 F2400.00000
G1 X136.52499 Y105.14400 Z23.00000 E0.40696 F2400.00000
G1 X148.85600 Y105.14400 Z23.00000 E0.40692 F2400.00000
G1 X148.85600 Y107.85344 Z23.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 915
G0 X148.85600 Y105.14400 Z23.40000 F20000.00000
G0 X107.14400 Y105.14400 Z23.40000 F20000.00000
G0 X107.14400 Y105.14400 Z23.20000 F20000.00000
G0 X107.14400 Y105.14400 Z23.00000 F20000.00000
; Layers: 916
G0 X107.14400 Y105.14400 Z23.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.47600 Y105.14400 Z23.00000 E0.40696 F2400.00000
G1 X119.47600 Y117.47600 Z23.00000 E0.40696 F2400.00000
G1 X107.14400 Y117.47600 Z23.00000 E0.40696 F2400.00000
G1 X107.14400 Y105.14400 Z23.00000 E0.40696 F2400.00000
G1 X109.85344 Y105.14400 Z23.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 917
G0 X107.14400 Y105.14400 Z23.40000 F20000.00000
G0 X107.38700 Y146.61301 Z23.40000 F20000.00000
G0 X107.38700 Y146.61301 Z23.20000 F20000.00000
; Layers: 918
G0 X107.38700 Y146.61301 Z23.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.38700 Y134.28200 Z23.20000 E0.40692 F2400.00000
G1 X119.71900 Y134.28200 Z23.20000 E0.40696 F2400.00000
G1 X119.71900 Y146.61301 Z23.20000 E0.40692 F2400.00000
G1 X107.38700 Y146.61301 Z23.20000 E0.40696 F2400.00000
G1 X107.38700 Y143.90356 Z23.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 919
G0 X107.38700 Y146.61301 Z23.60000 F20000.00000
G0 X148.61301 Y146.61301 Z23.60000 F20000.00000
G0 X148.61301 Y146.61301 Z23.40000 F20000.00000
G0 X148.61301 Y146.61301 Z23.20000 F20000.00000
; Layers: 920
G0 X148.61301 Y146.61301 Z23.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.28200 Y146.61301 Z23.20000 E0.40692 F2400.00000
G1 X136.28200 Y134.28200 Z23.20000 E0.40692 F2400.00000
G1 X148.61301 Y134.28200 Z23.20000 E0.40692 F2400.00000
G1 X148.61301 Y146.61301 Z23.20000 E0.40692 F2400.00000
G1 X145.90356 Y146.61301 Z23.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 921
G0 X148.61301 Y146.61301 Z23.60000 F20000.00000
G0 X148.61301 Y105.38700 Z23.60000 F20000.00000
G0 X148.61301 Y105.38700 Z23.40000 F20000.00000
G0 X148.61301 Y105.38700 Z23.20000 F20000.00000
; Layers: 922
G0 X148.61301 Y105.38700 Z23.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.61301 Y117.71900 Z23.20000 E0.40696 F2400.00000
G1 X136.28200 Y117.71900 Z23.20000 E0.40692 F2400.00000
G1 X136.28200 Y105.38700 Z23.20000 E0.40696 F2400.00000
G1 X148.61301 Y105.38700 Z23.20000 E0.40692 F2400.00000
G1 X148.61301 Y108.09645 Z23.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 923
G0 X148.61301 Y105.38700 Z23.60000 F20000.00000
G0 X107.38700 Y105.38700 Z23.60000 F20000.00000
G0 X107.38700 Y105.38700 Z23.40000 F20000.00000
G0 X107.38700 Y105.38700 Z23.20000 F20000.00000
; Layers: 924
G0 X107.38700 Y105.38700 Z23.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.71900 Y105.38700 Z23.20000 E0.40696 F2400.00000
G1 X119.71900 Y117.71900 Z23.20000 E0.40696 F2400.00000
G1 X107.38700 Y117.71900 Z23.20000 E0.40696 F2400.00000
G1 X107.38700 Y105.38700 Z23.20000 E0.40696 F2400.00000
G1 X110.09645 Y105.38700 Z23.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 925
G0 X107.38700 Y105.38700 Z23.60000 F20000.00000
G0 X107.62900 Y146.37100 Z23.60000 F20000.00000
G0 X107.62900 Y146.37100 Z23.40000 F20000.00000
; Layers: 926
G0 X107.62900 Y146.37100 Z23.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.62900 Y134.03999 Z23.40000 E0.40692 F2400.00000
G1 X119.96200 Y134.03999 Z23.40000 E0.40699 F2400.00000
G1 X119.96200 Y146.37100 Z23.40000 E0.40692 F2400.00000
G1 X107.62900 Y146.37100 Z23.40000 E0.40699 F2400.00000
G1 X107.62900 Y143.66155 Z23.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 927
G0 X107.62900 Y146.37100 Z23.80000 F20000.00000
G0 X148.37100 Y146.37100 Z23.80000 F20000.00000
G0 X148.37100 Y146.37100 Z23.60000 F20000.00000
G0 X148.37100 Y146.37100 Z23.40000 F20000.00000
; Layers: 928
G0 X148.37100 Y146.37100 Z23.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.03999 Y146.37100 Z23.40000 E0.40692 F2400.00000
G1 X136.03999 Y134.03999 Z23.40000 E0.40692 F2400.00000
G1 X148.37100 Y134.03999 Z23.40000 E0.40692 F2400.00000
G1 X148.37100 Y146.37100 Z23.40000 E0.40692 F2400.00000
G1 X145.66155 Y146.37100 Z23.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 929
G0 X148.37100 Y146.37100 Z23.80000 F20000.00000
G0 X148.37100 Y105.62900 Z23.80000 F20000.00000
G0 X148.37100 Y105.62900 Z23.60000 F20000.00000
G0 X148.37100 Y105.62900 Z23.40000 F20000.00000
; Layers: 930
G0 X148.37100 Y105.62900 Z23.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.37100 Y117.96200 Z23.40000 E0.40699 F2400.00000
G1 X136.03999 Y117.96200 Z23.40000 E0.40692 F2400.00000
G1 X136.03999 Y105.62900 Z23.40000 E0.40699 F2400.00000
G1 X148.37100 Y105.62900 Z23.40000 E0.40692 F2400.00000
G1 X148.37100 Y108.33845 Z23.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 931
G0 X148.37100 Y105.62900 Z23.80000 F20000.00000
G0 X107.62900 Y105.62900 Z23.80000 F20000.00000
G0 X107.62900 Y105.62900 Z23.60000 F20000.00000
G0 X107.62900 Y105.62900 Z23.40000 F20000.00000
; Layers: 932
G0 X107.62900 Y105.62900 Z23.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.96200 Y105.62900 Z23.40000 E0.40699 F2400.00000
G1 X119.96200 Y117.96200 Z23.40000 E0.40699 F2400.00000
G1 X107.62900 Y117.96200 Z23.40000 E0.40699 F2400.00000
G1 X107.62900 Y105.62900 Z23.40000 E0.40699 F2400.00000
G1 X110.33845 Y105.62900 Z23.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 933
G0 X107.62900 Y105.62900 Z23.80000 F20000.00000
G0 X107.87200 Y146.12801 Z23.80000 F20000.00000
G0 X107.87200 Y146.12801 Z23.60000 F20000.00000
; Layers: 934
G0 X107.87200 Y146.12801 Z23.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.87200 Y133.79700 Z23.60000 E0.40692 F2400.00000
G1 X120.20500 Y133.79700 Z23.60000 E0.40699 F2400.00000
G1 X120.20500 Y146.12801 Z23.60000 E0.40692 F2400.00000
G1 X107.87200 Y146.12801 Z23.60000 E0.40699 F2400.00000
G1 X107.87200 Y143.41856 Z23.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 935
G0 X107.87200 Y146.12801 Z24.00000 F20000.00000
G0 X148.12801 Y146.12801 Z24.00000 F20000.00000
G0 X148.12801 Y146.12801 Z23.80000 F20000.00000
G0 X148.12801 Y146.12801 Z23.60000 F20000.00000
; Layers: 936
G0 X148.12801 Y146.12801 Z23.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.79700 Y146.12801 Z23.60000 E0.40692 F2400.00000
G1 X135.79700 Y133.79700 Z23.60000 E0.40692 F2400.00000
G1 X148.12801 Y133.79700 Z23.60000 E0.40692 F2400.00000
G1 X148.12801 Y146.12801 Z23.60000 E0.40692 F2400.00000
G1 X145.41856 Y146.12801 Z23.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 937
G0 X148.12801 Y146.12801 Z24.00000 F20000.00000
G0 X148.12801 Y105.87200 Z24.00000 F20000.00000
G0 X148.12801 Y105.87200 Z23.80000 F20000.00000
G0 X148.12801 Y105.87200 Z23.60000 F20000.00000
; Layers: 938
G0 X148.12801 Y105.87200 Z23.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.12801 Y118.20500 Z23.60000 E0.40699 F2400.00000
G1 X135.79700 Y118.20500 Z23.60000 E0.40692 F2400.00000
G1 X135.79700 Y105.87200 Z23.60000 E0.40699 F2400.00000
G1 X148.12801 Y105.87200 Z23.60000 E0.40692 F2400.00000
G1 X148.12801 Y108.58145 Z23.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 939
G0 X148.12801 Y105.87200 Z24.00000 F20000.00000
G0 X107.87200 Y105.87200 Z24.00000 F20000.00000
G0 X107.87200 Y105.87200 Z23.80000 F20000.00000
G0 X107.87200 Y105.87200 Z23.60000 F20000.00000
; Layers: 940
G0 X107.87200 Y105.87200 Z23.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.20500 Y105.87200 Z23.60000 E0.40699 F2400.00000
G1 X120.20500 Y118.20500 Z23.60000 E0.40699 F2400.00000
G1 X107.87200 Y118.20500 Z23.60000 E0.40699 F2400.00000
G1 X107.87200 Y105.87200 Z23.60000 E0.40699 F2400.00000
G1 X110.58145 Y105.87200 Z23.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 941
G0 X107.87200 Y105.87200 Z24.00000 F20000.00000
G0 X108.11500 Y145.88499 Z24.00000 F20000.00000
G0 X108.11500 Y145.88499 Z23.80000 F20000.00000
; Layers: 942
G0 X108.11500 Y145.88499 Z23.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.11500 Y133.55400 Z23.80000 E0.40692 F2400.00000
G1 X120.44700 Y133.55400 Z23.80000 E0.40696 F2400.00000
G1 X120.44700 Y145.88499 Z23.80000 E0.40692 F2400.00000
G1 X108.11500 Y145.88499 Z23.80000 E0.40696 F2400.00000
G1 X108.11500 Y143.17555 Z23.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 943
G0 X108.11500 Y145.88499 Z24.20000 F20000.00000
G0 X147.88499 Y145.88499 Z24.20000 F20000.00000
G0 X147.88499 Y145.88499 Z24.00000 F20000.00000
G0 X147.88499 Y145.88499 Z23.80000 F20000.00000
; Layers: 944
G0 X147.88499 Y145.88499 Z23.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.55400 Y145.88499 Z23.80000 E0.40692 F2400.00000
G1 X135.55400 Y133.55400 Z23.80000 E0.40692 F2400.00000
G1 X147.88499 Y133.55400 Z23.80000 E0.40692 F2400.00000
G1 X147.88499 Y145.88499 Z23.80000 E0.40692 F2400.00000
G1 X145.17555 Y145.88499 Z23.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 945
G0 X147.88499 Y145.88499 Z24.20000 F20000.00000
G0 X147.88499 Y106.11500 Z24.20000 F20000.00000
G0 X147.88499 Y106.11500 Z24.00000 F20000.00000
G0 X147.88499 Y106.11500 Z23.80000 F20000.00000
; Layers: 946
G0 X147.88499 Y106.11500 Z23.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.88499 Y118.44700 Z23.80000 E0.40696 F2400.00000
G1 X135.55400 Y118.44700 Z23.80000 E0.40692 F2400.00000
G1 X135.55400 Y106.11500 Z23.80000 E0.40696 F2400.00000
G1 X147.88499 Y106.11500 Z23.80000 E0.40692 F2400.00000
G1 X147.88499 Y108.82445 Z23.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 947
G0 X147.88499 Y106.11500 Z24.20000 F20000.00000
G0 X108.11500 Y106.11500 Z24.20000 F20000.00000
G0 X108.11500 Y106.11500 Z24.00000 F20000.00000
G0 X108.11500 Y106.11500 Z23.80000 F20000.00000
; Layers: 948
G0 X108.11500 Y106.11500 Z23.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.44700 Y106.11500 Z23.80000 E0.40696 F2400.00000
G1 X120.44700 Y118.44700 Z23.80000 E0.40696 F2400.00000
G1 X108.11500 Y118.44700 Z23.80000 E0.40696 F2400.00000
G1 X108.11500 Y106.11500 Z23.80000 E0.40696 F2400.00000
G1 X110.82445 Y106.11500 Z23.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 949
G0 X108.11500 Y106.11500 Z24.20000 F20000.00000
G0 X108.35700 Y145.64301 Z24.20000 F20000.00000
G0 X108.35700 Y145.64301 Z24.00000 F20000.00000
; Layers: 950
G0 X108.35700 Y145.64301 Z24.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.35700 Y133.31200 Z24.00000 E0.40692 F2400.00000
G1 X120.69000 Y133.31200 Z24.00000 E0.40699 F2400.00000
G1 X120.69000 Y145.64301 Z24.00000 E0.40692 F2400.00000
G1 X108.35700 Y145.64301 Z24.00000 E0.40699 F2400.00000
G1 X108.35700 Y142.93356 Z24.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 951
G0 X108.35700 Y145.64301 Z24.40000 F20000.00000
G0 X147.64301 Y145.64301 Z24.40000 F20000.00000
G0 X147.64301 Y145.64301 Z24.20000 F20000.00000
G0 X147.64301 Y145.64301 Z24.00000 F20000.00000
; Layers: 952
G0 X147.64301 Y145.64301 Z24.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.31200 Y145.64301 Z24.00000 E0.40692 F2400.00000
G1 X135.31200 Y133.31200 Z24.00000 E0.40692 F2400.00000
G1 X147.64301 Y133.31200 Z24.00000 E0.40692 F2400.00000
G1 X147.64301 Y145.64301 Z24.00000 E0.40692 F2400.00000
G1 X144.93356 Y145.64301 Z24.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 953
G0 X147.64301 Y145.64301 Z24.40000 F20000.00000
G0 X147.64301 Y106.35700 Z24.40000 F20000.00000
G0 X147.64301 Y106.35700 Z24.20000 F20000.00000
G0 X147.64301 Y106.35700 Z24.00000 F20000.00000
; Layers: 954
G0 X147.64301 Y106.35700 Z24.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.64301 Y118.69000 Z24.00000 E0.40699 F2400.00000
G1 X135.31200 Y118.69000 Z24.00000 E0.40692 F2400.00000
G1 X135.31200 Y106.35700 Z24.00000 E0.40699 F2400.00000
G1 X147.64301 Y106.35700 Z24.00000 E0.40692 F2400.00000
G1 X147.64301 Y109.06645 Z24.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 955
G0 X147.64301 Y106.35700 Z24.40000 F20000.00000
G0 X108.35700 Y106.35700 Z24.40000 F20000.00000
G0 X108.35700 Y106.35700 Z24.20000 F20000.00000
G0 X108.35700 Y106.35700 Z24.00000 F20000.00000
; Layers: 956
G0 X108.35700 Y106.35700 Z24.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.69000 Y106.35700 Z24.00000 E0.40699 F2400.00000
G1 X120.69000 Y118.69000 Z24.00000 E0.40699 F2400.00000
G1 X108.35700 Y118.69000 Z24.00000 E0.40699 F2400.00000
G1 X108.35700 Y106.35700 Z24.00000 E0.40699 F2400.00000
G1 X111.06645 Y106.35700 Z24.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 957
G0 X108.35700 Y106.35700 Z24.40000 F20000.00000
G0 X108.60000 Y145.39999 Z24.40000 F20000.00000
G0 X108.60000 Y145.39999 Z24.20000 F20000.00000
; Layers: 958
G0 X108.60000 Y145.39999 Z24.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.60000 Y133.06900 Z24.20000 E0.40692 F2400.00000
G1 X120.93300 Y133.06900 Z24.20000 E0.40699 F2400.00000
G1 X120.93300 Y145.39999 Z24.20000 E0.40692 F2400.00000
G1 X108.60000 Y145.39999 Z24.20000 E0.40699 F2400.00000
G1 X108.60000 Y142.69055 Z24.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 959
G0 X108.60000 Y145.39999 Z24.60000 F20000.00000
G0 X147.39999 Y145.39999 Z24.60000 F20000.00000
G0 X147.39999 Y145.39999 Z24.40000 F20000.00000
G0 X147.39999 Y145.39999 Z24.20000 F20000.00000
; Layers: 960
G0 X147.39999 Y145.39999 Z24.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.06900 Y145.39999 Z24.20000 E0.40692 F2400.00000
G1 X135.06900 Y133.06900 Z24.20000 E0.40692 F2400.00000
G1 X147.39999 Y133.06900 Z24.20000 E0.40692 F2400.00000
G1 X147.39999 Y145.39999 Z24.20000 E0.40692 F2400.00000
G1 X144.69055 Y145.39999 Z24.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 961
G0 X147.39999 Y145.39999 Z24.60000 F20000.00000
G0 X147.39999 Y106.60000 Z24.60000 F20000.00000
G0 X147.39999 Y106.60000 Z24.40000 F20000.00000
G0 X147.39999 Y106.60000 Z24.20000 F20000.00000
; Layers: 962
G0 X147.39999 Y106.60000 Z24.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.39999 Y118.93300 Z24.20000 E0.40699 F2400.00000
G1 X135.06900 Y118.93300 Z24.20000 E0.40692 F2400.00000
G1 X135.06900 Y106.60000 Z24.20000 E0.40699 F2400.00000
G1 X147.39999 Y106.60000 Z24.20000 E0.40692 F2400.00000
G1 X147.39999 Y109.30945 Z24.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 963
G0 X147.39999 Y106.60000 Z24.60000 F20000.00000
G0 X108.60000 Y106.60000 Z24.60000 F20000.00000
G0 X108.60000 Y106.60000 Z24.40000 F20000.00000
G0 X108.60000 Y106.60000 Z24.20000 F20000.00000
; Layers: 964
G0 X108.60000 Y106.60000 Z24.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.93300 Y106.60000 Z24.20000 E0.40699 F2400.00000
G1 X120.93300 Y118.93300 Z24.20000 E0.40699 F2400.00000
G1 X108.60000 Y118.93300 Z24.20000 E0.40699 F2400.00000
G1 X108.60000 Y106.60000 Z24.20000 E0.40699 F2400.00000
G1 X111.30945 Y106.60000 Z24.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 965
G0 X108.60000 Y106.60000 Z24.60000 F20000.00000
G0 X108.84300 Y145.15700 Z24.60000 F20000.00000
G0 X108.84300 Y145.15700 Z24.40000 F20000.00000
; Layers: 966
G0 X108.84300 Y145.15700 Z24.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.84300 Y132.82600 Z24.40000 E0.40692 F2400.00000
G1 X121.17600 Y132.82600 Z24.40000 E0.40699 F2400.00000
G1 X121.17600 Y145.15700 Z24.40000 E0.40692 F2400.00000
G1 X108.84300 Y145.15700 Z24.40000 E0.40699 F2400.00000
G1 X108.84300 Y142.44755 Z24.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 967
G0 X108.84300 Y145.15700 Z24.80000 F20000.00000
G0 X147.15700 Y145.15700 Z24.80000 F20000.00000
G0 X147.15700 Y145.15700 Z24.60000 F20000.00000
G0 X147.15700 Y145.15700 Z24.40000 F20000.00000
; Layers: 968
G0 X147.15700 Y145.15700 Z24.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.82600 Y145.15700 Z24.40000 E0.40692 F2400.00000
G1 X134.82600 Y132.82600 Z24.40000 E0.40692 F2400.00000
G1 X147.15700 Y132.82600 Z24.40000 E0.40692 F2400.00000
G1 X147.15700 Y145.15700 Z24.40000 E0.40692 F2400.00000
G1 X144.44755 Y145.15700 Z24.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 969
G0 X147.15700 Y145.15700 Z24.80000 F20000.00000
G0 X147.15700 Y106.84300 Z24.80000 F20000.00000
G0 X147.15700 Y106.84300 Z24.60000 F20000.00000
G0 X147.15700 Y106.84300 Z24.40000 F20000.00000
; Layers: 970
G0 X147.15700 Y106.84300 Z24.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.15700 Y119.17600 Z24.40000 E0.40699 F2400.00000
G1 X134.82600 Y119.17600 Z24.40000 E0.40692 F2400.00000
G1 X134.82600 Y106.84300 Z24.40000 E0.40699 F2400.00000
G1 X147.15700 Y106.84300 Z24.40000 E0.40692 F2400.00000
G1 X147.15700 Y109.55245 Z24.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 971
G0 X147.15700 Y106.84300 Z24.80000 F20000.00000
G0 X108.84300 Y106.84300 Z24.80000 F20000.00000
G0 X108.84300 Y106.84300 Z24.60000 F20000.00000
G0 X108.84300 Y106.84300 Z24.40000 F20000.00000
; Layers: 972
G0 X108.84300 Y106.84300 Z24.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.17600 Y106.84300 Z24.40000 E0.40699 F2400.00000
G1 X121.17600 Y119.17600 Z24.40000 E0.40699 F2400.00000
G1 X108.84300 Y119.17600 Z24.40000 E0.40699 F2400.00000
G1 X108.84300 Y106.84300 Z24.40000 E0.40699 F2400.00000
G1 X111.55245 Y106.84300 Z24.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 973
G0 X108.84300 Y106.84300 Z24.80000 F20000.00000
G0 X109.08500 Y144.91499 Z24.80000 F20000.00000
G0 X109.08500 Y144.91499 Z24.60000 F20000.00000
; Layers: 974
G0 X109.08500 Y144.91499 Z24.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.08500 Y132.58400 Z24.60000 E0.40692 F2400.00000
G1 X121.41900 Y132.58400 Z24.60000 E0.40702 F2400.00000
G1 X121.41900 Y144.91499 Z24.60000 E0.40692 F2400.00000
G1 X109.08500 Y144.91499 Z24.60000 E0.40702 F2400.00000
G1 X109.08500 Y142.20555 Z24.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 975
G0 X109.08500 Y144.91499 Z25.00000 F20000.00000
G0 X146.91499 Y144.91499 Z25.00000 F20000.00000
G0 X146.91499 Y144.91499 Z24.80000 F20000.00000
G0 X146.91499 Y144.91499 Z24.60000 F20000.00000
; Layers: 976
G0 X146.91499 Y144.91499 Z24.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.58400 Y144.91499 Z24.60000 E0.40692 F2400.00000
G1 X134.58400 Y132.58400 Z24.60000 E0.40692 F2400.00000
G1 X146.91499 Y132.58400 Z24.60000 E0.40692 F2400.00000
G1 X146.91499 Y144.91499 Z24.60000 E0.40692 F2400.00000
G1 X144.20555 Y144.91499 Z24.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 977
G0 X146.91499 Y144.91499 Z25.00000 F20000.00000
G0 X146.91499 Y107.08500 Z25.00000 F20000.00000
G0 X146.91499 Y107.08500 Z24.80000 F20000.00000
G0 X146.91499 Y107.08500 Z24.60000 F20000.00000
; Layers: 978
G0 X146.91499 Y107.08500 Z24.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.91499 Y119.41900 Z24.60000 E0.40702 F2400.00000
G1 X134.58400 Y119.41900 Z24.60000 E0.40692 F2400.00000
G1 X134.58400 Y107.08500 Z24.60000 E0.40702 F2400.00000
G1 X146.91499 Y107.08500 Z24.60000 E0.40692 F2400.00000
G1 X146.91499 Y109.79445 Z24.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 979
G0 X146.91499 Y107.08500 Z25.00000 F20000.00000
G0 X109.08500 Y107.08500 Z25.00000 F20000.00000
G0 X109.08500 Y107.08500 Z24.80000 F20000.00000
G0 X109.08500 Y107.08500 Z24.60000 F20000.00000
; Layers: 980
G0 X109.08500 Y107.08500 Z24.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.41900 Y107.08500 Z24.60000 E0.40702 F2400.00000
G1 X121.41900 Y119.41900 Z24.60000 E0.40702 F2400.00000
G1 X109.08500 Y119.41900 Z24.60000 E0.40702 F2400.00000
G1 X109.08500 Y107.08500 Z24.60000 E0.40702 F2400.00000
G1 X111.79445 Y107.08500 Z24.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 981
G0 X109.08500 Y107.08500 Z25.00000 F20000.00000
G0 X109.32800 Y144.67200 Z25.00000 F20000.00000
G0 X109.32800 Y144.67200 Z24.80000 F20000.00000
; Layers: 982
G0 X109.32800 Y144.67200 Z24.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.32800 Y132.34100 Z24.80000 E0.40692 F2400.00000
G1 X121.66200 Y132.34100 Z24.80000 E0.40702 F2400.00000
G1 X121.66200 Y144.67200 Z24.80000 E0.40692 F2400.00000
G1 X109.32800 Y144.67200 Z24.80000 E0.40702 F2400.00000
G1 X109.32800 Y141.96255 Z24.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 983
G0 X109.32800 Y144.67200 Z25.20000 F20000.00000
G0 X146.67200 Y144.67200 Z25.20000 F20000.00000
G0 X146.67200 Y144.67200 Z25.00000 F20000.00000
G0 X146.67200 Y144.67200 Z24.80000 F20000.00000
; Layers: 984
G0 X146.67200 Y144.67200 Z24.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.34100 Y144.67200 Z24.80000 E0.40692 F2400.00000
G1 X134.34100 Y132.34100 Z24.80000 E0.40692 F2400.00000
G1 X146.67200 Y132.34100 Z24.80000 E0.40692 F2400.00000
G1 X146.67200 Y144.67200 Z24.80000 E0.40692 F2400.00000
G1 X143.96255 Y144.67200 Z24.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 985
G0 X146.67200 Y144.67200 Z25.20000 F20000.00000
G0 X146.67200 Y107.32800 Z25.20000 F20000.00000
G0 X146.67200 Y107.32800 Z25.00000 F20000.00000
G0 X146.67200 Y107.32800 Z24.80000 F20000.00000
; Layers: 986
G0 X146.67200 Y107.32800 Z24.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.67200 Y119.66200 Z24.80000 E0.40702 F2400.00000
G1 X134.34100 Y119.66200 Z24.80000 E0.40692 F2400.00000
G1 X134.34100 Y107.32800 Z24.80000 E0.40702 F2400.00000
G1 X146.67200 Y107.32800 Z24.80000 E0.40692 F2400.00000
G1 X146.67200 Y110.03745 Z24.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 987
G0 X146.67200 Y107.32800 Z25.20000 F20000.00000
G0 X109.32800 Y107.32800 Z25.20000 F20000.00000
G0 X109.32800 Y107.32800 Z25.00000 F20000.00000
G0 X109.32800 Y107.32800 Z24.80000 F20000.00000
; Layers: 988
G0 X109.32800 Y107.32800 Z24.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.66200 Y107.32800 Z24.80000 E0.40702 F2400.00000
G1 X121.66200 Y119.66200 Z24.80000 E0.40702 F2400.00000
G1 X109.32800 Y119.66200 Z24.80000 E0.40702 F2400.00000
G1 X109.32800 Y107.32800 Z24.80000 E0.40702 F2400.00000
G1 X112.03745 Y107.32800 Z24.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 989
G0 X109.32800 Y107.32800 Z25.20000 F20000.00000
G0 X109.57100 Y144.42900 Z25.20000 F20000.00000
G0 X109.57100 Y144.42900 Z25.00000 F20000.00000
; Layers: 990
G0 X109.57100 Y144.42900 Z25.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.57100 Y132.09801 Z25.00000 E0.40692 F2400.00000
G1 X121.90500 Y132.09801 Z25.00000 E0.40702 F2400.00000
G1 X121.90500 Y144.42900 Z25.00000 E0.40692 F2400.00000
G1 X109.57100 Y144.42900 Z25.00000 E0.40702 F2400.00000
G1 X109.57100 Y141.71955 Z25.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 991
G0 X109.57100 Y144.42900 Z25.40000 F20000.00000
G0 X146.42900 Y144.42900 Z25.40000 F20000.00000
G0 X146.42900 Y144.42900 Z25.20000 F20000.00000
G0 X146.42900 Y144.42900 Z25.00000 F20000.00000
; Layers: 992
G0 X146.42900 Y144.42900 Z25.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.09801 Y144.42900 Z25.00000 E0.40692 F2400.00000
G1 X134.09801 Y132.09801 Z25.00000 E0.40692 F2400.00000
G1 X146.42900 Y132.09801 Z25.00000 E0.40692 F2400.00000
G1 X146.42900 Y144.42900 Z25.00000 E0.40692 F2400.00000
G1 X143.71955 Y144.42900 Z25.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 993
G0 X146.42900 Y144.42900 Z25.40000 F20000.00000
G0 X146.42900 Y107.57100 Z25.40000 F20000.00000
G0 X146.42900 Y107.57100 Z25.20000 F20000.00000
G0 X146.42900 Y107.57100 Z25.00000 F20000.00000
; Layers: 994
G0 X146.42900 Y107.57100 Z25.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.42900 Y119.90500 Z25.00000 E0.40702 F2400.00000
G1 X134.09801 Y119.90500 Z25.00000 E0.40692 F2400.00000
G1 X134.09801 Y107.57100 Z25.00000 E0.40702 F2400.00000
G1 X146.42900 Y107.57100 Z25.00000 E0.40692 F2400.00000
G1 X146.42900 Y110.28045 Z25.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 995
G0 X146.42900 Y107.57100 Z25.40000 F20000.00000
G0 X109.57100 Y107.57100 Z25.40000 F20000.00000
G0 X109.57100 Y107.57100 Z25.20000 F20000.00000
G0 X109.57100 Y107.57100 Z25.00000 F20000.00000
; Layers: 996
G0 X109.57100 Y107.57100 Z25.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.90500 Y107.57100 Z25.00000 E0.40702 F2400.00000
G1 X121.90500 Y119.90500 Z25.00000 E0.40702 F2400.00000
G1 X109.57100 Y119.90500 Z25.00000 E0.40702 F2400.00000
G1 X109.57100 Y107.57100 Z25.00000 E0.40702 F2400.00000
G1 X112.28045 Y107.57100 Z25.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 997
G0 X109.57100 Y107.57100 Z25.40000 F20000.00000
G0 X109.81400 Y144.18600 Z25.40000 F20000.00000
G0 X109.81400 Y144.18600 Z25.20000 F20000.00000
; Layers: 998
G0 X109.81400 Y144.18600 Z25.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.81400 Y131.85500 Z25.20000 E0.40692 F2400.00000
G1 X122.14700 Y131.85500 Z25.20000 E0.40699 F2400.00000
G1 X122.14700 Y144.18600 Z25.20000 E0.40692 F2400.00000
G1 X109.81400 Y144.18600 Z25.20000 E0.40699 F2400.00000
G1 X109.81400 Y141.47656 Z25.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 999
G0 X109.81400 Y144.18600 Z25.60000 F20000.00000
G0 X146.18600 Y144.18600 Z25.60000 F20000.00000
G0 X146.18600 Y144.18600 Z25.40000 F20000.00000
G0 X146.18600 Y144.18600 Z25.20000 F20000.00000
; Layers: 1000
G0 X146.18600 Y144.18600 Z25.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.85500 Y144.18600 Z25.20000 E0.40692 F2400.00000
G1 X133.85500 Y131.85500 Z25.20000 E0.40692 F2400.00000
G1 X146.18600 Y131.85500 Z25.20000 E0.40692 F2400.00000
G1 X146.18600 Y144.18600 Z25.20000 E0.40692 F2400.00000
G1 X143.47656 Y144.18600 Z25.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1001
G0 X146.18600 Y144.18600 Z25.60000 F20000.00000
G0 X146.18600 Y107.81400 Z25.60000 F20000.00000
G0 X146.18600 Y107.81400 Z25.40000 F20000.00000
G0 X146.18600 Y107.81400 Z25.20000 F20000.00000
; Layers: 1002
G0 X146.18600 Y107.81400 Z25.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.18600 Y120.14700 Z25.20000 E0.40699 F2400.00000
G1 X133.85500 Y120.14700 Z25.20000 E0.40692 F2400.00000
G1 X133.85500 Y107.81400 Z25.20000 E0.40699 F2400.00000
G1 X146.18600 Y107.81400 Z25.20000 E0.40692 F2400.00000
G1 X146.18600 Y110.52345 Z25.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1003
G0 X146.18600 Y107.81400 Z25.60000 F20000.00000
G0 X109.81400 Y107.81400 Z25.60000 F20000.00000
G0 X109.81400 Y107.81400 Z25.40000 F20000.00000
G0 X109.81400 Y107.81400 Z25.20000 F20000.00000
; Layers: 1004
G0 X109.81400 Y107.81400 Z25.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.14700 Y107.81400 Z25.20000 E0.40699 F2400.00000
G1 X122.14700 Y120.14700 Z25.20000 E0.40699 F2400.00000
G1 X109.81400 Y120.14700 Z25.20000 E0.40699 F2400.00000
G1 X109.81400 Y107.81400 Z25.20000 E0.40699 F2400.00000
G1 X112.52345 Y107.81400 Z25.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1005
G0 X109.81400 Y107.81400 Z25.60000 F20000.00000
G0 X110.05600 Y143.94400 Z25.60000 F20000.00000
G0 X110.05600 Y143.94400 Z25.40000 F20000.00000
; Layers: 1006
G0 X110.05600 Y143.94400 Z25.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.05600 Y131.61301 Z25.40000 E0.40692 F2400.00000
G1 X122.39000 Y131.61301 Z25.40000 E0.40702 F2400.00000
G1 X122.39000 Y143.94400 Z25.40000 E0.40692 F2400.00000
G1 X110.05600 Y143.94400 Z25.40000 E0.40702 F2400.00000
G1 X110.05600 Y141.23455 Z25.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1007
G0 X110.05600 Y143.94400 Z25.80000 F20000.00000
G0 X145.94400 Y143.94400 Z25.80000 F20000.00000
G0 X145.94400 Y143.94400 Z25.60000 F20000.00000
G0 X145.94400 Y143.94400 Z25.40000 F20000.00000
; Layers: 1008
G0 X145.94400 Y143.94400 Z25.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.61301 Y143.94400 Z25.40000 E0.40692 F2400.00000
G1 X133.61301 Y131.61301 Z25.40000 E0.40692 F2400.00000
G1 X145.94400 Y131.61301 Z25.40000 E0.40692 F2400.00000
G1 X145.94400 Y143.94400 Z25.40000 E0.40692 F2400.00000
G1 X143.23455 Y143.94400 Z25.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1009
G0 X145.94400 Y143.94400 Z25.80000 F20000.00000
G0 X145.94400 Y108.05600 Z25.80000 F20000.00000
G0 X145.94400 Y108.05600 Z25.60000 F20000.00000
G0 X145.94400 Y108.05600 Z25.40000 F20000.00000
; Layers: 1010
G0 X145.94400 Y108.05600 Z25.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.94400 Y120.39000 Z25.40000 E0.40702 F2400.00000
G1 X133.61301 Y120.39000 Z25.40000 E0.40692 F2400.00000
G1 X133.61301 Y108.05600 Z25.40000 E0.40702 F2400.00000
G1 X145.94400 Y108.05600 Z25.40000 E0.40692 F2400.00000
G1 X145.94400 Y110.76545 Z25.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1011
G0 X145.94400 Y108.05600 Z25.80000 F20000.00000
G0 X110.05600 Y108.05600 Z25.80000 F20000.00000
G0 X110.05600 Y108.05600 Z25.60000 F20000.00000
G0 X110.05600 Y108.05600 Z25.40000 F20000.00000
; Layers: 1012
G0 X110.05600 Y108.05600 Z25.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.39000 Y108.05600 Z25.40000 E0.40702 F2400.00000
G1 X122.39000 Y120.39000 Z25.40000 E0.40702 F2400.00000
G1 X110.05600 Y120.39000 Z25.40000 E0.40702 F2400.00000
G1 X110.05600 Y108.05600 Z25.40000 E0.40702 F2400.00000
G1 X112.76545 Y108.05600 Z25.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1013
G0 X110.05600 Y108.05600 Z25.80000 F20000.00000
G0 X110.29900 Y143.70100 Z25.80000 F20000.00000
G0 X110.29900 Y143.70100 Z25.60000 F20000.00000
; Layers: 1014
G0 X110.29900 Y143.70100 Z25.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.29900 Y131.37000 Z25.60000 E0.40692 F2400.00000
G1 X122.63300 Y131.37000 Z25.60000 E0.40702 F2400.00000
G1 X122.63300 Y143.70100 Z25.60000 E0.40692 F2400.00000
G1 X110.29900 Y143.70100 Z25.60000 E0.40702 F2400.00000
G1 X110.29900 Y140.99156 Z25.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1015
G0 X110.29900 Y143.70100 Z26.00000 F20000.00000
G0 X145.70100 Y143.70100 Z26.00000 F20000.00000
G0 X145.70100 Y143.70100 Z25.80000 F20000.00000
G0 X145.70100 Y143.70100 Z25.60000 F20000.00000
; Layers: 1016
G0 X145.70100 Y143.70100 Z25.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.37000 Y143.70100 Z25.60000 E0.40692 F2400.00000
G1 X133.37000 Y131.37000 Z25.60000 E0.40692 F2400.00000
G1 X145.70100 Y131.37000 Z25.60000 E0.40692 F2400.00000
G1 X145.70100 Y143.70100 Z25.60000 E0.40692 F2400.00000
G1 X142.99156 Y143.70100 Z25.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1017
G0 X145.70100 Y143.70100 Z26.00000 F20000.00000
G0 X145.70100 Y108.29900 Z26.00000 F20000.00000
G0 X145.70100 Y108.29900 Z25.80000 F20000.00000
G0 X145.70100 Y108.29900 Z25.60000 F20000.00000
; Layers: 1018
G0 X145.70100 Y108.29900 Z25.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.70100 Y120.63300 Z25.60000 E0.40702 F2400.00000
G1 X133.37000 Y120.63300 Z25.60000 E0.40692 F2400.00000
G1 X133.37000 Y108.29900 Z25.60000 E0.40702 F2400.00000
G1 X145.70100 Y108.29900 Z25.60000 E0.40692 F2400.00000
G1 X145.70100 Y111.00845 Z25.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1019
G0 X145.70100 Y108.29900 Z26.00000 F20000.00000
G0 X110.29900 Y108.29900 Z26.00000 F20000.00000
G0 X110.29900 Y108.29900 Z25.80000 F20000.00000
G0 X110.29900 Y108.29900 Z25.60000 F20000.00000
; Layers: 1020
G0 X110.29900 Y108.29900 Z25.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.63300 Y108.29900 Z25.60000 E0.40702 F2400.00000
G1 X122.63300 Y120.63300 Z25.60000 E0.40702 F2400.00000
G1 X110.29900 Y120.63300 Z25.60000 E0.40702 F2400.00000
G1 X110.29900 Y108.29900 Z25.60000 E0.40702 F2400.00000
G1 X113.00845 Y108.29900 Z25.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1021
G0 X110.29900 Y108.29900 Z26.00000 F20000.00000
G0 X110.54200 Y143.45799 Z26.00000 F20000.00000
G0 X110.54200 Y143.45799 Z25.80000 F20000.00000
; Layers: 1022
G0 X110.54200 Y143.45799 Z25.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.54200 Y131.12700 Z25.80000 E0.40692 F2400.00000
G1 X122.87600 Y131.12700 Z25.80000 E0.40702 F2400.00000
G1 X122.87600 Y143.45799 Z25.80000 E0.40692 F2400.00000
G1 X110.54200 Y143.45799 Z25.80000 E0.40702 F2400.00000
G1 X110.54200 Y140.74855 Z25.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1023
G0 X110.54200 Y143.45799 Z26.20000 F20000.00000
G0 X145.45799 Y143.45799 Z26.20000 F20000.00000
G0 X145.45799 Y143.45799 Z26.00000 F20000.00000
G0 X145.45799 Y143.45799 Z25.80000 F20000.00000
; Layers: 1024
G0 X145.45799 Y143.45799 Z25.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.12700 Y143.45799 Z25.80000 E0.40692 F2400.00000
G1 X133.12700 Y131.12700 Z25.80000 E0.40692 F2400.00000
G1 X145.45799 Y131.12700 Z25.80000 E0.40692 F2400.00000
G1 X145.45799 Y143.45799 Z25.80000 E0.40692 F2400.00000
G1 X142.74855 Y143.45799 Z25.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1025
G0 X145.45799 Y143.45799 Z26.20000 F20000.00000
G0 X145.45799 Y108.54200 Z26.20000 F20000.00000
G0 X145.45799 Y108.54200 Z26.00000 F20000.00000
G0 X145.45799 Y108.54200 Z25.80000 F20000.00000
; Layers: 1026
G0 X145.45799 Y108.54200 Z25.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.45799 Y120.87600 Z25.80000 E0.40702 F2400.00000
G1 X133.12700 Y120.87600 Z25.80000 E0.40692 F2400.00000
G1 X133.12700 Y108.54200 Z25.80000 E0.40702 F2400.00000
G1 X145.45799 Y108.54200 Z25.80000 E0.40692 F2400.00000
G1 X145.45799 Y111.25145 Z25.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1027
G0 X145.45799 Y108.54200 Z26.20000 F20000.00000
G0 X110.54200 Y108.54200 Z26.20000 F20000.00000
G0 X110.54200 Y108.54200 Z26.00000 F20000.00000
G0 X110.54200 Y108.54200 Z25.80000 F20000.00000
; Layers: 1028
G0 X110.54200 Y108.54200 Z25.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.87600 Y108.54200 Z25.80000 E0.40702 F2400.00000
G1 X122.87600 Y120.87600 Z25.80000 E0.40702 F2400.00000
G1 X110.54200 Y120.87600 Z25.80000 E0.40702 F2400.00000
G1 X110.54200 Y108.54200 Z25.80000 E0.40702 F2400.00000
G1 X113.25145 Y108.54200 Z25.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1029
G0 X110.54200 Y108.54200 Z26.20000 F20000.00000
G0 X110.78400 Y143.21600 Z26.20000 F20000.00000
G0 X110.78400 Y143.21600 Z26.00000 F20000.00000
; Layers: 1030
G0 X110.78400 Y143.21600 Z26.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.78400 Y130.88499 Z26.00000 E0.40692 F2400.00000
G1 X123.11900 Y130.88499 Z26.00000 E0.40706 F2400.00000
G1 X123.11900 Y143.21600 Z26.00000 E0.40692 F2400.00000
G1 X110.78400 Y143.21600 Z26.00000 E0.40706 F2400.00000
G1 X110.78400 Y140.50656 Z26.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1031
G0 X110.78400 Y143.21600 Z26.40000 F20000.00000
G0 X145.21600 Y143.21600 Z26.40000 F20000.00000
G0 X145.21600 Y143.21600 Z26.20000 F20000.00000
G0 X145.21600 Y143.21600 Z26.00000 F20000.00000
; Layers: 1032
G0 X145.21600 Y143.21600 Z26.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.88499 Y143.21600 Z26.00000 E0.40692 F2400.00000
G1 X132.88499 Y130.88499 Z26.00000 E0.40692 F2400.00000
G1 X145.21600 Y130.88499 Z26.00000 E0.40692 F2400.00000
G1 X145.21600 Y143.21600 Z26.00000 E0.40692 F2400.00000
G1 X142.50656 Y143.21600 Z26.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1033
G0 X145.21600 Y143.21600 Z26.40000 F20000.00000
G0 X145.21600 Y108.78400 Z26.40000 F20000.00000
G0 X145.21600 Y108.78400 Z26.20000 F20000.00000
G0 X145.21600 Y108.78400 Z26.00000 F20000.00000
; Layers: 1034
G0 X145.21600 Y108.78400 Z26.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.21600 Y121.11900 Z26.00000 E0.40706 F2400.00000
G1 X132.88499 Y121.11900 Z26.00000 E0.40692 F2400.00000
G1 X132.88499 Y108.78400 Z26.00000 E0.40706 F2400.00000
G1 X145.21600 Y108.78400 Z26.00000 E0.40692 F2400.00000
G1 X145.21600 Y111.49344 Z26.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1035
G0 X145.21600 Y108.78400 Z26.40000 F20000.00000
G0 X110.78400 Y108.78400 Z26.40000 F20000.00000
G0 X110.78400 Y108.78400 Z26.20000 F20000.00000
G0 X110.78400 Y108.78400 Z26.00000 F20000.00000
; Layers: 1036
G0 X110.78400 Y108.78400 Z26.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.11900 Y108.78400 Z26.00000 E0.40706 F2400.00000
G1 X123.11900 Y121.11900 Z26.00000 E0.40706 F2400.00000
G1 X110.78400 Y121.11900 Z26.00000 E0.40706 F2400.00000
G1 X110.78400 Y108.78400 Z26.00000 E0.40706 F2400.00000
G1 X113.49344 Y108.78400 Z26.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1037
G0 X110.78400 Y108.78400 Z26.40000 F20000.00000
G0 X111.02700 Y142.97301 Z26.40000 F20000.00000
G0 X111.02700 Y142.97301 Z26.20000 F20000.00000
; Layers: 1038
G0 X111.02700 Y142.97301 Z26.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.02700 Y130.64200 Z26.20000 E0.40692 F2400.00000
G1 X123.36200 Y130.64200 Z26.20000 E0.40705 F2400.00000
G1 X123.36200 Y142.97301 Z26.20000 E0.40692 F2400.00000
G1 X111.02700 Y142.97301 Z26.20000 E0.40705 F2400.00000
G1 X111.02700 Y140.26356 Z26.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1039
G0 X111.02700 Y142.97301 Z26.60000 F20000.00000
G0 X144.97301 Y142.97301 Z26.60000 F20000.00000
G0 X144.97301 Y142.97301 Z26.40000 F20000.00000
G0 X144.97301 Y142.97301 Z26.20000 F20000.00000
; Layers: 1040
G0 X144.97301 Y142.97301 Z26.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.64200 Y142.97301 Z26.20000 E0.40692 F2400.00000
G1 X132.64200 Y130.64200 Z26.20000 E0.40692 F2400.00000
G1 X144.97301 Y130.64200 Z26.20000 E0.40692 F2400.00000
G1 X144.97301 Y142.97301 Z26.20000 E0.40692 F2400.00000
G1 X142.26356 Y142.97301 Z26.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1041
G0 X144.97301 Y142.97301 Z26.60000 F20000.00000
G0 X144.97301 Y109.02700 Z26.60000 F20000.00000
G0 X144.97301 Y109.02700 Z26.40000 F20000.00000
G0 X144.97301 Y109.02700 Z26.20000 F20000.00000
; Layers: 1042
G0 X144.97301 Y109.02700 Z26.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.97301 Y121.36200 Z26.20000 E0.40705 F2400.00000
G1 X132.64200 Y121.36200 Z26.20000 E0.40692 F2400.00000
G1 X132.64200 Y109.02700 Z26.20000 E0.40705 F2400.00000
G1 X144.97301 Y109.02700 Z26.20000 E0.40692 F2400.00000
G1 X144.97301 Y111.73645 Z26.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1043
G0 X144.97301 Y109.02700 Z26.60000 F20000.00000
G0 X111.02700 Y109.02700 Z26.60000 F20000.00000
G0 X111.02700 Y109.02700 Z26.40000 F20000.00000
G0 X111.02700 Y109.02700 Z26.20000 F20000.00000
; Layers: 1044
G0 X111.02700 Y109.02700 Z26.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.36200 Y109.02700 Z26.20000 E0.40705 F2400.00000
G1 X123.36200 Y121.36200 Z26.20000 E0.40705 F2400.00000
G1 X111.02700 Y121.36200 Z26.20000 E0.40705 F2400.00000
G1 X111.02700 Y109.02700 Z26.20000 E0.40705 F2400.00000
G1 X113.73645 Y109.02700 Z26.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1045
G0 X111.02700 Y109.02700 Z26.60000 F20000.00000
G0 X111.27000 Y142.73000 Z26.60000 F20000.00000
G0 X111.27000 Y142.73000 Z26.40000 F20000.00000
; Layers: 1046
G0 X111.27000 Y142.73000 Z26.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.27000 Y130.39900 Z26.40000 E0.40692 F2400.00000
G1 X123.60500 Y130.39900 Z26.40000 E0.40706 F2400.00000
G1 X123.60500 Y142.73000 Z26.40000 E0.40692 F2400.00000
G1 X111.27000 Y142.73000 Z26.40000 E0.40706 F2400.00000
G1 X111.27000 Y140.02055 Z26.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1047
G0 X111.27000 Y142.73000 Z26.80000 F20000.00000
G0 X144.73000 Y142.73000 Z26.80000 F20000.00000
G0 X144.73000 Y142.73000 Z26.60000 F20000.00000
G0 X144.73000 Y142.73000 Z26.40000 F20000.00000
; Layers: 1048
G0 X144.73000 Y142.73000 Z26.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.39900 Y142.73000 Z26.40000 E0.40692 F2400.00000
G1 X132.39900 Y130.39900 Z26.40000 E0.40692 F2400.00000
G1 X144.73000 Y130.39900 Z26.40000 E0.40692 F2400.00000
G1 X144.73000 Y142.73000 Z26.40000 E0.40692 F2400.00000
G1 X142.02055 Y142.73000 Z26.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1049
G0 X144.73000 Y142.73000 Z26.80000 F20000.00000
G0 X144.73000 Y109.27000 Z26.80000 F20000.00000
G0 X144.73000 Y109.27000 Z26.60000 F20000.00000
G0 X144.73000 Y109.27000 Z26.40000 F20000.00000
; Layers: 1050
G0 X144.73000 Y109.27000 Z26.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.73000 Y121.60500 Z26.40000 E0.40706 F2400.00000
G1 X132.39900 Y121.60500 Z26.40000 E0.40692 F2400.00000
G1 X132.39900 Y109.27000 Z26.40000 E0.40706 F2400.00000
G1 X144.73000 Y109.27000 Z26.40000 E0.40692 F2400.00000
G1 X144.73000 Y111.97944 Z26.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1051
G0 X144.73000 Y109.27000 Z26.80000 F20000.00000
G0 X111.27000 Y109.27000 Z26.80000 F20000.00000
G0 X111.27000 Y109.27000 Z26.60000 F20000.00000
G0 X111.27000 Y109.27000 Z26.40000 F20000.00000
; Layers: 1052
G0 X111.27000 Y109.27000 Z26.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.60500 Y109.27000 Z26.40000 E0.40706 F2400.00000
G1 X123.60500 Y121.60500 Z26.40000 E0.40706 F2400.00000
G1 X111.27000 Y121.60500 Z26.40000 E0.40706 F2400.00000
G1 X111.27000 Y109.27000 Z26.40000 E0.40706 F2400.00000
G1 X113.97944 Y109.27000 Z26.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1053
G0 X111.27000 Y109.27000 Z26.80000 F20000.00000
G0 X111.51200 Y142.48801 Z26.80000 F20000.00000
G0 X111.51200 Y142.48801 Z26.60000 F20000.00000
; Layers: 1054
G0 X111.51200 Y142.48801 Z26.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.51200 Y130.15700 Z26.60000 E0.40692 F2400.00000
G1 X123.84700 Y130.15700 Z26.60000 E0.40705 F2400.00000
G1 X123.84700 Y142.48801 Z26.60000 E0.40692 F2400.00000
G1 X111.51200 Y142.48801 Z26.60000 E0.40705 F2400.00000
G1 X111.51200 Y139.77856 Z26.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1055
G0 X111.51200 Y142.48801 Z27.00000 F20000.00000
G0 X144.48801 Y142.48801 Z27.00000 F20000.00000
G0 X144.48801 Y142.48801 Z26.80000 F20000.00000
G0 X144.48801 Y142.48801 Z26.60000 F20000.00000
; Layers: 1056
G0 X144.48801 Y142.48801 Z26.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.15700 Y142.48801 Z26.60000 E0.40692 F2400.00000
G1 X132.15700 Y130.15700 Z26.60000 E0.40692 F2400.00000
G1 X144.48801 Y130.15700 Z26.60000 E0.40692 F2400.00000
G1 X144.48801 Y142.48801 Z26.60000 E0.40692 F2400.00000
G1 X141.77856 Y142.48801 Z26.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1057
G0 X144.48801 Y142.48801 Z27.00000 F20000.00000
G0 X144.48801 Y109.51200 Z27.00000 F20000.00000
G0 X144.48801 Y109.51200 Z26.80000 F20000.00000
G0 X144.48801 Y109.51200 Z26.60000 F20000.00000
; Layers: 1058
G0 X144.48801 Y109.51200 Z26.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.48801 Y121.84700 Z26.60000 E0.40705 F2400.00000
G1 X132.15700 Y121.84700 Z26.60000 E0.40692 F2400.00000
G1 X132.15700 Y109.51200 Z26.60000 E0.40705 F2400.00000
G1 X144.48801 Y109.51200 Z26.60000 E0.40692 F2400.00000
G1 X144.48801 Y112.22145 Z26.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1059
G0 X144.48801 Y109.51200 Z27.00000 F20000.00000
G0 X111.51200 Y109.51200 Z27.00000 F20000.00000
G0 X111.51200 Y109.51200 Z26.80000 F20000.00000
G0 X111.51200 Y109.51200 Z26.60000 F20000.00000
; Layers: 1060
G0 X111.51200 Y109.51200 Z26.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.84700 Y109.51200 Z26.60000 E0.40705 F2400.00000
G1 X123.84700 Y121.84700 Z26.60000 E0.40705 F2400.00000
G1 X111.51200 Y121.84700 Z26.60000 E0.40705 F2400.00000
G1 X111.51200 Y109.51200 Z26.60000 E0.40705 F2400.00000
G1 X114.22145 Y109.51200 Z26.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1061
G0 X111.51200 Y109.51200 Z27.00000 F20000.00000
G0 X111.75500 Y142.24500 Z27.00000 F20000.00000
G0 X111.75500 Y142.24500 Z26.80000 F20000.00000
; Layers: 1062
G0 X111.75500 Y142.24500 Z26.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.75500 Y129.91400 Z26.80000 E0.40692 F2400.00000
G1 X124.09000 Y129.91400 Z26.80000 E0.40705 F2400.00000
G1 X124.09000 Y142.24500 Z26.80000 E0.40692 F2400.00000
G1 X111.75500 Y142.24500 Z26.80000 E0.40705 F2400.00000
G1 X111.75500 Y139.53555 Z26.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1063
G0 X111.75500 Y142.24500 Z27.20000 F20000.00000
G0 X144.24500 Y142.24500 Z27.20000 F20000.00000
G0 X144.24500 Y142.24500 Z27.00000 F20000.00000
G0 X144.24500 Y142.24500 Z26.80000 F20000.00000
; Layers: 1064
G0 X144.24500 Y142.24500 Z26.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.91400 Y142.24500 Z26.80000 E0.40692 F2400.00000
G1 X131.91400 Y129.91400 Z26.80000 E0.40692 F2400.00000
G1 X144.24500 Y129.91400 Z26.80000 E0.40692 F2400.00000
G1 X144.24500 Y142.24500 Z26.80000 E0.40692 F2400.00000
G1 X141.53555 Y142.24500 Z26.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1065
G0 X144.24500 Y142.24500 Z27.20000 F20000.00000
G0 X144.24500 Y109.75500 Z27.20000 F20000.00000
G0 X144.24500 Y109.75500 Z27.00000 F20000.00000
G0 X144.24500 Y109.75500 Z26.80000 F20000.00000
; Layers: 1066
G0 X144.24500 Y109.75500 Z26.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.24500 Y122.09000 Z26.80000 E0.40705 F2400.00000
G1 X131.91400 Y122.09000 Z26.80000 E0.40692 F2400.00000
G1 X131.91400 Y109.75500 Z26.80000 E0.40705 F2400.00000
G1 X144.24500 Y109.75500 Z26.80000 E0.40692 F2400.00000
G1 X144.24500 Y112.46444 Z26.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1067
G0 X144.24500 Y109.75500 Z27.20000 F20000.00000
G0 X111.75500 Y109.75500 Z27.20000 F20000.00000
G0 X111.75500 Y109.75500 Z27.00000 F20000.00000
G0 X111.75500 Y109.75500 Z26.80000 F20000.00000
; Layers: 1068
G0 X111.75500 Y109.75500 Z26.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.09000 Y109.75500 Z26.80000 E0.40705 F2400.00000
G1 X124.09000 Y122.09000 Z26.80000 E0.40705 F2400.00000
G1 X111.75500 Y122.09000 Z26.80000 E0.40705 F2400.00000
G1 X111.75500 Y109.75500 Z26.80000 E0.40705 F2400.00000
G1 X114.46444 Y109.75500 Z26.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1069
G0 X111.75500 Y109.75500 Z27.20000 F20000.00000
G0 X111.99800 Y142.00200 Z27.20000 F20000.00000
G0 X111.99800 Y142.00200 Z27.00000 F20000.00000
; Layers: 1070
G0 X111.99800 Y142.00200 Z27.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.99800 Y129.67101 Z27.00000 E0.40692 F2400.00000
G1 X124.33300 Y129.67101 Z27.00000 E0.40705 F2400.00000
G1 X124.33300 Y142.00200 Z27.00000 E0.40692 F2400.00000
G1 X111.99800 Y142.00200 Z27.00000 E0.40705 F2400.00000
G1 X111.99800 Y139.29255 Z27.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1071
G0 X111.99800 Y142.00200 Z27.40000 F20000.00000
G0 X144.00200 Y142.00200 Z27.40000 F20000.00000
G0 X144.00200 Y142.00200 Z27.20000 F20000.00000
G0 X144.00200 Y142.00200 Z27.00000 F20000.00000
; Layers: 1072
G0 X144.00200 Y142.00200 Z27.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.67101 Y142.00200 Z27.00000 E0.40692 F2400.00000
G1 X131.67101 Y129.67101 Z27.00000 E0.40692 F2400.00000
G1 X144.00200 Y129.67101 Z27.00000 E0.40692 F2400.00000
G1 X144.00200 Y142.00200 Z27.00000 E0.40692 F2400.00000
G1 X141.29255 Y142.00200 Z27.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1073
G0 X144.00200 Y142.00200 Z27.40000 F20000.00000
G0 X144.00200 Y109.99800 Z27.40000 F20000.00000
G0 X144.00200 Y109.99800 Z27.20000 F20000.00000
G0 X144.00200 Y109.99800 Z27.00000 F20000.00000
; Layers: 1074
G0 X144.00200 Y109.99800 Z27.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.00200 Y122.33300 Z27.00000 E0.40705 F2400.00000
G1 X131.67101 Y122.33300 Z27.00000 E0.40692 F2400.00000
G1 X131.67101 Y109.99800 Z27.00000 E0.40705 F2400.00000
G1 X144.00200 Y109.99800 Z27.00000 E0.40692 F2400.00000
G1 X144.00200 Y112.70745 Z27.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1075
G0 X144.00200 Y109.99800 Z27.40000 F20000.00000
G0 X111.99800 Y109.99800 Z27.40000 F20000.00000
G0 X111.99800 Y109.99800 Z27.20000 F20000.00000
G0 X111.99800 Y109.99800 Z27.00000 F20000.00000
; Layers: 1076
G0 X111.99800 Y109.99800 Z27.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.33300 Y109.99800 Z27.00000 E0.40705 F2400.00000
G1 X124.33300 Y122.33300 Z27.00000 E0.40705 F2400.00000
G1 X111.99800 Y122.33300 Z27.00000 E0.40705 F2400.00000
G1 X111.99800 Y109.99800 Z27.00000 E0.40705 F2400.00000
G1 X114.70745 Y109.99800 Z27.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1077
G0 X111.99800 Y109.99800 Z27.40000 F20000.00000
G0 X112.24000 Y141.75999 Z27.40000 F20000.00000
G0 X112.24000 Y141.75999 Z27.20000 F20000.00000
; Layers: 1078
G0 X112.24000 Y141.75999 Z27.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.24000 Y129.42900 Z27.20000 E0.40692 F2400.00000
G1 X124.57600 Y129.42900 Z27.20000 E0.40709 F2400.00000
G1 X124.57600 Y141.75999 Z27.20000 E0.40692 F2400.00000
G1 X112.24000 Y141.75999 Z27.20000 E0.40709 F2400.00000
G1 X112.24000 Y139.05055 Z27.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1079
G0 X112.24000 Y141.75999 Z27.60000 F20000.00000
G0 X143.75999 Y141.75999 Z27.60000 F20000.00000
G0 X143.75999 Y141.75999 Z27.40000 F20000.00000
G0 X143.75999 Y141.75999 Z27.20000 F20000.00000
; Layers: 1080
G0 X143.75999 Y141.75999 Z27.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.42900 Y141.75999 Z27.20000 E0.40692 F2400.00000
G1 X131.42900 Y129.42900 Z27.20000 E0.40692 F2400.00000
G1 X143.75999 Y129.42900 Z27.20000 E0.40692 F2400.00000
G1 X143.75999 Y141.75999 Z27.20000 E0.40692 F2400.00000
G1 X141.05055 Y141.75999 Z27.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1081
G0 X143.75999 Y141.75999 Z27.60000 F20000.00000
G0 X143.75999 Y110.24000 Z27.60000 F20000.00000
G0 X143.75999 Y110.24000 Z27.40000 F20000.00000
G0 X143.75999 Y110.24000 Z27.20000 F20000.00000
; Layers: 1082
G0 X143.75999 Y110.24000 Z27.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.75999 Y122.57600 Z27.20000 E0.40709 F2400.00000
G1 X131.42900 Y122.57600 Z27.20000 E0.40692 F2400.00000
G1 X131.42900 Y110.24000 Z27.20000 E0.40709 F2400.00000
G1 X143.75999 Y110.24000 Z27.20000 E0.40692 F2400.00000
G1 X143.75999 Y112.94945 Z27.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1083
G0 X143.75999 Y110.24000 Z27.60000 F20000.00000
G0 X112.24000 Y110.24000 Z27.60000 F20000.00000
G0 X112.24000 Y110.24000 Z27.40000 F20000.00000
G0 X112.24000 Y110.24000 Z27.20000 F20000.00000
; Layers: 1084
G0 X112.24000 Y110.24000 Z27.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.57600 Y110.24000 Z27.20000 E0.40709 F2400.00000
G1 X124.57600 Y122.57600 Z27.20000 E0.40709 F2400.00000
G1 X112.24000 Y122.57600 Z27.20000 E0.40709 F2400.00000
G1 X112.24000 Y110.24000 Z27.20000 E0.40709 F2400.00000
G1 X114.94945 Y110.24000 Z27.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1085
G0 X112.24000 Y110.24000 Z27.60000 F20000.00000
G0 X112.48300 Y141.51700 Z27.60000 F20000.00000
G0 X112.48300 Y141.51700 Z27.40000 F20000.00000
; Layers: 1086
G0 X112.48300 Y141.51700 Z27.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.48300 Y129.18600 Z27.40000 E0.40692 F2400.00000
G1 X124.81900 Y129.18600 Z27.40000 E0.40709 F2400.00000
G1 X124.81900 Y141.51700 Z27.40000 E0.40692 F2400.00000
G1 X112.48300 Y141.51700 Z27.40000 E0.40709 F2400.00000
G1 X112.48300 Y138.80755 Z27.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1087
G0 X112.48300 Y141.51700 Z27.80000 F20000.00000
G0 X143.51700 Y141.51700 Z27.80000 F20000.00000
G0 X143.51700 Y141.51700 Z27.60000 F20000.00000
G0 X143.51700 Y141.51700 Z27.40000 F20000.00000
; Layers: 1088
G0 X143.51700 Y141.51700 Z27.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.18600 Y141.51700 Z27.40000 E0.40692 F2400.00000
G1 X131.18600 Y129.18600 Z27.40000 E0.40692 F2400.00000
G1 X143.51700 Y129.18600 Z27.40000 E0.40692 F2400.00000
G1 X143.51700 Y141.51700 Z27.40000 E0.40692 F2400.00000
G1 X140.80755 Y141.51700 Z27.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1089
G0 X143.51700 Y141.51700 Z27.80000 F20000.00000
G0 X143.51700 Y110.48300 Z27.80000 F20000.00000
G0 X143.51700 Y110.48300 Z27.60000 F20000.00000
G0 X143.51700 Y110.48300 Z27.40000 F20000.00000
; Layers: 1090
G0 X143.51700 Y110.48300 Z27.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.51700 Y122.81900 Z27.40000 E0.40709 F2400.00000
G1 X131.18600 Y122.81900 Z27.40000 E0.40692 F2400.00000
G1 X131.18600 Y110.48300 Z27.40000 E0.40709 F2400.00000
G1 X143.51700 Y110.48300 Z27.40000 E0.40692 F2400.00000
G1 X143.51700 Y113.19245 Z27.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1091
G0 X143.51700 Y110.48300 Z27.80000 F20000.00000
G0 X112.48300 Y110.48300 Z27.80000 F20000.00000
G0 X112.48300 Y110.48300 Z27.60000 F20000.00000
G0 X112.48300 Y110.48300 Z27.40000 F20000.00000
; Layers: 1092
G0 X112.48300 Y110.48300 Z27.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.81900 Y110.48300 Z27.40000 E0.40709 F2400.00000
G1 X124.81900 Y122.81900 Z27.40000 E0.40709 F2400.00000
G1 X112.48300 Y122.81900 Z27.40000 E0.40709 F2400.00000
G1 X112.48300 Y110.48300 Z27.40000 E0.40709 F2400.00000
G1 X115.19245 Y110.48300 Z27.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1093
G0 X112.48300 Y110.48300 Z27.80000 F20000.00000
G0 X112.72600 Y141.27400 Z27.80000 F20000.00000
G0 X112.72600 Y141.27400 Z27.60000 F20000.00000
; Layers: 1094
G0 X112.72600 Y141.27400 Z27.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.72600 Y128.94299 Z27.60000 E0.40692 F2400.00000
G1 X125.06200 Y128.94299 Z27.60000 E0.40709 F2400.00000
G1 X125.06200 Y141.27400 Z27.60000 E0.40692 F2400.00000
G1 X112.72600 Y141.27400 Z27.60000 E0.40709 F2400.00000
G1 X112.72600 Y138.56455 Z27.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1095
G0 X112.72600 Y141.27400 Z28.00000 F20000.00000
G0 X143.27400 Y141.27400 Z28.00000 F20000.00000
G0 X143.27400 Y141.27400 Z27.80000 F20000.00000
G0 X143.27400 Y141.27400 Z27.60000 F20000.00000
; Layers: 1096
G0 X143.27400 Y141.27400 Z27.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.94299 Y141.27400 Z27.60000 E0.40692 F2400.00000
G1 X130.94299 Y128.94299 Z27.60000 E0.40692 F2400.00000
G1 X143.27400 Y128.94299 Z27.60000 E0.40692 F2400.00000
G1 X143.27400 Y141.27400 Z27.60000 E0.40692 F2400.00000
G1 X140.56455 Y141.27400 Z27.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1097
G0 X143.27400 Y141.27400 Z28.00000 F20000.00000
G0 X143.27400 Y110.72600 Z28.00000 F20000.00000
G0 X143.27400 Y110.72600 Z27.80000 F20000.00000
G0 X143.27400 Y110.72600 Z27.60000 F20000.00000
; Layers: 1098
G0 X143.27400 Y110.72600 Z27.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.27400 Y123.06200 Z27.60000 E0.40709 F2400.00000
G1 X130.94299 Y123.06200 Z27.60000 E0.40692 F2400.00000
G1 X130.94299 Y110.72600 Z27.60000 E0.40709 F2400.00000
G1 X143.27400 Y110.72600 Z27.60000 E0.40692 F2400.00000
G1 X143.27400 Y113.43545 Z27.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1099
G0 X143.27400 Y110.72600 Z28.00000 F20000.00000
G0 X112.72600 Y110.72600 Z28.00000 F20000.00000
G0 X112.72600 Y110.72600 Z27.80000 F20000.00000
G0 X112.72600 Y110.72600 Z27.60000 F20000.00000
; Layers: 1100
G0 X112.72600 Y110.72600 Z27.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.06200 Y110.72600 Z27.60000 E0.40709 F2400.00000
G1 X125.06200 Y123.06200 Z27.60000 E0.40709 F2400.00000
G1 X112.72600 Y123.06200 Z27.60000 E0.40709 F2400.00000
G1 X112.72600 Y110.72600 Z27.60000 E0.40709 F2400.00000
G1 X115.43545 Y110.72600 Z27.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1101
G0 X112.72600 Y110.72600 Z28.00000 F20000.00000
G0 X112.96900 Y141.03101 Z28.00000 F20000.00000
G0 X112.96900 Y141.03101 Z27.80000 F20000.00000
; Layers: 1102
G0 X112.96900 Y141.03101 Z27.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.96900 Y128.70000 Z27.80000 E0.40692 F2400.00000
G1 X125.30500 Y128.70000 Z27.80000 E0.40709 F2400.00000
G1 X125.30500 Y141.03101 Z27.80000 E0.40692 F2400.00000
G1 X112.96900 Y141.03101 Z27.80000 E0.40709 F2400.00000
G1 X112.96900 Y138.32156 Z27.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1103
G0 X112.96900 Y141.03101 Z28.20000 F20000.00000
G0 X143.03101 Y141.03101 Z28.20000 F20000.00000
G0 X143.03101 Y141.03101 Z28.00000 F20000.00000
G0 X143.03101 Y141.03101 Z27.80000 F20000.00000
; Layers: 1104
G0 X143.03101 Y141.03101 Z27.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.70000 Y141.03101 Z27.80000 E0.40692 F2400.00000
G1 X130.70000 Y128.70000 Z27.80000 E0.40692 F2400.00000
G1 X143.03101 Y128.70000 Z27.80000 E0.40692 F2400.00000
G1 X143.03101 Y141.03101 Z27.80000 E0.40692 F2400.00000
G1 X140.32156 Y141.03101 Z27.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1105
G0 X143.03101 Y141.03101 Z28.20000 F20000.00000
G0 X143.03101 Y110.96900 Z28.20000 F20000.00000
G0 X143.03101 Y110.96900 Z28.00000 F20000.00000
G0 X143.03101 Y110.96900 Z27.80000 F20000.00000
; Layers: 1106
G0 X143.03101 Y110.96900 Z27.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.03101 Y123.30500 Z27.80000 E0.40709 F2400.00000
G1 X130.70000 Y123.30500 Z27.80000 E0.40692 F2400.00000
G1 X130.70000 Y110.96900 Z27.80000 E0.40709 F2400.00000
G1 X143.03101 Y110.96900 Z27.80000 E0.40692 F2400.00000
G1 X143.03101 Y113.67845 Z27.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1107
G0 X143.03101 Y110.96900 Z28.20000 F20000.00000
G0 X112.96900 Y110.96900 Z28.20000 F20000.00000
G0 X112.96900 Y110.96900 Z28.00000 F20000.00000
G0 X112.96900 Y110.96900 Z27.80000 F20000.00000
; Layers: 1108
G0 X112.96900 Y110.96900 Z27.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.30500 Y110.96900 Z27.80000 E0.40709 F2400.00000
G1 X125.30500 Y123.30500 Z27.80000 E0.40709 F2400.00000
G1 X112.96900 Y123.30500 Z27.80000 E0.40709 F2400.00000
G1 X112.96900 Y110.96900 Z27.80000 E0.40709 F2400.00000
G1 X115.67845 Y110.96900 Z27.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1109
G0 X112.96900 Y110.96900 Z28.20000 F20000.00000
G0 X113.21100 Y140.78900 Z28.20000 F20000.00000
G0 X113.21100 Y140.78900 Z28.00000 F20000.00000
; Layers: 1110
G0 X113.21100 Y140.78900 Z28.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.21100 Y128.45799 Z28.00000 E0.40692 F2400.00000
G1 X125.54700 Y128.45799 Z28.00000 E0.40709 F2400.00000
G1 X125.54700 Y140.78900 Z28.00000 E0.40692 F2400.00000
G1 X113.21100 Y140.78900 Z28.00000 E0.40709 F2400.00000
G1 X113.21100 Y138.07955 Z28.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1111
G0 X113.21100 Y140.78900 Z28.40000 F20000.00000
G0 X142.78900 Y140.78900 Z28.40000 F20000.00000
G0 X142.78900 Y140.78900 Z28.20000 F20000.00000
G0 X142.78900 Y140.78900 Z28.00000 F20000.00000
; Layers: 1112
G0 X142.78900 Y140.78900 Z28.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.45799 Y140.78900 Z28.00000 E0.40692 F2400.00000
G1 X130.45799 Y128.45799 Z28.00000 E0.40692 F2400.00000
G1 X142.78900 Y128.45799 Z28.00000 E0.40692 F2400.00000
G1 X142.78900 Y140.78900 Z28.00000 E0.40692 F2400.00000
G1 X140.07955 Y140.78900 Z28.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1113
G0 X142.78900 Y140.78900 Z28.40000 F20000.00000
G0 X142.78900 Y111.21100 Z28.40000 F20000.00000
G0 X142.78900 Y111.21100 Z28.20000 F20000.00000
G0 X142.78900 Y111.21100 Z28.00000 F20000.00000
; Layers: 1114
G0 X142.78900 Y111.21100 Z28.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.78900 Y123.54700 Z28.00000 E0.40709 F2400.00000
G1 X130.45799 Y123.54700 Z28.00000 E0.40692 F2400.00000
G1 X130.45799 Y111.21100 Z28.00000 E0.40709 F2400.00000
G1 X142.78900 Y111.21100 Z28.00000 E0.40692 F2400.00000
G1 X142.78900 Y113.92045 Z28.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1115
G0 X142.78900 Y111.21100 Z28.40000 F20000.00000
G0 X113.21100 Y111.21100 Z28.40000 F20000.00000
G0 X113.21100 Y111.21100 Z28.20000 F20000.00000
G0 X113.21100 Y111.21100 Z28.00000 F20000.00000
; Layers: 1116
G0 X113.21100 Y111.21100 Z28.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.54700 Y111.21100 Z28.00000 E0.40709 F2400.00000
G1 X125.54700 Y123.54700 Z28.00000 E0.40709 F2400.00000
G1 X113.21100 Y123.54700 Z28.00000 E0.40709 F2400.00000
G1 X113.21100 Y111.21100 Z28.00000 E0.40709 F2400.00000
G1 X115.92045 Y111.21100 Z28.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1117
G0 X113.21100 Y111.21100 Z28.40000 F20000.00000
G0 X113.45400 Y140.54601 Z28.40000 F20000.00000
G0 X113.45400 Y140.54601 Z28.20000 F20000.00000
; Layers: 1118
G0 X113.45400 Y140.54601 Z28.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.45400 Y128.21500 Z28.20000 E0.40692 F2400.00000
G1 X125.79000 Y128.21500 Z28.20000 E0.40709 F2400.00000
G1 X125.79000 Y140.54601 Z28.20000 E0.40692 F2400.00000
G1 X113.45400 Y140.54601 Z28.20000 E0.40709 F2400.00000
G1 X113.45400 Y137.83656 Z28.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1119
G0 X113.45400 Y140.54601 Z28.60000 F20000.00000
G0 X142.54601 Y140.54601 Z28.60000 F20000.00000
G0 X142.54601 Y140.54601 Z28.40000 F20000.00000
G0 X142.54601 Y140.54601 Z28.20000 F20000.00000
; Layers: 1120
G0 X142.54601 Y140.54601 Z28.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.21500 Y140.54601 Z28.20000 E0.40692 F2400.00000
G1 X130.21500 Y128.21500 Z28.20000 E0.40692 F2400.00000
G1 X142.54601 Y128.21500 Z28.20000 E0.40692 F2400.00000
G1 X142.54601 Y140.54601 Z28.20000 E0.40692 F2400.00000
G1 X139.83656 Y140.54601 Z28.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1121
G0 X142.54601 Y140.54601 Z28.60000 F20000.00000
G0 X142.54601 Y111.45400 Z28.60000 F20000.00000
G0 X142.54601 Y111.45400 Z28.40000 F20000.00000
G0 X142.54601 Y111.45400 Z28.20000 F20000.00000
; Layers: 1122
G0 X142.54601 Y111.45400 Z28.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.54601 Y123.79000 Z28.20000 E0.40709 F2400.00000
G1 X130.21500 Y123.79000 Z28.20000 E0.40692 F2400.00000
G1 X130.21500 Y111.45400 Z28.20000 E0.40709 F2400.00000
G1 X142.54601 Y111.45400 Z28.20000 E0.40692 F2400.00000
G1 X142.54601 Y114.16345 Z28.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1123
G0 X142.54601 Y111.45400 Z28.60000 F20000.00000
G0 X113.45400 Y111.45400 Z28.60000 F20000.00000
G0 X113.45400 Y111.45400 Z28.40000 F20000.00000
G0 X113.45400 Y111.45400 Z28.20000 F20000.00000
; Layers: 1124
G0 X113.45400 Y111.45400 Z28.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.79000 Y111.45400 Z28.20000 E0.40709 F2400.00000
G1 X125.79000 Y123.79000 Z28.20000 E0.40709 F2400.00000
G1 X113.45400 Y123.79000 Z28.20000 E0.40709 F2400.00000
G1 X113.45400 Y111.45400 Z28.20000 E0.40709 F2400.00000
G1 X116.16345 Y111.45400 Z28.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1125
G0 X113.45400 Y111.45400 Z28.60000 F20000.00000
G0 X113.69700 Y140.30299 Z28.60000 F20000.00000
G0 X113.69700 Y140.30299 Z28.40000 F20000.00000
; Layers: 1126
G0 X113.69700 Y140.30299 Z28.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.69700 Y127.97200 Z28.40000 E0.40692 F2400.00000
G1 X126.03300 Y127.97200 Z28.40000 E0.40709 F2400.00000
G1 X126.03300 Y140.30299 Z28.40000 E0.40692 F2400.00000
G1 X113.69700 Y140.30299 Z28.40000 E0.40709 F2400.00000
G1 X113.69700 Y137.59355 Z28.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1127
G0 X113.69700 Y140.30299 Z28.80000 F20000.00000
G0 X142.30299 Y140.30299 Z28.80000 F20000.00000
G0 X142.30299 Y140.30299 Z28.60000 F20000.00000
G0 X142.30299 Y140.30299 Z28.40000 F20000.00000
; Layers: 1128
G0 X142.30299 Y140.30299 Z28.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.97200 Y140.30299 Z28.40000 E0.40692 F2400.00000
G1 X129.97200 Y127.97200 Z28.40000 E0.40692 F2400.00000
G1 X142.30299 Y127.97200 Z28.40000 E0.40692 F2400.00000
G1 X142.30299 Y140.30299 Z28.40000 E0.40692 F2400.00000
G1 X139.59355 Y140.30299 Z28.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1129
G0 X142.30299 Y140.30299 Z28.80000 F20000.00000
G0 X142.30299 Y111.69700 Z28.80000 F20000.00000
G0 X142.30299 Y111.69700 Z28.60000 F20000.00000
G0 X142.30299 Y111.69700 Z28.40000 F20000.00000
; Layers: 1130
G0 X142.30299 Y111.69700 Z28.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.30299 Y124.03300 Z28.40000 E0.40709 F2400.00000
G1 X129.97200 Y124.03300 Z28.40000 E0.40692 F2400.00000
G1 X129.97200 Y111.69700 Z28.40000 E0.40709 F2400.00000
G1 X142.30299 Y111.69700 Z28.40000 E0.40692 F2400.00000
G1 X142.30299 Y114.40645 Z28.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1131
G0 X142.30299 Y111.69700 Z28.80000 F20000.00000
G0 X113.69700 Y111.69700 Z28.80000 F20000.00000
G0 X113.69700 Y111.69700 Z28.60000 F20000.00000
G0 X113.69700 Y111.69700 Z28.40000 F20000.00000
; Layers: 1132
G0 X113.69700 Y111.69700 Z28.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.03300 Y111.69700 Z28.40000 E0.40709 F2400.00000
G1 X126.03300 Y124.03300 Z28.40000 E0.40709 F2400.00000
G1 X113.69700 Y124.03300 Z28.40000 E0.40709 F2400.00000
G1 X113.69700 Y111.69700 Z28.40000 E0.40709 F2400.00000
G1 X116.40645 Y111.69700 Z28.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1133
G0 X113.69700 Y111.69700 Z28.80000 F20000.00000
G0 X113.93900 Y140.06100 Z28.80000 F20000.00000
G0 X113.93900 Y140.06100 Z28.60000 F20000.00000
; Layers: 1134
G0 X113.93900 Y140.06100 Z28.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.93900 Y127.73000 Z28.60000 E0.40692 F2400.00000
G1 X126.27600 Y127.73000 Z28.60000 E0.40712 F2400.00000
G1 X126.27600 Y140.06100 Z28.60000 E0.40692 F2400.00000
G1 X113.93900 Y140.06100 Z28.60000 E0.40712 F2400.00000
G1 X113.93900 Y137.35156 Z28.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1135
G0 X113.93900 Y140.06100 Z29.00000 F20000.00000
G0 X142.06100 Y140.06100 Z29.00000 F20000.00000
G0 X142.06100 Y140.06100 Z28.80000 F20000.00000
G0 X142.06100 Y140.06100 Z28.60000 F20000.00000
; Layers: 1136
G0 X142.06100 Y140.06100 Z28.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.73000 Y140.06100 Z28.60000 E0.40692 F2400.00000
G1 X129.73000 Y127.73000 Z28.60000 E0.40692 F2400.00000
G1 X142.06100 Y127.73000 Z28.60000 E0.40692 F2400.00000
G1 X142.06100 Y140.06100 Z28.60000 E0.40692 F2400.00000
G1 X139.35156 Y140.06100 Z28.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1137
G0 X142.06100 Y140.06100 Z29.00000 F20000.00000
G0 X142.06100 Y111.93900 Z29.00000 F20000.00000
G0 X142.06100 Y111.93900 Z28.80000 F20000.00000
G0 X142.06100 Y111.93900 Z28.60000 F20000.00000
; Layers: 1138
G0 X142.06100 Y111.93900 Z28.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.06100 Y124.27600 Z28.60000 E0.40712 F2400.00000
G1 X129.73000 Y124.27600 Z28.60000 E0.40692 F2400.00000
G1 X129.73000 Y111.93900 Z28.60000 E0.40712 F2400.00000
G1 X142.06100 Y111.93900 Z28.60000 E0.40692 F2400.00000
G1 X142.06100 Y114.64845 Z28.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1139
G0 X142.06100 Y111.93900 Z29.00000 F20000.00000
G0 X113.93900 Y111.93900 Z29.00000 F20000.00000
G0 X113.93900 Y111.93900 Z28.80000 F20000.00000
G0 X113.93900 Y111.93900 Z28.60000 F20000.00000
; Layers: 1140
G0 X113.93900 Y111.93900 Z28.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.27600 Y111.93900 Z28.60000 E0.40712 F2400.00000
G1 X126.27600 Y124.27600 Z28.60000 E0.40712 F2400.00000
G1 X113.93900 Y124.27600 Z28.60000 E0.40712 F2400.00000
G1 X113.93900 Y111.93900 Z28.60000 E0.40712 F2400.00000
G1 X116.64845 Y111.93900 Z28.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1141
G0 X113.93900 Y111.93900 Z29.00000 F20000.00000
G0 X114.18200 Y139.81799 Z29.00000 F20000.00000
G0 X114.18200 Y139.81799 Z28.80000 F20000.00000
; Layers: 1142
G0 X114.18200 Y139.81799 Z28.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.18200 Y127.48700 Z28.80000 E0.40692 F2400.00000
G1 X126.51900 Y127.48700 Z28.80000 E0.40712 F2400.00000
G1 X126.51900 Y139.81799 Z28.80000 E0.40692 F2400.00000
G1 X114.18200 Y139.81799 Z28.80000 E0.40712 F2400.00000
G1 X114.18200 Y137.10855 Z28.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1143
G0 X114.18200 Y139.81799 Z29.20000 F20000.00000
G0 X141.81799 Y139.81799 Z29.20000 F20000.00000
G0 X141.81799 Y139.81799 Z29.00000 F20000.00000
G0 X141.81799 Y139.81799 Z28.80000 F20000.00000
; Layers: 1144
G0 X141.81799 Y139.81799 Z28.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.48700 Y139.81799 Z28.80000 E0.40692 F2400.00000
G1 X129.48700 Y127.48700 Z28.80000 E0.40692 F2400.00000
G1 X141.81799 Y127.48700 Z28.80000 E0.40692 F2400.00000
G1 X141.81799 Y139.81799 Z28.80000 E0.40692 F2400.00000
G1 X139.10855 Y139.81799 Z28.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1145
G0 X141.81799 Y139.81799 Z29.20000 F20000.00000
G0 X141.81799 Y112.18200 Z29.20000 F20000.00000
G0 X141.81799 Y112.18200 Z29.00000 F20000.00000
G0 X141.81799 Y112.18200 Z28.80000 F20000.00000
; Layers: 1146
G0 X141.81799 Y112.18200 Z28.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.81799 Y124.51900 Z28.80000 E0.40712 F2400.00000
G1 X129.48700 Y124.51900 Z28.80000 E0.40692 F2400.00000
G1 X129.48700 Y112.18200 Z28.80000 E0.40712 F2400.00000
G1 X141.81799 Y112.18200 Z28.80000 E0.40692 F2400.00000
G1 X141.81799 Y114.89145 Z28.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1147
G0 X141.81799 Y112.18200 Z29.20000 F20000.00000
G0 X114.18200 Y112.18200 Z29.20000 F20000.00000
G0 X114.18200 Y112.18200 Z29.00000 F20000.00000
G0 X114.18200 Y112.18200 Z28.80000 F20000.00000
; Layers: 1148
G0 X114.18200 Y112.18200 Z28.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.51900 Y112.18200 Z28.80000 E0.40712 F2400.00000
G1 X126.51900 Y124.51900 Z28.80000 E0.40712 F2400.00000
G1 X114.18200 Y124.51900 Z28.80000 E0.40712 F2400.00000
G1 X114.18200 Y112.18200 Z28.80000 E0.40712 F2400.00000
G1 X116.89145 Y112.18200 Z28.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1149
G0 X114.18200 Y112.18200 Z29.20000 F20000.00000
G0 X114.42500 Y139.57500 Z29.20000 F20000.00000
G0 X114.42500 Y139.57500 Z29.00000 F20000.00000
; Layers: 1150
; --- Pre-Floor Helical Wall Cap ---
G0 X114.42500 Y139.57500 Z29.00000 F20000.00000
G0 X114.42500 Y139.57500 Z29.00000 F2400.00000
G1 X114.42500 Y139.57500 Z29.00000 E0.80000 F2400.00000
G1 X114.42500 Y127.24400 Z29.00000 E0.40692 F2400.00000
G1 X126.76200 Y127.24400 Z29.00000 E0.40712 F2400.00000
G1 X126.76200 Y139.57500 Z29.00000 E0.40692 F2400.00000
G1 X114.42500 Y139.57500 Z29.00000 E0.40712 F2400.00000
G0 X114.42500 Y139.57500 Z29.00000 F2400.00000
G1 X114.42500 Y136.86555 Z29.00000 E-0.76000 F2400.00000
G1 X114.42500 Y136.86555 Z29.00000 E-0.04000 F2400.00000
G0 X114.42500 Y136.86555 Z29.20000 F20000.00000
G0 X114.76655 Y139.23345 Z29.20000 F20000.00000
G0 X114.76655 Y139.23345 Z29.00000 F20000.00000
G0 X114.76655 Y139.23345 Z29.00000 F20000.00000
G1 X114.76655 Y127.58555 Z29.00000 E0.38438 F1800.00000
G1 X126.42045 Y127.58555 Z29.00000 E0.38458 F1800.00000
G1 X126.42045 Y139.23345 Z29.00000 E0.38438 F1800.00000
G1 X114.76655 Y139.23345 Z29.00000 E0.38458 F1800.00000
G0 X114.76655 Y139.23345 Z29.00000 F20000.00000
G1 X115.10810 Y138.89190 Z29.00000 E0.01594 F1700.00000
G1 X115.10810 Y127.92710 Z29.00000 E0.36184 F1700.00000
G1 X126.07890 Y127.92710 Z29.00000 E0.36204 F1700.00000
G1 X126.07890 Y138.89190 Z29.00000 E0.36184 F1700.00000
G1 X115.10810 Y138.89190 Z29.00000 E0.36204 F1700.00000
G0 X115.10810 Y138.89190 Z29.00000 F20000.00000
G1 X115.44965 Y138.55035 Z29.00000 E0.01594 F1700.00000
G1 X115.44965 Y128.26865 Z29.00000 E0.33930 F1700.00000
G1 X125.73735 Y128.26865 Z29.00000 E0.33949 F1700.00000
G1 X125.73735 Y138.55035 Z29.00000 E0.33930 F1700.00000
G1 X115.44965 Y138.55035 Z29.00000 E0.33949 F1700.00000
G0 X115.44965 Y138.55035 Z29.00000 F20000.00000
G1 X115.79120 Y138.20880 Z29.00000 E0.01594 F1600.00000
G1 X115.79120 Y128.61020 Z29.00000 E0.31675 F1600.00000
G1 X125.39580 Y128.61020 Z29.00000 E0.31695 F1600.00000
G1 X125.39580 Y138.20880 Z29.00000 E0.31675 F1600.00000
G1 X115.79120 Y138.20880 Z29.00000 E0.31695 F1600.00000
G0 X115.79120 Y138.20880 Z29.00000 F20000.00000
G1 X116.13275 Y137.86725 Z29.00000 E0.01594 F1600.00000
G1 X116.13275 Y128.95175 Z29.00000 E0.29421 F1600.00000
G1 X125.05425 Y128.95175 Z29.00000 E0.29441 F1600.00000
G1 X125.05425 Y137.86725 Z29.00000 E0.29421 F1600.00000
G1 X116.13275 Y137.86725 Z29.00000 E0.29441 F1600.00000
G0 X116.13275 Y137.86725 Z29.00000 F20000.00000
G1 X116.47430 Y137.52570 Z29.00000 E0.01594 F1500.00000
G1 X116.47430 Y129.29330 Z29.00000 E0.27167 F1500.00000
G1 X124.71270 Y129.29330 Z29.00000 E0.27187 F1500.00000
G1 X124.71270 Y137.52570 Z29.00000 E0.27167 F1500.00000
G1 X116.47430 Y137.52570 Z29.00000 E0.27187 F1500.00000
G0 X116.47430 Y137.52570 Z29.00000 F20000.00000
G1 X116.81585 Y137.18415 Z29.00000 E0.01594 F1400.00000
G1 X116.81585 Y129.63485 Z29.00000 E0.24913 F1400.00000
G1 X124.37115 Y129.63485 Z29.00000 E0.24932 F1400.00000
G1 X124.37115 Y137.18415 Z29.00000 E0.24913 F1400.00000
G1 X116.81585 Y137.18415 Z29.00000 E0.24932 F1400.00000
G0 X116.81585 Y137.18415 Z29.00000 F20000.00000
G1 X117.15740 Y136.84260 Z29.00000 E0.01594 F1400.00000
G1 X117.15740 Y129.97640 Z29.00000 E0.22658 F1400.00000
G1 X124.02960 Y129.97640 Z29.00000 E0.22678 F1400.00000
G1 X124.02960 Y136.84260 Z29.00000 E0.22658 F1400.00000
G1 X117.15740 Y136.84260 Z29.00000 E0.22678 F1400.00000
G0 X117.15740 Y136.84260 Z29.00000 F20000.00000
G1 X117.49895 Y136.50105 Z29.00000 E0.01594 F1300.00000
G1 X117.49895 Y130.31795 Z29.00000 E0.20404 F1300.00000
G1 X123.68805 Y130.31795 Z29.00000 E0.20424 F1300.00000
G1 X123.68805 Y136.50105 Z29.00000 E0.20404 F1300.00000
G1 X117.49895 Y136.50105 Z29.00000 E0.20424 F1300.00000
G0 X117.49895 Y136.50105 Z29.00000 F20000.00000
G1 X117.84050 Y136.15950 Z29.00000 E0.01594 F1200.00000
G1 X117.84050 Y130.65950 Z29.00000 E0.18150 F1200.00000
G1 X123.34650 Y130.65950 Z29.00000 E0.18170 F1200.00000
G1 X123.34650 Y136.15950 Z29.00000 E0.18150 F1200.00000
G1 X117.84050 Y136.15950 Z29.00000 E0.18170 F1200.00000
G0 X117.84050 Y136.15950 Z29.00000 F20000.00000
G1 X118.18205 Y135.81795 Z29.00000 E0.01594 F1200.00000
G1 X118.18205 Y131.00105 Z29.00000 E0.15896 F1200.00000
G1 X123.00495 Y131.00105 Z29.00000 E0.15916 F1200.00000
G1 X123.00495 Y135.81795 Z29.00000 E0.15896 F1200.00000
G1 X118.18205 Y135.81795 Z29.00000 E0.15916 F1200.00000
G0 X118.18205 Y135.81795 Z29.00000 F20000.00000
G1 X118.52360 Y135.47640 Z29.00000 E0.01594 F1100.00000
G1 X118.52360 Y131.34260 Z29.00000 E0.13642 F1100.00000
G1 X122.66340 Y131.34260 Z29.00000 E0.13661 F1100.00000
G1 X122.66340 Y135.47640 Z29.00000 E0.13642 F1100.00000
G1 X118.52360 Y135.47640 Z29.00000 E0.13661 F1100.00000
G0 X118.52360 Y135.47640 Z29.00000 F20000.00000
G1 X118.86515 Y135.13485 Z29.00000 E0.01594 F1100.00000
G1 X118.86515 Y131.68415 Z29.00000 E0.11387 F1100.00000
G1 X122.32185 Y131.68415 Z29.00000 E0.11407 F1100.00000
G1 X122.32185 Y135.13485 Z29.00000 E0.11387 F1100.00000
G1 X118.86515 Y135.13485 Z29.00000 E0.11407 F1100.00000
G0 X118.86515 Y135.13485 Z29.00000 F20000.00000
G1 X119.20670 Y134.79330 Z29.00000 E0.01594 F1000.00000
G1 X119.20670 Y132.02570 Z29.00000 E0.09133 F1000.00000
G1 X121.98030 Y132.02570 Z29.00000 E0.09153 F1000.00000
G1 X121.98030 Y134.79330 Z29.00000 E0.09133 F1000.00000
G1 X119.20670 Y134.79330 Z29.00000 E0.09153 F1000.00000
G0 X119.20670 Y134.79330 Z29.00000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 1151
G0 X114.42500 Y139.57500 Z29.40000 F20000.00000
G0 X141.57500 Y139.57500 Z29.40000 F20000.00000
G0 X141.57500 Y139.57500 Z29.20000 F20000.00000
G0 X141.57500 Y139.57500 Z29.00000 F20000.00000
; Layers: 1152
; --- Pre-Floor Helical Wall Cap ---
G0 X141.57500 Y139.57500 Z29.00000 F20000.00000
G0 X141.57500 Y139.57500 Z29.00000 F2400.00000
G1 X141.57500 Y139.57500 Z29.00000 E0.80000 F2400.00000
G1 X129.24400 Y139.57500 Z29.00000 E0.40692 F2400.00000
G1 X129.24400 Y127.24400 Z29.00000 E0.40692 F2400.00000
G1 X141.57500 Y127.24400 Z29.00000 E0.40692 F2400.00000
G1 X141.57500 Y139.57500 Z29.00000 E0.40692 F2400.00000
G0 X141.57500 Y139.57500 Z29.00000 F2400.00000
G1 X138.86555 Y139.57500 Z29.00000 E-0.76000 F2400.00000
G1 X138.86555 Y139.57500 Z29.00000 E-0.04000 F2400.00000
G0 X138.86555 Y139.57500 Z29.20000 F20000.00000
G0 X141.23345 Y139.23345 Z29.20000 F20000.00000
G0 X141.23345 Y139.23345 Z29.00000 F20000.00000
G0 X141.23345 Y139.23345 Z29.00000 F20000.00000
G1 X129.58555 Y139.23345 Z29.00000 E0.38438 F1800.00000
G1 X129.58555 Y127.58555 Z29.00000 E0.38438 F1800.00000
G1 X141.23345 Y127.58555 Z29.00000 E0.38438 F1800.00000
G1 X141.23345 Y139.23345 Z29.00000 E0.38438 F1800.00000
G0 X141.23345 Y139.23345 Z29.00000 F20000.00000
G1 X140.89190 Y138.89190 Z29.00000 E0.01594 F1700.00000
G1 X129.92710 Y138.89190 Z29.00000 E0.36184 F1700.00000
G1 X129.92710 Y127.92710 Z29.00000 E0.36184 F1700.00000
G1 X140.89190 Y127.92710 Z29.00000 E0.36184 F1700.00000
G1 X140.89190 Y138.89190 Z29.00000 E0.36184 F1700.00000
G0 X140.89190 Y138.89190 Z29.00000 F20000.00000
G1 X140.55035 Y138.55035 Z29.00000 E0.01594 F1700.00000
G1 X130.26865 Y138.55035 Z29.00000 E0.33930 F1700.00000
G1 X130.26865 Y128.26865 Z29.00000 E0.33930 F1700.00000
G1 X140.55035 Y128.26865 Z29.00000 E0.33930 F1700.00000
G1 X140.55035 Y138.55035 Z29.00000 E0.33930 F1700.00000
G0 X140.55035 Y138.55035 Z29.00000 F20000.00000
G1 X140.20880 Y138.20880 Z29.00000 E0.01594 F1600.00000
G1 X130.61020 Y138.20880 Z29.00000 E0.31675 F1600.00000
G1 X130.61020 Y128.61020 Z29.00000 E0.31675 F1600.00000
G1 X140.20880 Y128.61020 Z29.00000 E0.31675 F1600.00000
G1 X140.20880 Y138.20880 Z29.00000 E0.31675 F1600.00000
G0 X140.20880 Y138.20880 Z29.00000 F20000.00000
G1 X139.86725 Y137.86725 Z29.00000 E0.01594 F1600.00000
G1 X130.95175 Y137.86725 Z29.00000 E0.29421 F1600.00000
G1 X130.95175 Y128.95175 Z29.00000 E0.29421 F1600.00000
G1 X139.86725 Y128.95175 Z29.00000 E0.29421 F1600.00000
G1 X139.86725 Y137.86725 Z29.00000 E0.29421 F1600.00000
G0 X139.86725 Y137.86725 Z29.00000 F20000.00000
G1 X139.52570 Y137.52570 Z29.00000 E0.01594 F1500.00000
G1 X131.29330 Y137.52570 Z29.00000 E0.27167 F1500.00000
G1 X131.29330 Y129.29330 Z29.00000 E0.27167 F1500.00000
G1 X139.52570 Y129.29330 Z29.00000 E0.27167 F1500.00000
G1 X139.52570 Y137.52570 Z29.00000 E0.27167 F1500.00000
G0 X139.52570 Y137.52570 Z29.00000 F20000.00000
G1 X139.18415 Y137.18415 Z29.00000 E0.01594 F1400.00000
G1 X131.63485 Y137.18415 Z29.00000 E0.24913 F1400.00000
G1 X131.63485 Y129.63485 Z29.00000 E0.24913 F1400.00000
G1 X139.18415 Y129.63485 Z29.00000 E0.24913 F1400.00000
G1 X139.18415 Y137.18415 Z29.00000 E0.24913 F1400.00000
G0 X139.18415 Y137.18415 Z29.00000 F20000.00000
G1 X138.84260 Y136.84260 Z29.00000 E0.01594 F1400.00000
G1 X131.97640 Y136.84260 Z29.00000 E0.22658 F1400.00000
G1 X131.97640 Y129.97640 Z29.00000 E0.22658 F1400.00000
G1 X138.84260 Y129.97640 Z29.00000 E0.22658 F1400.00000
G1 X138.84260 Y136.84260 Z29.00000 E0.22658 F1400.00000
G0 X138.84260 Y136.84260 Z29.00000 F20000.00000
G1 X138.50105 Y136.50105 Z29.00000 E0.01594 F1300.00000
G1 X132.31795 Y136.50105 Z29.00000 E0.20404 F1300.00000
G1 X132.31795 Y130.31795 Z29.00000 E0.20404 F1300.00000
G1 X138.50105 Y130.31795 Z29.00000 E0.20404 F1300.00000
G1 X138.50105 Y136.50105 Z29.00000 E0.20404 F1300.00000
G0 X138.50105 Y136.50105 Z29.00000 F20000.00000
G1 X138.15950 Y136.15950 Z29.00000 E0.01594 F1200.00000
G1 X132.65950 Y136.15950 Z29.00000 E0.18150 F1200.00000
G1 X132.65950 Y130.65950 Z29.00000 E0.18150 F1200.00000
G1 X138.15950 Y130.65950 Z29.00000 E0.18150 F1200.00000
G1 X138.15950 Y136.15950 Z29.00000 E0.18150 F1200.00000
G0 X138.15950 Y136.15950 Z29.00000 F20000.00000
G1 X137.81795 Y135.81795 Z29.00000 E0.01594 F1200.00000
G1 X133.00105 Y135.81795 Z29.00000 E0.15896 F1200.00000
G1 X133.00105 Y131.00105 Z29.00000 E0.15896 F1200.00000
G1 X137.81795 Y131.00105 Z29.00000 E0.15896 F1200.00000
G1 X137.81795 Y135.81795 Z29.00000 E0.15896 F1200.00000
G0 X137.81795 Y135.81795 Z29.00000 F20000.00000
G1 X137.47640 Y135.47640 Z29.00000 E0.01594 F1100.00000
G1 X133.34260 Y135.47640 Z29.00000 E0.13642 F1100.00000
G1 X133.34260 Y131.34260 Z29.00000 E0.13642 F1100.00000
G1 X137.47640 Y131.34260 Z29.00000 E0.13642 F1100.00000
G1 X137.47640 Y135.47640 Z29.00000 E0.13642 F1100.00000
G0 X137.47640 Y135.47640 Z29.00000 F20000.00000
G1 X137.13485 Y135.13485 Z29.00000 E0.01594 F1100.00000
G1 X133.68415 Y135.13485 Z29.00000 E0.11387 F1100.00000
G1 X133.68415 Y131.68415 Z29.00000 E0.11387 F1100.00000
G1 X137.13485 Y131.68415 Z29.00000 E0.11387 F1100.00000
G1 X137.13485 Y135.13485 Z29.00000 E0.11387 F1100.00000
G0 X137.13485 Y135.13485 Z29.00000 F20000.00000
G1 X136.79330 Y134.79330 Z29.00000 E0.01594 F1000.00000
G1 X134.02570 Y134.79330 Z29.00000 E0.09133 F1000.00000
G1 X134.02570 Y132.02570 Z29.00000 E0.09133 F1000.00000
G1 X136.79330 Y132.02570 Z29.00000 E0.09133 F1000.00000
G1 X136.79330 Y134.79330 Z29.00000 E0.09133 F1000.00000
G0 X136.79330 Y134.79330 Z29.00000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 1153
G0 X141.57500 Y139.57500 Z29.40000 F20000.00000
G0 X141.57500 Y112.42500 Z29.40000 F20000.00000
G0 X141.57500 Y112.42500 Z29.20000 F20000.00000
G0 X141.57500 Y112.42500 Z29.00000 F20000.00000
; Layers: 1154
; --- Pre-Floor Helical Wall Cap ---
G0 X141.57500 Y112.42500 Z29.00000 F20000.00000
G0 X141.57500 Y112.42500 Z29.00000 F2400.00000
G1 X141.57500 Y112.42500 Z29.00000 E0.80000 F2400.00000
G1 X141.57500 Y124.76200 Z29.00000 E0.40712 F2400.00000
G1 X129.24400 Y124.76200 Z29.00000 E0.40692 F2400.00000
G1 X129.24400 Y112.42500 Z29.00000 E0.40712 F2400.00000
G1 X141.57500 Y112.42500 Z29.00000 E0.40692 F2400.00000
G0 X141.57500 Y112.42500 Z29.00000 F2400.00000
G1 X141.57500 Y115.13445 Z29.00000 E-0.76000 F2400.00000
G1 X141.57500 Y115.13445 Z29.00000 E-0.04000 F2400.00000
G0 X141.57500 Y115.13445 Z29.20000 F20000.00000
G0 X141.23345 Y112.76655 Z29.20000 F20000.00000
G0 X141.23345 Y112.76655 Z29.00000 F20000.00000
G0 X141.23345 Y112.76655 Z29.00000 F20000.00000
G1 X141.23345 Y124.42045 Z29.00000 E0.38458 F1800.00000
G1 X129.58555 Y124.42045 Z29.00000 E0.38438 F1800.00000
G1 X129.58555 Y112.76655 Z29.00000 E0.38458 F1800.00000
G1 X141.23345 Y112.76655 Z29.00000 E0.38438 F1800.00000
G0 X141.23345 Y112.76655 Z29.00000 F20000.00000
G1 X140.89190 Y113.10810 Z29.00000 E0.01594 F1700.00000
G1 X140.89190 Y124.07890 Z29.00000 E0.36204 F1700.00000
G1 X129.92710 Y124.07890 Z29.00000 E0.36184 F1700.00000
G1 X129.92710 Y113.10810 Z29.00000 E0.36204 F1700.00000
G1 X140.89190 Y113.10810 Z29.00000 E0.36184 F1700.00000
G0 X140.89190 Y113.10810 Z29.00000 F20000.00000
G1 X140.55035 Y113.44965 Z29.00000 E0.01594 F1700.00000
G1 X140.55035 Y123.73735 Z29.00000 E0.33949 F1700.00000
G1 X130.26865 Y123.73735 Z29.00000 E0.33930 F1700.00000
G1 X130.26865 Y113.44965 Z29.00000 E0.33949 F1700.00000
G1 X140.55035 Y113.44965 Z29.00000 E0.33930 F1700.00000
G0 X140.55035 Y113.44965 Z29.00000 F20000.00000
G1 X140.20880 Y113.79120 Z29.00000 E0.01594 F1600.00000
G1 X140.20880 Y123.39580 Z29.00000 E0.31695 F1600.00000
G1 X130.61020 Y123.39580 Z29.00000 E0.31675 F1600.00000
G1 X130.61020 Y113.79120 Z29.00000 E0.31695 F1600.00000
G1 X140.20880 Y113.79120 Z29.00000 E0.31675 F1600.00000
G0 X140.20880 Y113.79120 Z29.00000 F20000.00000
G1 X139.86725 Y114.13275 Z29.00000 E0.01594 F1600.00000
G1 X139.86725 Y123.05425 Z29.00000 E0.29441 F1600.00000
G1 X130.95175 Y123.05425 Z29.00000 E0.29421 F1600.00000
G1 X130.95175 Y114.13275 Z29.00000 E0.29441 F1600.00000
G1 X139.86725 Y114.13275 Z29.00000 E0.29421 F1600.00000
G0 X139.86725 Y114.13275 Z29.00000 F20000.00000
G1 X139.52570 Y114.47430 Z29.00000 E0.01594 F1500.00000
G1 X139.52570 Y122.71270 Z29.00000 E0.27187 F1500.00000
G1 X131.29330 Y122.71270 Z29.00000 E0.27167 F1500.00000
G1 X131.29330 Y114.47430 Z29.00000 E0.27187 F1500.00000
G1 X139.52570 Y114.47430 Z29.00000 E0.27167 F1500.00000
G0 X139.52570 Y114.47430 Z29.00000 F20000.00000
G1 X139.18415 Y114.81585 Z29.00000 E0.01594 F1400.00000
G1 X139.18415 Y122.37115 Z29.00000 E0.24932 F1400.00000
G1 X131.63485 Y122.37115 Z29.00000 E0.24913 F1400.00000
G1 X131.63485 Y114.81585 Z29.00000 E0.24932 F1400.00000
G1 X139.18415 Y114.81585 Z29.00000 E0.24913 F1400.00000
G0 X139.18415 Y114.81585 Z29.00000 F20000.00000
G1 X138.84260 Y115.15740 Z29.00000 E0.01594 F1400.00000
G1 X138.84260 Y122.02960 Z29.00000 E0.22678 F1400.00000
G1 X131.97640 Y122.02960 Z29.00000 E0.22658 F1400.00000
G1 X131.97640 Y115.15740 Z29.00000 E0.22678 F1400.00000
G1 X138.84260 Y115.15740 Z29.00000 E0.22658 F1400.00000
G0 X138.84260 Y115.15740 Z29.00000 F20000.00000
G1 X138.50105 Y115.49895 Z29.00000 E0.01594 F1300.00000
G1 X138.50105 Y121.68805 Z29.00000 E0.20424 F1300.00000
G1 X132.31795 Y121.68805 Z29.00000 E0.20404 F1300.00000
G1 X132.31795 Y115.49895 Z29.00000 E0.20424 F1300.00000
G1 X138.50105 Y115.49895 Z29.00000 E0.20404 F1300.00000
G0 X138.50105 Y115.49895 Z29.00000 F20000.00000
G1 X138.15950 Y115.84050 Z29.00000 E0.01594 F1200.00000
G1 X138.15950 Y121.34650 Z29.00000 E0.18170 F1200.00000
G1 X132.65950 Y121.34650 Z29.00000 E0.18150 F1200.00000
G1 X132.65950 Y115.84050 Z29.00000 E0.18170 F1200.00000
G1 X138.15950 Y115.84050 Z29.00000 E0.18150 F1200.00000
G0 X138.15950 Y115.84050 Z29.00000 F20000.00000
G1 X137.81795 Y116.18205 Z29.00000 E0.01594 F1200.00000
G1 X137.81795 Y121.00495 Z29.00000 E0.15916 F1200.00000
G1 X133.00105 Y121.00495 Z29.00000 E0.15896 F1200.00000
G1 X133.00105 Y116.18205 Z29.00000 E0.15916 F1200.00000
G1 X137.81795 Y116.18205 Z29.00000 E0.15896 F1200.00000
G0 X137.81795 Y116.18205 Z29.00000 F20000.00000
G1 X137.47640 Y116.52360 Z29.00000 E0.01594 F1100.00000
G1 X137.47640 Y120.66340 Z29.00000 E0.13661 F1100.00000
G1 X133.34260 Y120.66340 Z29.00000 E0.13642 F1100.00000
G1 X133.34260 Y116.52360 Z29.00000 E0.13661 F1100.00000
G1 X137.47640 Y116.52360 Z29.00000 E0.13642 F1100.00000
G0 X137.47640 Y116.52360 Z29.00000 F20000.00000
G1 X137.13485 Y116.86515 Z29.00000 E0.01594 F1100.00000
G1 X137.13485 Y120.32185 Z29.00000 E0.11407 F1100.00000
G1 X133.68415 Y120.32185 Z29.00000 E0.11387 F1100.00000
G1 X133.68415 Y116.86515 Z29.00000 E0.11407 F1100.00000
G1 X137.13485 Y116.86515 Z29.00000 E0.11387 F1100.00000
G0 X137.13485 Y116.86515 Z29.00000 F20000.00000
G1 X136.79330 Y117.20670 Z29.00000 E0.01594 F1000.00000
G1 X136.79330 Y119.98030 Z29.00000 E0.09153 F1000.00000
G1 X134.02570 Y119.98030 Z29.00000 E0.09133 F1000.00000
G1 X134.02570 Y117.20670 Z29.00000 E0.09153 F1000.00000
G1 X136.79330 Y117.20670 Z29.00000 E0.09133 F1000.00000
G0 X136.79330 Y117.20670 Z29.00000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 1155
G0 X141.57500 Y112.42500 Z29.40000 F20000.00000
G0 X114.42500 Y112.42500 Z29.40000 F20000.00000
G0 X114.42500 Y112.42500 Z29.20000 F20000.00000
G0 X114.42500 Y112.42500 Z29.00000 F20000.00000
; Layers: 1156
; --- Pre-Floor Helical Wall Cap ---
G0 X114.42500 Y112.42500 Z29.00000 F20000.00000
G0 X114.42500 Y112.42500 Z29.00000 F2400.00000
G1 X114.42500 Y112.42500 Z29.00000 E0.80000 F2400.00000
G1 X126.76200 Y112.42500 Z29.00000 E0.40712 F2400.00000
G1 X126.76200 Y124.76200 Z29.00000 E0.40712 F2400.00000
G1 X114.42500 Y124.76200 Z29.00000 E0.40712 F2400.00000
G1 X114.42500 Y112.42500 Z29.00000 E0.40712 F2400.00000
G0 X114.42500 Y112.42500 Z29.00000 F2400.00000
G1 X117.13445 Y112.42500 Z29.00000 E-0.76000 F2400.00000
G1 X117.13445 Y112.42500 Z29.00000 E-0.04000 F2400.00000
G0 X117.13445 Y112.42500 Z29.20000 F20000.00000
G0 X114.76655 Y112.76655 Z29.20000 F20000.00000
G0 X114.76655 Y112.76655 Z29.00000 F20000.00000
G0 X114.76655 Y112.76655 Z29.00000 F20000.00000
G1 X126.42045 Y112.76655 Z29.00000 E0.38458 F1800.00000
G1 X126.42045 Y124.42045 Z29.00000 E0.38458 F1800.00000
G1 X114.76655 Y124.42045 Z29.00000 E0.38458 F1800.00000
G1 X114.76655 Y112.76655 Z29.00000 E0.38458 F1800.00000
G0 X114.76655 Y112.76655 Z29.00000 F20000.00000
G1 X115.10810 Y113.10810 Z29.00000 E0.01594 F1700.00000
G1 X126.07890 Y113.10810 Z29.00000 E0.36204 F1700.00000
G1 X126.07890 Y124.07890 Z29.00000 E0.36204 F1700.00000
G1 X115.10810 Y124.07890 Z29.00000 E0.36204 F1700.00000
G1 X115.10810 Y113.10810 Z29.00000 E0.36204 F1700.00000
G0 X115.10810 Y113.10810 Z29.00000 F20000.00000
G1 X115.44965 Y113.44965 Z29.00000 E0.01594 F1700.00000
G1 X125.73735 Y113.44965 Z29.00000 E0.33949 F1700.00000
G1 X125.73735 Y123.73735 Z29.00000 E0.33949 F1700.00000
G1 X115.44965 Y123.73735 Z29.00000 E0.33949 F1700.00000
G1 X115.44965 Y113.44965 Z29.00000 E0.33949 F1700.00000
G0 X115.44965 Y113.44965 Z29.00000 F20000.00000
G1 X115.79120 Y113.79120 Z29.00000 E0.01594 F1600.00000
G1 X125.39580 Y113.79120 Z29.00000 E0.31695 F1600.00000
G1 X125.39580 Y123.39580 Z29.00000 E0.31695 F1600.00000
G1 X115.79120 Y123.39580 Z29.00000 E0.31695 F1600.00000
G1 X115.79120 Y113.79120 Z29.00000 E0.31695 F1600.00000
G0 X115.79120 Y113.79120 Z29.00000 F20000.00000
G1 X116.13275 Y114.13275 Z29.00000 E0.01594 F1600.00000
G1 X125.05425 Y114.13275 Z29.00000 E0.29441 F1600.00000
G1 X125.05425 Y123.05425 Z29.00000 E0.29441 F1600.00000
G1 X116.13275 Y123.05425 Z29.00000 E0.29441 F1600.00000
G1 X116.13275 Y114.13275 Z29.00000 E0.29441 F1600.00000
G0 X116.13275 Y114.13275 Z29.00000 F20000.00000
G1 X116.47430 Y114.47430 Z29.00000 E0.01594 F1500.00000
G1 X124.71270 Y114.47430 Z29.00000 E0.27187 F1500.00000
G1 X124.71270 Y122.71270 Z29.00000 E0.27187 F1500.00000
G1 X116.47430 Y122.71270 Z29.00000 E0.27187 F1500.00000
G1 X116.47430 Y114.47430 Z29.00000 E0.27187 F1500.00000
G0 X116.47430 Y114.47430 Z29.00000 F20000.00000
G1 X116.81585 Y114.81585 Z29.00000 E0.01594 F1400.00000
G1 X124.37115 Y114.81585 Z29.00000 E0.24932 F1400.00000
G1 X124.37115 Y122.37115 Z29.00000 E0.24932 F1400.00000
G1 X116.81585 Y122.37115 Z29.00000 E0.24932 F1400.00000
G1 X116.81585 Y114.81585 Z29.00000 E0.24932 F1400.00000
G0 X116.81585 Y114.81585 Z29.00000 F20000.00000
G1 X117.15740 Y115.15740 Z29.00000 E0.01594 F1400.00000
G1 X124.02960 Y115.15740 Z29.00000 E0.22678 F1400.00000
G1 X124.02960 Y122.02960 Z29.00000 E0.22678 F1400.00000
G1 X117.15740 Y122.02960 Z29.00000 E0.22678 F1400.00000
G1 X117.15740 Y115.15740 Z29.00000 E0.22678 F1400.00000
G0 X117.15740 Y115.15740 Z29.00000 F20000.00000
G1 X117.49895 Y115.49895 Z29.00000 E0.01594 F1300.00000
G1 X123.68805 Y115.49895 Z29.00000 E0.20424 F1300.00000
G1 X123.68805 Y121.68805 Z29.00000 E0.20424 F1300.00000
G1 X117.49895 Y121.68805 Z29.00000 E0.20424 F1300.00000
G1 X117.49895 Y115.49895 Z29.00000 E0.20424 F1300.00000
G0 X117.49895 Y115.49895 Z29.00000 F20000.00000
G1 X117.84050 Y115.84050 Z29.00000 E0.01594 F1200.00000
G1 X123.34650 Y115.84050 Z29.00000 E0.18170 F1200.00000
G1 X123.34650 Y121.34650 Z29.00000 E0.18170 F1200.00000
G1 X117.84050 Y121.34650 Z29.00000 E0.18170 F1200.00000
G1 X117.84050 Y115.84050 Z29.00000 E0.18170 F1200.00000
G0 X117.84050 Y115.84050 Z29.00000 F20000.00000
G1 X118.18205 Y116.18205 Z29.00000 E0.01594 F1200.00000
G1 X123.00495 Y116.18205 Z29.00000 E0.15916 F1200.00000
G1 X123.00495 Y121.00495 Z29.00000 E0.15916 F1200.00000
G1 X118.18205 Y121.00495 Z29.00000 E0.15916 F1200.00000
G1 X118.18205 Y116.18205 Z29.00000 E0.15916 F1200.00000
G0 X118.18205 Y116.18205 Z29.00000 F20000.00000
G1 X118.52360 Y116.52360 Z29.00000 E0.01594 F1100.00000
G1 X122.66340 Y116.52360 Z29.00000 E0.13661 F1100.00000
G1 X122.66340 Y120.66340 Z29.00000 E0.13661 F1100.00000
G1 X118.52360 Y120.66340 Z29.00000 E0.13661 F1100.00000
G1 X118.52360 Y116.52360 Z29.00000 E0.13661 F1100.00000
G0 X118.52360 Y116.52360 Z29.00000 F20000.00000
G1 X118.86515 Y116.86515 Z29.00000 E0.01594 F1100.00000
G1 X122.32185 Y116.86515 Z29.00000 E0.11407 F1100.00000
G1 X122.32185 Y120.32185 Z29.00000 E0.11407 F1100.00000
G1 X118.86515 Y120.32185 Z29.00000 E0.11407 F1100.00000
G1 X118.86515 Y116.86515 Z29.00000 E0.11407 F1100.00000
G0 X118.86515 Y116.86515 Z29.00000 F20000.00000
G1 X119.20670 Y117.20670 Z29.00000 E0.01594 F1000.00000
G1 X121.98030 Y117.20670 Z29.00000 E0.09153 F1000.00000
G1 X121.98030 Y119.98030 Z29.00000 E0.09153 F1000.00000
G1 X119.20670 Y119.98030 Z29.00000 E0.09153 F1000.00000
G1 X119.20670 Y117.20670 Z29.00000 E0.09153 F1000.00000
G0 X119.20670 Y117.20670 Z29.00000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 1157
G0 X114.42500 Y112.42500 Z29.40000 F20000.00000
G0 X114.66700 Y139.33299 Z29.40000 F20000.00000
G0 X114.66700 Y139.33299 Z29.20000 F20000.00000
; Layers: 1158
G1 Z29.20000
; Move to next
G0 X114.66700 Y139.33299 Z29.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X114.66700 Y139.33299 Z29.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X114.66700 Y127.00200 Z29.20000 E0.40692 F2400.00000
G1 X127.00500 Y127.00200 Z29.20000 E0.40715 F2400.00000
G1 X127.00500 Y139.33299 Z29.20000 E0.40692 F2400.00000
G1 X114.66700 Y139.33299 Z29.20000 E0.40715 F2400.00000
G1 X114.66700 Y139.33299 Z29.20000 E-0.76000 F2400.00000
G1 X114.66700 Y139.33299 Z29.20000 E-0.04000 F2400.00000
G0 X114.66700 Y136.62355 Z29.20000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.50000 F20000.00000
G0 X115.06300 Y133.90740 F20000.00000
G0 Z29.20000 F20000.00000
G0 X115.06300 Y133.90740 Z29.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X120.09260 Y138.93699 Z29.20000 E0.23473 F2400.00000
G1 X121.11567 Y138.93699 Z29.20000 E0.03376 F2400.00000
G1 X126.60900 Y133.44366 Z29.20000 E0.25637 F2400.00000
G1 X126.60900 Y137.91563 Z29.20000 E0.14758 F2400.00000
G1 X116.09136 Y127.39800 Z29.20000 E0.49085 F2400.00000
G1 X115.06300 Y129.91414 Z29.20000 E0.08970 F2400.00000
G1 X117.57915 Y127.39800 Z29.20000 E0.11743 F2400.00000
G1 X123.62912 Y127.39800 Z29.20000 E0.19965 F2400.00000
G1 X126.60900 Y130.37788 Z29.20000 E0.13907 F2400.00000
G1 X125.11690 Y127.39800 Z29.20000 E0.10997 F2400.00000
G1 X115.06300 Y137.45190 Z29.20000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1159
G0 X114.66700 Y139.33299 Z29.60000 F20000.00000
G0 X141.33299 Y139.33299 Z29.60000 F20000.00000
G0 X141.33299 Y139.33299 Z29.40000 F20000.00000
G0 X141.33299 Y139.33299 Z29.20000 F20000.00000
; Layers: 1160
G1 Z29.20000
; Move to next
G0 X141.33299 Y139.33299 Z29.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X141.33299 Y139.33299 Z29.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X129.00200 Y139.33299 Z29.20000 E0.40692 F2400.00000
G1 X129.00200 Y127.00200 Z29.20000 E0.40692 F2400.00000
G1 X141.33299 Y127.00200 Z29.20000 E0.40692 F2400.00000
G1 X141.33299 Y139.33299 Z29.20000 E0.40692 F2400.00000
G1 X141.33299 Y139.33299 Z29.20000 E-0.76000 F2400.00000
G1 X141.33299 Y139.33299 Z29.20000 E-0.04000 F2400.00000
G0 X138.62355 Y139.33299 Z29.20000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.50000 F20000.00000
G0 X136.19118 Y138.93699 F20000.00000
G0 Z29.20000 F20000.00000
G0 X136.19118 Y138.93699 Z29.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.93699 Y134.19118 Z29.20000 E0.22148 F2400.00000
G1 X140.93699 Y129.63036 Z29.20000 E0.15051 F2400.00000
G1 X138.70464 Y127.39800 Z29.20000 E0.10418 F2400.00000
G1 X140.19242 Y127.39800 Z29.20000 E0.04910 F2400.00000
G1 X129.39800 Y138.19242 Z29.20000 E0.50377 F2400.00000
G1 X135.16811 Y138.93699 Z29.20000 E0.19199 F2400.00000
G1 X129.39800 Y133.16688 Z29.20000 E0.26929 F2400.00000
G1 X129.39800 Y130.65466 Z29.20000 E0.08290 F2400.00000
G1 X132.65466 Y127.39800 Z29.20000 E0.15199 F2400.00000
G1 X131.16688 Y127.39800 Z29.20000 E0.04910 F2400.00000
G1 X140.93699 Y137.16811 Z29.20000 E0.45596 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1161
G0 X141.33299 Y139.33299 Z29.60000 F20000.00000
G0 X141.33299 Y112.66700 Z29.60000 F20000.00000
G0 X141.33299 Y112.66700 Z29.40000 F20000.00000
G0 X141.33299 Y112.66700 Z29.20000 F20000.00000
; Layers: 1162
G1 Z29.20000
; Move to next
G0 X141.33299 Y112.66700 Z29.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X141.33299 Y112.66700 Z29.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X141.33299 Y125.00500 Z29.20000 E0.40715 F2400.00000
G1 X129.00200 Y125.00500 Z29.20000 E0.40692 F2400.00000
G1 X129.00200 Y112.66700 Z29.20000 E0.40715 F2400.00000
G1 X141.33299 Y112.66700 Z29.20000 E0.40692 F2400.00000
G1 X141.33299 Y112.66700 Z29.20000 E-0.76000 F2400.00000
G1 X141.33299 Y112.66700 Z29.20000 E-0.00000 F2400.00000
G1 X141.33299 Y112.66700 Z29.20000 E-0.04000 F2400.00000
G0 X141.33299 Y115.37645 Z29.20000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.50000 F20000.00000
G0 X140.93699 Y114.55484 F20000.00000
G0 Z29.20000 F20000.00000
G0 X140.93699 Y114.55484 Z29.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X139.44515 Y113.06300 Z29.20000 E0.06962 F2400.00000
G1 X129.39800 Y115.57915 Z29.20000 E0.34180 F2400.00000
G1 X131.91414 Y113.06300 Z29.20000 E0.11743 F2400.00000
G1 X131.90740 Y113.06300 Z29.20000 E0.00022 F2400.00000
G1 X140.93699 Y122.09260 Z29.20000 E0.42140 F2400.00000
G1 X140.93699 Y119.11567 Z29.20000 E0.09824 F2400.00000
G1 X135.44366 Y124.60900 Z29.20000 E0.25637 F2400.00000
G1 X135.91563 Y124.60900 Z29.20000 E0.01558 F2400.00000
G1 X129.39800 Y118.09136 Z29.20000 E0.30417 F2400.00000
G1 X129.39800 Y123.11690 Z29.20000 E0.16584 F2400.00000
G1 X139.45190 Y113.06300 Z29.20000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1163
G0 X141.33299 Y112.66700 Z29.60000 F20000.00000
G0 X114.66700 Y112.66700 Z29.60000 F20000.00000
G0 X114.66700 Y112.66700 Z29.40000 F20000.00000
G0 X114.66700 Y112.66700 Z29.20000 F20000.00000
; Layers: 1164
G1 Z29.20000
; Move to next
G0 X114.66700 Y112.66700 Z29.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X114.66700 Y112.66700 Z29.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X127.00500 Y112.66700 Z29.20000 E0.40715 F2400.00000
G1 X127.00500 Y125.00500 Z29.20000 E0.40715 F2400.00000
G1 X114.66700 Y125.00500 Z29.20000 E0.40715 F2400.00000
G1 X114.66700 Y112.66700 Z29.20000 E0.40715 F2400.00000
G1 X114.66700 Y112.66700 Z29.20000 E-0.76000 F2400.00000
G1 X114.66700 Y112.66700 Z29.20000 E-0.00000 F2400.00000
G1 X114.66700 Y112.66700 Z29.20000 E-0.04000 F2400.00000
G0 X117.37645 Y112.66700 Z29.20000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.50000 F20000.00000
G0 X116.83863 Y113.06300 F20000.00000
G0 Z29.20000 F20000.00000
G0 X116.83863 Y113.06300 Z29.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X115.06300 Y114.83863 Z29.20000 E0.08287 F2400.00000
G1 X115.06300 Y118.83188 Z29.20000 E0.13178 F2400.00000
G1 X120.84012 Y124.60900 Z29.20000 E0.26961 F2400.00000
G1 X120.36815 Y124.60900 Z29.20000 E0.01558 F2400.00000
G1 X126.60900 Y118.36815 Z29.20000 E0.29125 F2400.00000
G1 X126.60900 Y115.30236 Z29.20000 E0.10117 F2400.00000
G1 X124.36964 Y113.06300 Z29.20000 E0.10451 F2400.00000
G1 X124.37639 Y113.06300 Z29.20000 E0.00022 F2400.00000
G1 X115.06300 Y122.37639 Z29.20000 E0.43465 F2400.00000
G1 X126.60900 Y122.84012 Z29.20000 E0.38133 F2400.00000
G1 X116.83188 Y113.06300 Z29.20000 E0.45629 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1165
G0 X114.66700 Y112.66700 Z29.60000 F20000.00000
G0 X114.91000 Y139.09000 Z29.60000 F20000.00000
G0 X114.91000 Y139.09000 Z29.40000 F20000.00000
; Layers: 1166
G1 Z29.40000
; Move to next
G0 X114.91000 Y139.09000 Z29.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X114.91000 Y139.09000 Z29.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X114.91000 Y126.75900 Z29.40000 E0.40692 F2400.00000
G1 X127.24700 Y126.75900 Z29.40000 E0.40712 F2400.00000
G1 X127.24700 Y139.09000 Z29.40000 E0.40692 F2400.00000
G1 X114.91000 Y139.09000 Z29.40000 E0.40712 F2400.00000
G1 X114.91000 Y139.09000 Z29.40000 E-0.76000 F2400.00000
G1 X114.91000 Y139.09000 Z29.40000 E-0.04000 F2400.00000
G0 X114.91000 Y136.38055 Z29.40000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.70000 F20000.00000
G0 X115.30600 Y134.15040 F20000.00000
G0 Z29.40000 F20000.00000
G0 X115.30600 Y134.15040 Z29.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X119.84960 Y138.69400 Z29.40000 E0.21205 F2400.00000
G1 X121.35866 Y138.69400 Z29.40000 E0.04980 F2400.00000
G1 X126.85100 Y133.20166 Z29.40000 E0.25632 F2400.00000
G1 X126.85100 Y138.15764 Z29.40000 E0.16355 F2400.00000
G1 X115.84837 Y127.15500 Z29.40000 E0.51348 F2400.00000
G1 X115.30600 Y129.67114 Z29.40000 E0.08494 F2400.00000
G1 X117.82214 Y127.15500 Z29.40000 E0.11743 F2400.00000
G1 X123.38612 Y127.15500 Z29.40000 E0.18361 F2400.00000
G1 X126.85100 Y130.61988 Z29.40000 E0.16170 F2400.00000
G1 X125.35990 Y127.15500 Z29.40000 E0.12448 F2400.00000
G1 X115.30600 Y137.20890 Z29.40000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1167
G0 X114.91000 Y139.09000 Z29.80000 F20000.00000
G0 X141.09000 Y139.09000 Z29.80000 F20000.00000
G0 X141.09000 Y139.09000 Z29.60000 F20000.00000
G0 X141.09000 Y139.09000 Z29.40000 F20000.00000
; Layers: 1168
G1 Z29.40000
; Move to next
G0 X141.09000 Y139.09000 Z29.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X141.09000 Y139.09000 Z29.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.75900 Y139.09000 Z29.40000 E0.40692 F2400.00000
G1 X128.75900 Y126.75900 Z29.40000 E0.40692 F2400.00000
G1 X141.09000 Y126.75900 Z29.40000 E0.40692 F2400.00000
G1 X141.09000 Y139.09000 Z29.40000 E0.40692 F2400.00000
G1 X141.09000 Y139.09000 Z29.40000 E-0.76000 F2400.00000
G1 X141.09000 Y139.09000 Z29.40000 E-0.04000 F2400.00000
G0 X138.38055 Y139.09000 Z29.40000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.70000 F20000.00000
G0 X136.43418 Y138.69400 F20000.00000
G0 Z29.40000 F20000.00000
G0 X136.43418 Y138.69400 Z29.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.69400 Y134.43418 Z29.40000 E0.19880 F2400.00000
G1 X140.69400 Y129.38736 Z29.40000 E0.16655 F2400.00000
G1 X138.46164 Y127.15500 Z29.40000 E0.10418 F2400.00000
G1 X140.43542 Y127.15500 Z29.40000 E0.06513 F2400.00000
G1 X129.15500 Y138.43542 Z29.40000 E0.52645 F2400.00000
G1 X134.92512 Y138.69400 Z29.40000 E0.19060 F2400.00000
G1 X129.15500 Y132.92388 Z29.40000 E0.26929 F2400.00000
G1 X129.15500 Y130.89766 Z29.40000 E0.06687 F2400.00000
G1 X132.89766 Y127.15500 Z29.40000 E0.17467 F2400.00000
G1 X130.92388 Y127.15500 Z29.40000 E0.06513 F2400.00000
G1 X140.69400 Y136.92512 Z29.40000 E0.45596 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1169
G0 X141.09000 Y139.09000 Z29.80000 F20000.00000
G0 X141.09000 Y112.91000 Z29.80000 F20000.00000
G0 X141.09000 Y112.91000 Z29.60000 F20000.00000
G0 X141.09000 Y112.91000 Z29.40000 F20000.00000
; Layers: 1170
G1 Z29.40000
; Move to next
G0 X141.09000 Y112.91000 Z29.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X141.09000 Y112.91000 Z29.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X141.09000 Y125.24700 Z29.40000 E0.40712 F2400.00000
G1 X128.75900 Y125.24700 Z29.40000 E0.40692 F2400.00000
G1 X128.75900 Y112.91000 Z29.40000 E0.40712 F2400.00000
G1 X141.09000 Y112.91000 Z29.40000 E0.40692 F2400.00000
G1 X141.09000 Y112.91000 Z29.40000 E-0.76000 F2400.00000
G1 X141.09000 Y112.91000 Z29.40000 E-0.00000 F2400.00000
G1 X141.09000 Y112.91000 Z29.40000 E-0.04000 F2400.00000
G0 X141.09000 Y115.61945 Z29.40000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.70000 F20000.00000
G0 X140.69400 Y114.31184 F20000.00000
G0 Z29.40000 F20000.00000
G0 X140.69400 Y114.31184 Z29.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X139.68816 Y113.30600 Z29.40000 E0.04694 F2400.00000
G1 X129.15500 Y115.82214 Z29.40000 E0.35737 F2400.00000
G1 X131.67114 Y113.30600 Z29.40000 E0.11743 F2400.00000
G1 X132.15040 Y113.30600 Z29.40000 E0.01582 F2400.00000
G1 X140.69400 Y121.84960 Z29.40000 E0.39872 F2400.00000
G1 X140.69400 Y119.35866 Z29.40000 E0.08220 F2400.00000
G1 X135.20166 Y124.85100 Z29.40000 E0.25632 F2400.00000
G1 X136.15764 Y124.85100 Z29.40000 E0.03155 F2400.00000
G1 X129.15500 Y117.84837 Z29.40000 E0.32681 F2400.00000
G1 X129.15500 Y123.35990 Z29.40000 E0.18188 F2400.00000
G1 X139.20890 Y113.30600 Z29.40000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1171
G0 X141.09000 Y112.91000 Z29.80000 F20000.00000
G0 X114.91000 Y112.91000 Z29.80000 F20000.00000
G0 X114.91000 Y112.91000 Z29.60000 F20000.00000
G0 X114.91000 Y112.91000 Z29.40000 F20000.00000
; Layers: 1172
G1 Z29.40000
; Move to next
G0 X114.91000 Y112.91000 Z29.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X114.91000 Y112.91000 Z29.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X127.24700 Y112.91000 Z29.40000 E0.40712 F2400.00000
G1 X127.24700 Y125.24700 Z29.40000 E0.40712 F2400.00000
G1 X114.91000 Y125.24700 Z29.40000 E0.40712 F2400.00000
G1 X114.91000 Y112.91000 Z29.40000 E0.40712 F2400.00000
G1 X114.91000 Y112.91000 Z29.40000 E-0.76000 F2400.00000
G1 X114.91000 Y112.91000 Z29.40000 E-0.00000 F2400.00000
G1 X114.91000 Y112.91000 Z29.40000 E-0.04000 F2400.00000
G0 X117.61945 Y112.91000 Z29.40000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.70000 F20000.00000
G0 X117.07488 Y113.30600 F20000.00000
G0 Z29.40000 F20000.00000
G0 X117.07488 Y113.30600 Z29.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X126.85100 Y123.08212 Z29.40000 E0.45624 F2400.00000
G1 X126.85100 Y118.12614 Z29.40000 E0.16355 F2400.00000
G1 X120.12614 Y124.85100 Z29.40000 E0.31384 F2400.00000
G1 X121.08212 Y124.85100 Z29.40000 E0.03155 F2400.00000
G1 X115.30600 Y119.07488 Z29.40000 E0.26957 F2400.00000
G1 X115.30600 Y122.13338 Z29.40000 E0.10093 F2400.00000
G1 X124.13338 Y113.30600 Z29.40000 E0.41197 F2400.00000
G1 X124.61264 Y113.30600 Z29.40000 E0.01582 F2400.00000
G1 X126.85100 Y115.54436 Z29.40000 E0.10446 F2400.00000
G1 X116.59562 Y113.30600 Z29.40000 E0.34639 F2400.00000
G1 X115.30600 Y114.59562 Z29.40000 E0.06019 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1173
G0 X114.91000 Y112.91000 Z29.80000 F20000.00000
G0 X115.15300 Y138.84700 Z29.80000 F20000.00000
G0 X115.15300 Y138.84700 Z29.60000 F20000.00000
; Layers: 1174
G1 Z29.60000
; Move to next
G0 X115.15300 Y138.84700 Z29.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.15300 Y138.84700 Z29.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X115.15300 Y126.51600 Z29.60000 E0.40692 F2400.00000
G1 X127.49000 Y126.51600 Z29.60000 E0.40712 F2400.00000
G1 X127.49000 Y138.84700 Z29.60000 E0.40692 F2400.00000
G1 X115.15300 Y138.84700 Z29.60000 E0.40712 F2400.00000
G1 X115.15300 Y138.84700 Z29.60000 E-0.76000 F2400.00000
G1 X115.15300 Y138.84700 Z29.60000 E-0.04000 F2400.00000
G0 X115.15300 Y136.13755 Z29.60000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.90000 F20000.00000
G0 X115.54900 Y134.39340 F20000.00000
G0 Z29.60000 F20000.00000
G0 X115.54900 Y134.39340 Z29.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X119.60660 Y138.45100 Z29.60000 E0.18936 F2400.00000
G1 X121.60166 Y138.45100 Z29.60000 E0.06584 F2400.00000
G1 X127.09400 Y132.95866 Z29.60000 E0.25632 F2400.00000
G1 X127.09400 Y138.40064 Z29.60000 E0.17959 F2400.00000
G1 X115.60536 Y126.91200 Z29.60000 E0.53616 F2400.00000
G1 X115.54900 Y129.42814 Z29.60000 E0.08305 F2400.00000
G1 X118.06515 Y126.91200 Z29.60000 E0.11743 F2400.00000
G1 X123.14312 Y126.91200 Z29.60000 E0.16757 F2400.00000
G1 X127.09400 Y130.86288 Z29.60000 E0.18438 F2400.00000
G1 X125.60290 Y126.91200 Z29.60000 E0.13936 F2400.00000
G1 X115.54900 Y136.96590 Z29.60000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1175
G0 X115.15300 Y138.84700 Z30.00000 F20000.00000
G0 X140.84700 Y138.84700 Z30.00000 F20000.00000
G0 X140.84700 Y138.84700 Z29.80000 F20000.00000
G0 X140.84700 Y138.84700 Z29.60000 F20000.00000
; Layers: 1176
G1 Z29.60000
; Move to next
G0 X140.84700 Y138.84700 Z29.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X140.84700 Y138.84700 Z29.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.51601 Y138.84700 Z29.60000 E0.40692 F2400.00000
G1 X128.51601 Y126.51600 Z29.60000 E0.40692 F2400.00000
G1 X140.84700 Y126.51600 Z29.60000 E0.40692 F2400.00000
G1 X140.84700 Y138.84700 Z29.60000 E0.40692 F2400.00000
G1 X140.84700 Y138.84700 Z29.60000 E-0.76000 F2400.00000
G1 X140.84700 Y138.84700 Z29.60000 E-0.04000 F2400.00000
G0 X138.13755 Y138.84700 Z29.60000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.90000 F20000.00000
G0 X136.67718 Y138.45100 F20000.00000
G0 Z29.60000 F20000.00000
G0 X136.67718 Y138.45100 Z29.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.45100 Y134.67718 Z29.60000 E0.17612 F2400.00000
G1 X140.45100 Y129.14436 Z29.60000 E0.18258 F2400.00000
G1 X138.21864 Y126.91200 Z29.60000 E0.10418 F2400.00000
G1 X140.45100 Y127.13942 Z29.60000 E0.07405 F2400.00000
G1 X129.13942 Y138.45100 Z29.60000 E0.52790 F2400.00000
G1 X134.68212 Y138.45100 Z29.60000 E0.18291 F2400.00000
G1 X128.91201 Y132.68089 Z29.60000 E0.26929 F2400.00000
G1 X128.91201 Y131.14065 Z29.60000 E0.05083 F2400.00000
G1 X133.14066 Y126.91200 Z29.60000 E0.19735 F2400.00000
G1 X130.68088 Y126.91200 Z29.60000 E0.08117 F2400.00000
G1 X140.45100 Y136.68212 Z29.60000 E0.45596 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1177
G0 X140.84700 Y138.84700 Z30.00000 F20000.00000
G0 X140.84700 Y113.15300 Z30.00000 F20000.00000
G0 X140.84700 Y113.15300 Z29.80000 F20000.00000
G0 X140.84700 Y113.15300 Z29.60000 F20000.00000
; Layers: 1178
G1 Z29.60000
; Move to next
G0 X140.84700 Y113.15300 Z29.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X140.84700 Y113.15300 Z29.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X140.84700 Y125.49000 Z29.60000 E0.40712 F2400.00000
G1 X128.51601 Y125.49000 Z29.60000 E0.40692 F2400.00000
G1 X128.51601 Y113.15300 Z29.60000 E0.40712 F2400.00000
G1 X140.84700 Y113.15300 Z29.60000 E0.40692 F2400.00000
G1 X140.84700 Y113.15300 Z29.60000 E-0.76000 F2400.00000
G1 X140.84700 Y113.15300 Z29.60000 E-0.00000 F2400.00000
G1 X140.84700 Y113.15300 Z29.60000 E-0.04000 F2400.00000
G0 X140.84700 Y115.86245 Z29.60000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.90000 F20000.00000
G0 X140.45100 Y114.06885 F20000.00000
G0 Z29.60000 F20000.00000
G0 X140.45100 Y114.06885 Z29.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X139.93115 Y113.54900 Z29.60000 E0.02426 F2400.00000
G1 X128.91201 Y116.06514 Z29.60000 E0.37299 F2400.00000
G1 X131.42814 Y113.54900 Z29.60000 E0.11743 F2400.00000
G1 X132.39340 Y113.54900 Z29.60000 E0.03185 F2400.00000
G1 X140.45100 Y121.60660 Z29.60000 E0.37604 F2400.00000
G1 X140.45100 Y119.60166 Z29.60000 E0.06616 F2400.00000
G1 X134.95866 Y125.09400 Z29.60000 E0.25632 F2400.00000
G1 X136.40064 Y125.09400 Z29.60000 E0.04759 F2400.00000
G1 X128.91201 Y117.60537 Z29.60000 E0.34949 F2400.00000
G1 X128.91201 Y123.60290 Z29.60000 E0.19792 F2400.00000
G1 X138.96590 Y113.54900 Z29.60000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1179
G0 X140.84700 Y113.15300 Z30.00000 F20000.00000
G0 X115.15300 Y113.15300 Z30.00000 F20000.00000
G0 X115.15300 Y113.15300 Z29.80000 F20000.00000
G0 X115.15300 Y113.15300 Z29.60000 F20000.00000
; Layers: 1180
G1 Z29.60000
; Move to next
G0 X115.15300 Y113.15300 Z29.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.15300 Y113.15300 Z29.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X127.49000 Y113.15300 Z29.60000 E0.40712 F2400.00000
G1 X127.49000 Y125.49000 Z29.60000 E0.40712 F2400.00000
G1 X115.15300 Y125.49000 Z29.60000 E0.40712 F2400.00000
G1 X115.15300 Y113.15300 Z29.60000 E0.40712 F2400.00000
G1 X115.15300 Y113.15300 Z29.60000 E-0.76000 F2400.00000
G1 X115.15300 Y113.15300 Z29.60000 E-0.00000 F2400.00000
G1 X115.15300 Y113.15300 Z29.60000 E-0.04000 F2400.00000
G0 X117.86245 Y113.15300 Z29.60000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z29.90000 F20000.00000
G0 X117.31788 Y113.54900 F20000.00000
G0 Z29.60000 F20000.00000
G0 X117.31788 Y113.54900 Z29.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X127.09400 Y123.32512 Z29.60000 E0.45624 F2400.00000
G1 X127.09400 Y117.88315 Z29.60000 E0.17959 F2400.00000
G1 X119.88315 Y125.09400 Z29.60000 E0.33652 F2400.00000
G1 X121.32512 Y125.09400 Z29.60000 E0.04759 F2400.00000
G1 X115.54900 Y119.31788 Z29.60000 E0.26957 F2400.00000
G1 X115.54900 Y121.89039 Z29.60000 E0.08489 F2400.00000
G1 X123.89039 Y113.54900 Z29.60000 E0.38928 F2400.00000
G1 X124.85564 Y113.54900 Z29.60000 E0.03185 F2400.00000
G1 X127.09400 Y115.78736 Z29.60000 E0.10446 F2400.00000
G1 X116.35263 Y113.54900 Z29.60000 E0.36208 F2400.00000
G1 X115.54900 Y114.35263 Z29.60000 E0.03750 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1181
G0 X115.15300 Y113.15300 Z30.00000 F20000.00000
G0 X115.39500 Y138.60500 Z30.00000 F20000.00000
G0 X115.39500 Y138.60500 Z29.80000 F20000.00000
; Layers: 1182
G1 Z29.80000
; Move to next
G0 X115.39500 Y138.60500 Z29.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.39500 Y138.60500 Z29.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X115.39500 Y126.27400 Z29.80000 E0.40692 F2400.00000
G1 X127.73300 Y126.27400 Z29.80000 E0.40715 F2400.00000
G1 X127.73300 Y138.60500 Z29.80000 E0.40692 F2400.00000
G1 X115.39500 Y138.60500 Z29.80000 E0.40715 F2400.00000
G1 X115.39500 Y138.60500 Z29.80000 E-0.76000 F2400.00000
G1 X115.39500 Y138.60500 Z29.80000 E-0.04000 F2400.00000
G0 X115.39500 Y135.89555 Z29.80000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z30.10000 F20000.00000
G0 X115.79100 Y134.63539 F20000.00000
G0 Z29.80000 F20000.00000
G0 X115.79100 Y134.63539 Z29.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X119.36460 Y138.20900 Z29.80000 E0.16678 F2400.00000
G1 X121.84367 Y138.20900 Z29.80000 E0.08181 F2400.00000
G1 X127.33700 Y132.71566 Z29.80000 E0.25637 F2400.00000
G1 X126.90236 Y138.20900 Z29.80000 E0.18185 F2400.00000
G1 X115.79100 Y127.09763 Z29.80000 E0.51856 F2400.00000
G1 X115.79100 Y129.18615 Z29.80000 E0.06892 F2400.00000
G1 X118.30714 Y126.67000 Z29.80000 E0.11743 F2400.00000
G1 X122.90112 Y126.67000 Z29.80000 E0.15160 F2400.00000
G1 X127.33700 Y131.10588 Z29.80000 E0.20702 F2400.00000
G1 X125.84490 Y126.67000 Z29.80000 E0.15444 F2400.00000
G1 X115.79100 Y136.72391 Z29.80000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1183
G0 X115.39500 Y138.60500 Z30.20000 F20000.00000
G0 X140.60500 Y138.60500 Z30.20000 F20000.00000
G0 X140.60500 Y138.60500 Z30.00000 F20000.00000
G0 X140.60500 Y138.60500 Z29.80000 F20000.00000
; Layers: 1184
G1 Z29.80000
; Move to next
G0 X140.60500 Y138.60500 Z29.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X140.60500 Y138.60500 Z29.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.27400 Y138.60500 Z29.80000 E0.40692 F2400.00000
G1 X128.27400 Y126.27400 Z29.80000 E0.40692 F2400.00000
G1 X140.60500 Y126.27400 Z29.80000 E0.40692 F2400.00000
G1 X140.60500 Y138.60500 Z29.80000 E0.40692 F2400.00000
G1 X140.60500 Y138.60500 Z29.80000 E-0.76000 F2400.00000
G1 X140.60500 Y138.60500 Z29.80000 E-0.04000 F2400.00000
G0 X137.89555 Y138.60500 Z29.80000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z30.10000 F20000.00000
G0 X136.91918 Y138.20900 F20000.00000
G0 Z29.80000 F20000.00000
G0 X136.91918 Y138.20900 Z29.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.20900 Y134.91918 Z29.80000 E0.15353 F2400.00000
G1 X140.20900 Y128.90236 Z29.80000 E0.19856 F2400.00000
G1 X137.97664 Y126.67000 Z29.80000 E0.10418 F2400.00000
G1 X140.20900 Y127.38142 Z29.80000 E0.07732 F2400.00000
G1 X129.38142 Y138.20900 Z29.80000 E0.50531 F2400.00000
G1 X134.44012 Y138.20900 Z29.80000 E0.16694 F2400.00000
G1 X128.67000 Y132.43888 Z29.80000 E0.26929 F2400.00000
G1 X128.67000 Y131.38266 Z29.80000 E0.03486 F2400.00000
G1 X133.38266 Y126.67000 Z29.80000 E0.21994 F2400.00000
G1 X130.43888 Y126.67000 Z29.80000 E0.09714 F2400.00000
G1 X140.20900 Y136.44012 Z29.80000 E0.45596 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1185
G0 X140.60500 Y138.60500 Z30.20000 F20000.00000
G0 X140.60500 Y113.39500 Z30.20000 F20000.00000
G0 X140.60500 Y113.39500 Z30.00000 F20000.00000
G0 X140.60500 Y113.39500 Z29.80000 F20000.00000
; Layers: 1186
G1 Z29.80000
; Move to next
G0 X140.60500 Y113.39500 Z29.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X140.60500 Y113.39500 Z29.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X140.60500 Y125.73300 Z29.80000 E0.40715 F2400.00000
G1 X128.27400 Y125.73300 Z29.80000 E0.40692 F2400.00000
G1 X128.27400 Y113.39500 Z29.80000 E0.40715 F2400.00000
G1 X140.60500 Y113.39500 Z29.80000 E0.40692 F2400.00000
G1 X140.60500 Y113.39500 Z29.80000 E-0.76000 F2400.00000
G1 X140.60500 Y113.39500 Z29.80000 E-0.00000 F2400.00000
G1 X140.60500 Y113.39500 Z29.80000 E-0.04000 F2400.00000
G0 X140.60500 Y116.10444 Z29.80000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z30.10000 F20000.00000
G0 X140.20900 Y121.36460 F20000.00000
G0 Z29.80000 F20000.00000
G0 X140.20900 Y121.36460 Z29.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X132.63539 Y113.79100 Z29.80000 E0.35345 F2400.00000
G1 X131.18615 Y113.79100 Z29.80000 E0.04783 F2400.00000
G1 X128.67000 Y116.30714 Z29.80000 E0.11743 F2400.00000
G1 X128.67000 Y117.36336 Z29.80000 E0.03486 F2400.00000
G1 X136.64364 Y125.33700 Z29.80000 E0.37212 F2400.00000
G1 X140.20900 Y119.84367 Z29.80000 E0.21611 F2400.00000
G1 X134.71566 Y125.33700 Z29.80000 E0.25637 F2400.00000
G1 X129.10588 Y125.33700 Z29.80000 E0.18512 F2400.00000
G1 X128.67000 Y124.90112 Z29.80000 E0.02034 F2400.00000
G1 X128.67000 Y123.84490 Z29.80000 E0.03486 F2400.00000
G1 X138.72391 Y113.79100 Z29.80000 E0.46921 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1187
G0 X140.60500 Y113.39500 Z30.20000 F20000.00000
G0 X115.39500 Y113.39500 Z30.20000 F20000.00000
G0 X115.39500 Y113.39500 Z30.00000 F20000.00000
G0 X115.39500 Y113.39500 Z29.80000 F20000.00000
; Layers: 1188
G1 Z29.80000
; Move to next
G0 X115.39500 Y113.39500 Z29.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.39500 Y113.39500 Z29.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X127.73300 Y113.39500 Z29.80000 E0.40715 F2400.00000
G1 X127.73300 Y125.73300 Z29.80000 E0.40715 F2400.00000
G1 X115.39500 Y125.73300 Z29.80000 E0.40715 F2400.00000
G1 X115.39500 Y113.39500 Z29.80000 E0.40715 F2400.00000
G1 X115.45600 Y113.45600 Z29.80000 E0.00280 F2400.00000
G1 X118.10444 Y113.39500 Z29.80000 E-0.76000 F2400.00000
G1 X118.10444 Y113.39500 Z29.80000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z30.10000 F20000.00000
G0 X116.11063 Y113.79100 F20000.00000
G0 Z29.80000 F20000.00000
G0 X116.11063 Y113.79100 Z29.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X115.79100 Y114.11063 Z29.80000 E0.01492 F2400.00000
G1 X115.79100 Y119.55988 Z29.80000 E0.17983 F2400.00000
G1 X121.56812 Y125.33700 Z29.80000 E0.26961 F2400.00000
G1 X119.64014 Y125.33700 Z29.80000 E0.06362 F2400.00000
G1 X127.33700 Y117.64014 Z29.80000 E0.35921 F2400.00000
G1 X127.33700 Y116.03036 Z29.80000 E0.05312 F2400.00000
G1 X125.09763 Y113.79100 Z29.80000 E0.10451 F2400.00000
G1 X123.64839 Y113.79100 Z29.80000 E0.04783 F2400.00000
G1 X115.79100 Y121.64839 Z29.80000 E0.36670 F2400.00000
G1 X127.33700 Y123.56812 Z29.80000 E0.38625 F2400.00000
G1 X117.55988 Y113.79100 Z29.80000 E0.45629 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1189
G0 X115.45600 Y113.45600 Z30.00000 F20000.00000
G1 E0.80000 F1800.00000
G1 X140.54401 Y113.45600 Z30.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z30.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z30.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z30.00000 E0.82790 F2400.00000
; Layers: 1190
G0 X115.45600 Y113.45600 Z30.20000 F2400.00000
G1 X140.54401 Y113.45600 Z30.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z30.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z30.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z30.20000 E0.82790 F2400.00000
; Layers: 1191
G0 X115.45600 Y113.45600 Z30.40000 F2400.00000
G1 X140.54401 Y113.45600 Z30.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z30.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z30.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z30.40000 E0.82790 F2400.00000
; Layers: 1192
G0 X115.45600 Y113.45600 Z30.60000 F2400.00000
G1 X140.54401 Y113.45600 Z30.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z30.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z30.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z30.60000 E0.82790 F2400.00000
; Layers: 1193
G0 X115.45600 Y113.45600 Z30.80000 F2400.00000
G1 X140.54401 Y113.45600 Z30.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z30.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z30.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z30.80000 E0.82790 F2400.00000
; Layers: 1194
G0 X115.45600 Y113.45600 Z31.00000 F2400.00000
G1 X140.54401 Y113.45600 Z31.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z31.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z31.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z31.00000 E0.82790 F2400.00000
; Layers: 1195
G0 X115.45600 Y113.45600 Z31.20000 F2400.00000
G1 X140.54401 Y113.45600 Z31.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z31.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z31.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z31.20000 E0.82790 F2400.00000
; Layers: 1196
G0 X115.45600 Y113.45600 Z31.40000 F2400.00000
G1 X140.54401 Y113.45600 Z31.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z31.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z31.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z31.40000 E0.82790 F2400.00000
; Layers: 1197
G0 X115.45600 Y113.45600 Z31.60000 F2400.00000
G1 X140.54401 Y113.45600 Z31.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z31.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z31.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z31.60000 E0.82790 F2400.00000
; Layers: 1198
G0 X115.45600 Y113.45600 Z31.80000 F2400.00000
G1 X140.54401 Y113.45600 Z31.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z31.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z31.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z31.80000 E0.82790 F2400.00000
; Layers: 1199
G0 X115.45600 Y113.45600 Z32.00000 F2400.00000
G1 X140.54401 Y113.45600 Z32.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z32.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z32.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z32.00000 E0.82790 F2400.00000
; Layers: 1200
G0 X115.45600 Y113.45600 Z32.20000 F2400.00000
G1 X140.54401 Y113.45600 Z32.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z32.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z32.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z32.20000 E0.82790 F2400.00000
; Layers: 1201
G0 X115.45600 Y113.45600 Z32.40000 F2400.00000
G1 X140.54401 Y113.45600 Z32.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z32.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z32.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z32.40000 E0.82790 F2400.00000
; Layers: 1202
G0 X115.45600 Y113.45600 Z32.60000 F2400.00000
G1 X140.54401 Y113.45600 Z32.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z32.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z32.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z32.60000 E0.82790 F2400.00000
; Layers: 1203
G0 X115.45600 Y113.45600 Z32.80000 F2400.00000
G1 X140.54401 Y113.45600 Z32.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z32.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z32.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z32.80000 E0.82790 F2400.00000
; Layers: 1204
G0 X115.45600 Y113.45600 Z33.00000 F2400.00000
G1 X140.54401 Y113.45600 Z33.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z33.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z33.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z33.00000 E0.82790 F2400.00000
; Layers: 1205
G0 X115.45600 Y113.45600 Z33.20000 F2400.00000
G1 X140.54401 Y113.45600 Z33.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z33.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z33.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z33.20000 E0.82790 F2400.00000
; Layers: 1206
G0 X115.45600 Y113.45600 Z33.40000 F2400.00000
G1 X140.54401 Y113.45600 Z33.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z33.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z33.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z33.40000 E0.82790 F2400.00000
; Layers: 1207
G0 X115.45600 Y113.45600 Z33.60000 F2400.00000
G1 X140.54401 Y113.45600 Z33.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z33.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z33.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z33.60000 E0.82790 F2400.00000
; Layers: 1208
G0 X115.45600 Y113.45600 Z33.80000 F2400.00000
G1 X140.54401 Y113.45600 Z33.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z33.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z33.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z33.80000 E0.82790 F2400.00000
; Layers: 1209
G0 X115.45600 Y113.45600 Z34.00000 F2400.00000
G1 X140.54401 Y113.45600 Z34.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z34.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z34.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z34.00000 E0.82790 F2400.00000
; Layers: 1210
G0 X115.45600 Y113.45600 Z34.20000 F2400.00000
G1 X140.54401 Y113.45600 Z34.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z34.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z34.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z34.20000 E0.82790 F2400.00000
; Layers: 1211
G0 X115.45600 Y113.45600 Z34.40000 F2400.00000
G1 X140.54401 Y113.45600 Z34.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z34.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z34.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z34.40000 E0.82790 F2400.00000
; Layers: 1212
G0 X115.45600 Y113.45600 Z34.60000 F2400.00000
G1 X140.54401 Y113.45600 Z34.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z34.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z34.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z34.60000 E0.82790 F2400.00000
; Layers: 1213
G0 X115.45600 Y113.45600 Z34.80000 F2400.00000
G1 X140.54401 Y113.45600 Z34.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z34.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z34.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z34.80000 E0.82790 F2400.00000
; Layers: 1214
G0 X115.45600 Y113.45600 Z35.00000 F2400.00000
G1 X140.54401 Y113.45600 Z35.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z35.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z35.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z35.00000 E0.82790 F2400.00000
; Layers: 1215
G0 X115.45600 Y113.45600 Z35.20000 F2400.00000
G1 X140.54401 Y113.45600 Z35.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z35.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z35.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z35.20000 E0.82790 F2400.00000
; Layers: 1216
G0 X115.45600 Y113.45600 Z35.40000 F2400.00000
G1 X140.54401 Y113.45600 Z35.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z35.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z35.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z35.40000 E0.82790 F2400.00000
; Layers: 1217
G0 X115.45600 Y113.45600 Z35.60000 F2400.00000
G1 X140.54401 Y113.45600 Z35.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z35.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z35.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z35.60000 E0.82790 F2400.00000
; Layers: 1218
G0 X115.45600 Y113.45600 Z35.80000 F2400.00000
G1 X140.54401 Y113.45600 Z35.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z35.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z35.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z35.80000 E0.82790 F2400.00000
; Layers: 1219
G0 X115.45600 Y113.45600 Z36.00000 F2400.00000
G1 X140.54401 Y113.45600 Z36.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z36.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z36.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z36.00000 E0.82790 F2400.00000
; Layers: 1220
G0 X115.45600 Y113.45600 Z36.20000 F2400.00000
G1 X140.54401 Y113.45600 Z36.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z36.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z36.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z36.20000 E0.82790 F2400.00000
; Layers: 1221
G0 X115.45600 Y113.45600 Z36.40000 F2400.00000
G1 X140.54401 Y113.45600 Z36.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z36.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z36.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z36.40000 E0.82790 F2400.00000
; Layers: 1222
G0 X115.45600 Y113.45600 Z36.60000 F2400.00000
G1 X140.54401 Y113.45600 Z36.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z36.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z36.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z36.60000 E0.82790 F2400.00000
; Layers: 1223
G0 X115.45600 Y113.45600 Z36.80000 F2400.00000
G1 X140.54401 Y113.45600 Z36.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z36.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z36.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z36.80000 E0.82790 F2400.00000
; Layers: 1224
G0 X115.45600 Y113.45600 Z37.00000 F2400.00000
G1 X140.54401 Y113.45600 Z37.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z37.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z37.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z37.00000 E0.82790 F2400.00000
; Layers: 1225
G0 X115.45600 Y113.45600 Z37.20000 F2400.00000
G1 X140.54401 Y113.45600 Z37.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z37.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z37.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z37.20000 E0.82790 F2400.00000
; Layers: 1226
G0 X115.45600 Y113.45600 Z37.40000 F2400.00000
G1 X140.54401 Y113.45600 Z37.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z37.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z37.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z37.40000 E0.82790 F2400.00000
; Layers: 1227
G0 X115.45600 Y113.45600 Z37.60000 F2400.00000
G1 X140.54401 Y113.45600 Z37.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z37.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z37.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z37.60000 E0.82790 F2400.00000
; Layers: 1228
G0 X115.45600 Y113.45600 Z37.80000 F2400.00000
G1 X140.54401 Y113.45600 Z37.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z37.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z37.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z37.80000 E0.82790 F2400.00000
; Layers: 1229
G0 X115.45600 Y113.45600 Z38.00000 F2400.00000
G1 X140.54401 Y113.45600 Z38.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z38.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z38.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z38.00000 E0.82790 F2400.00000
; Layers: 1230
G0 X115.45600 Y113.45600 Z38.20000 F2400.00000
G1 X140.54401 Y113.45600 Z38.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z38.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z38.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z38.20000 E0.82790 F2400.00000
; Layers: 1231
G0 X115.45600 Y113.45600 Z38.40000 F2400.00000
G1 X140.54401 Y113.45600 Z38.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z38.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z38.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z38.40000 E0.82790 F2400.00000
; Layers: 1232
G0 X115.45600 Y113.45600 Z38.60000 F2400.00000
G1 X140.54401 Y113.45600 Z38.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z38.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z38.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z38.60000 E0.82790 F2400.00000
; Layers: 1233
G0 X115.45600 Y113.45600 Z38.80000 F2400.00000
G1 X140.54401 Y113.45600 Z38.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z38.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z38.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z38.80000 E0.82790 F2400.00000
; Layers: 1234
G0 X115.45600 Y113.45600 Z39.00000 F2400.00000
G1 X140.54401 Y113.45600 Z39.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z39.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z39.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z39.00000 E0.82790 F2400.00000
; Layers: 1235
G0 X115.45600 Y113.45600 Z39.20000 F2400.00000
G1 X140.54401 Y113.45600 Z39.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z39.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z39.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z39.20000 E0.82790 F2400.00000
; Layers: 1236
; --- Pre-Floor Helical Wall Cap ---
G0 X115.45600 Y113.45600 Z39.40000 F20000.00000
G0 X115.45600 Y113.45600 Z39.40000 F2400.00000
G1 X140.54401 Y113.45600 Z39.40000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z39.40000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z39.40000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z39.40000 E0.82790 F2400.00000
G0 X115.45600 Y113.45600 Z39.40000 F2400.00000
G0 X115.45600 Y113.45600 Z39.40000 F2400.00000
G1 X115.79755 Y113.79755 Z39.40000 E0.01594 F1800.00000
G1 X140.20246 Y113.79755 Z39.40000 E0.80536 F1800.00000
G1 X140.20246 Y138.20246 Z39.40000 E0.80536 F1800.00000
G1 X115.79755 Y138.20246 Z39.40000 E0.80536 F1800.00000
G1 X115.79755 Y113.79755 Z39.40000 E0.80536 F1800.00000
G0 X115.79755 Y113.79755 Z39.40000 F20000.00000
G1 X116.13910 Y114.13910 Z39.40000 E0.01594 F1800.00000
G1 X139.86091 Y114.13910 Z39.40000 E0.78282 F1800.00000
G1 X139.86091 Y137.86091 Z39.40000 E0.78282 F1800.00000
G1 X116.13910 Y137.86091 Z39.40000 E0.78282 F1800.00000
G1 X116.13910 Y114.13910 Z39.40000 E0.78282 F1800.00000
G0 X116.13910 Y114.13910 Z39.40000 F20000.00000
G1 X116.48065 Y114.48065 Z39.40000 E0.01594 F1700.00000
G1 X139.51936 Y114.48065 Z39.40000 E0.76028 F1700.00000
G1 X139.51936 Y137.51936 Z39.40000 E0.76028 F1700.00000
G1 X116.48065 Y137.51936 Z39.40000 E0.76028 F1700.00000
G1 X116.48065 Y114.48065 Z39.40000 E0.76028 F1700.00000
G0 X116.48065 Y114.48065 Z39.40000 F20000.00000
G1 X116.82220 Y114.82220 Z39.40000 E0.01594 F1700.00000
G1 X139.17781 Y114.82220 Z39.40000 E0.73773 F1700.00000
G1 X139.17781 Y137.17781 Z39.40000 E0.73773 F1700.00000
G1 X116.82220 Y137.17781 Z39.40000 E0.73773 F1700.00000
G1 X116.82220 Y114.82220 Z39.40000 E0.73773 F1700.00000
G0 X116.82220 Y114.82220 Z39.40000 F20000.00000
G1 X117.16375 Y115.16375 Z39.40000 E0.01594 F1700.00000
G1 X138.83626 Y115.16375 Z39.40000 E0.71519 F1700.00000
G1 X138.83626 Y136.83626 Z39.40000 E0.71519 F1700.00000
G1 X117.16375 Y136.83626 Z39.40000 E0.71519 F1700.00000
G1 X117.16375 Y115.16375 Z39.40000 E0.71519 F1700.00000
G0 X117.16375 Y115.16375 Z39.40000 F20000.00000
G1 X117.50530 Y115.50530 Z39.40000 E0.01594 F1700.00000
G1 X138.49471 Y115.50530 Z39.40000 E0.69265 F1700.00000
G1 X138.49471 Y136.49471 Z39.40000 E0.69265 F1700.00000
G1 X117.50530 Y136.49471 Z39.40000 E0.69265 F1700.00000
G1 X117.50530 Y115.50530 Z39.40000 E0.69265 F1700.00000
G0 X117.50530 Y115.50530 Z39.40000 F20000.00000
G1 X117.84685 Y115.84685 Z39.40000 E0.01594 F1600.00000
G1 X138.15316 Y115.84685 Z39.40000 E0.67011 F1600.00000
G1 X138.15316 Y136.15316 Z39.40000 E0.67011 F1600.00000
G1 X117.84685 Y136.15316 Z39.40000 E0.67011 F1600.00000
G1 X117.84685 Y115.84685 Z39.40000 E0.67011 F1600.00000
G0 X117.84685 Y115.84685 Z39.40000 F20000.00000
G1 X118.18840 Y116.18840 Z39.40000 E0.01594 F1600.00000
G1 X137.81161 Y116.18840 Z39.40000 E0.64757 F1600.00000
G1 X137.81161 Y135.81161 Z39.40000 E0.64757 F1600.00000
G1 X118.18840 Y135.81161 Z39.40000 E0.64757 F1600.00000
G1 X118.18840 Y116.18840 Z39.40000 E0.64757 F1600.00000
G0 X118.18840 Y116.18840 Z39.40000 F20000.00000
G1 X118.52995 Y116.52995 Z39.40000 E0.01594 F1600.00000
G1 X137.47006 Y116.52995 Z39.40000 E0.62502 F1600.00000
G1 X137.47006 Y135.47006 Z39.40000 E0.62502 F1600.00000
G1 X118.52995 Y135.47006 Z39.40000 E0.62502 F1600.00000
G1 X118.52995 Y116.52995 Z39.40000 E0.62502 F1600.00000
G0 X118.52995 Y116.52995 Z39.40000 F20000.00000
G1 X118.87150 Y116.87150 Z39.40000 E0.01594 F1600.00000
G1 X137.12851 Y116.87150 Z39.40000 E0.60248 F1600.00000
G1 X137.12851 Y135.12851 Z39.40000 E0.60248 F1600.00000
G1 X118.87150 Y135.12851 Z39.40000 E0.60248 F1600.00000
G1 X118.87150 Y116.87150 Z39.40000 E0.60248 F1600.00000
G0 X118.87150 Y116.87150 Z39.40000 F20000.00000
G1 X119.21305 Y117.21305 Z39.40000 E0.01594 F1500.00000
G1 X136.78696 Y117.21305 Z39.40000 E0.57994 F1500.00000
G1 X136.78696 Y134.78696 Z39.40000 E0.57994 F1500.00000
G1 X119.21305 Y134.78696 Z39.40000 E0.57994 F1500.00000
G1 X119.21305 Y117.21305 Z39.40000 E0.57994 F1500.00000
G0 X119.21305 Y117.21305 Z39.40000 F20000.00000
G1 X119.55460 Y117.55460 Z39.40000 E0.01594 F1500.00000
G1 X136.44541 Y117.55460 Z39.40000 E0.55740 F1500.00000
G1 X136.44541 Y134.44541 Z39.40000 E0.55740 F1500.00000
G1 X119.55460 Y134.44541 Z39.40000 E0.55740 F1500.00000
G1 X119.55460 Y117.55460 Z39.40000 E0.55740 F1500.00000
G0 X119.55460 Y117.55460 Z39.40000 F20000.00000
G1 X119.89615 Y117.89615 Z39.40000 E0.01594 F1500.00000
G1 X136.10386 Y117.89615 Z39.40000 E0.53485 F1500.00000
G1 X136.10386 Y134.10386 Z39.40000 E0.53485 F1500.00000
G1 X119.89615 Y134.10386 Z39.40000 E0.53485 F1500.00000
G1 X119.89615 Y117.89615 Z39.40000 E0.53485 F1500.00000
G0 X119.89615 Y117.89615 Z39.40000 F20000.00000
G1 X120.23770 Y118.23770 Z39.40000 E0.01594 F1500.00000
G1 X135.76231 Y118.23770 Z39.40000 E0.51231 F1500.00000
G1 X135.76231 Y133.76231 Z39.40000 E0.51231 F1500.00000
G1 X120.23770 Y133.76231 Z39.40000 E0.51231 F1500.00000
G1 X120.23770 Y118.23770 Z39.40000 E0.51231 F1500.00000
G0 X120.23770 Y118.23770 Z39.40000 F20000.00000
G1 X120.57925 Y118.57925 Z39.40000 E0.01594 F1400.00000
G1 X135.42076 Y118.57925 Z39.40000 E0.48977 F1400.00000
G1 X135.42076 Y133.42076 Z39.40000 E0.48977 F1400.00000
G1 X120.57925 Y133.42076 Z39.40000 E0.48977 F1400.00000
G1 X120.57925 Y118.57925 Z39.40000 E0.48977 F1400.00000
G0 X120.57925 Y118.57925 Z39.40000 F20000.00000
G1 X120.92080 Y118.92080 Z39.40000 E0.01594 F1400.00000
G1 X135.07921 Y118.92080 Z39.40000 E0.46723 F1400.00000
G1 X135.07921 Y133.07921 Z39.40000 E0.46723 F1400.00000
G1 X120.92080 Y133.07921 Z39.40000 E0.46723 F1400.00000
G1 X120.92080 Y118.92080 Z39.40000 E0.46723 F1400.00000
G0 X120.92080 Y118.92080 Z39.40000 F20000.00000
G1 X121.26235 Y119.26235 Z39.40000 E0.01594 F1400.00000
G1 X134.73766 Y119.26235 Z39.40000 E0.44469 F1400.00000
G1 X134.73766 Y132.73766 Z39.40000 E0.44469 F1400.00000
G1 X121.26235 Y132.73766 Z39.40000 E0.44469 F1400.00000
G1 X121.26235 Y119.26235 Z39.40000 E0.44469 F1400.00000
G0 X121.26235 Y119.26235 Z39.40000 F20000.00000
G1 X121.60390 Y119.60390 Z39.40000 E0.01594 F1400.00000
G1 X134.39611 Y119.60390 Z39.40000 E0.42214 F1400.00000
G1 X134.39611 Y132.39611 Z39.40000 E0.42214 F1400.00000
G1 X121.60390 Y132.39611 Z39.40000 E0.42214 F1400.00000
G1 X121.60390 Y119.60390 Z39.40000 E0.42214 F1400.00000
G0 X121.60390 Y119.60390 Z39.40000 F20000.00000
G1 X121.94545 Y119.94545 Z39.40000 E0.01594 F1300.00000
G1 X134.05456 Y119.94545 Z39.40000 E0.39960 F1300.00000
G1 X134.05456 Y132.05456 Z39.40000 E0.39960 F1300.00000
G1 X121.94545 Y132.05456 Z39.40000 E0.39960 F1300.00000
G1 X121.94545 Y119.94545 Z39.40000 E0.39960 F1300.00000
G0 X121.94545 Y119.94545 Z39.40000 F20000.00000
G1 X122.28700 Y120.28700 Z39.40000 E0.01594 F1300.00000
G1 X133.71301 Y120.28700 Z39.40000 E0.37706 F1300.00000
G1 X133.71301 Y131.71301 Z39.40000 E0.37706 F1300.00000
G1 X122.28700 Y131.71301 Z39.40000 E0.37706 F1300.00000
G1 X122.28700 Y120.28700 Z39.40000 E0.37706 F1300.00000
G0 X122.28700 Y120.28700 Z39.40000 F20000.00000
G1 X122.62855 Y120.62855 Z39.40000 E0.01594 F1300.00000
G1 X133.37146 Y120.62855 Z39.40000 E0.35452 F1300.00000
G1 X133.37146 Y131.37146 Z39.40000 E0.35452 F1300.00000
G1 X122.62855 Y131.37146 Z39.40000 E0.35452 F1300.00000
G1 X122.62855 Y120.62855 Z39.40000 E0.35452 F1300.00000
G0 X122.62855 Y120.62855 Z39.40000 F20000.00000
G1 X122.97010 Y120.97010 Z39.40000 E0.01594 F1300.00000
G1 X133.02991 Y120.97010 Z39.40000 E0.33197 F1300.00000
G1 X133.02991 Y131.02991 Z39.40000 E0.33197 F1300.00000
G1 X122.97010 Y131.02991 Z39.40000 E0.33197 F1300.00000
G1 X122.97010 Y120.97010 Z39.40000 E0.33197 F1300.00000
G0 X122.97010 Y120.97010 Z39.40000 F20000.00000
G1 X123.31165 Y121.31165 Z39.40000 E0.01594 F1200.00000
G1 X132.68836 Y121.31165 Z39.40000 E0.30943 F1200.00000
G1 X132.68836 Y130.68836 Z39.40000 E0.30943 F1200.00000
G1 X123.31165 Y130.68836 Z39.40000 E0.30943 F1200.00000
G1 X123.31165 Y121.31165 Z39.40000 E0.30943 F1200.00000
G0 X123.31165 Y121.31165 Z39.40000 F20000.00000
G1 X123.65320 Y121.65320 Z39.40000 E0.01594 F1200.00000
G1 X132.34681 Y121.65320 Z39.40000 E0.28689 F1200.00000
G1 X132.34681 Y130.34681 Z39.40000 E0.28689 F1200.00000
G1 X123.65320 Y130.34681 Z39.40000 E0.28689 F1200.00000
G1 X123.65320 Y121.65320 Z39.40000 E0.28689 F1200.00000
G0 X123.65320 Y121.65320 Z39.40000 F20000.00000
G1 X123.99475 Y121.99475 Z39.40000 E0.01594 F1200.00000
G1 X132.00526 Y121.99475 Z39.40000 E0.26435 F1200.00000
G1 X132.00526 Y130.00526 Z39.40000 E0.26435 F1200.00000
G1 X123.99475 Y130.00526 Z39.40000 E0.26435 F1200.00000
G1 X123.99475 Y121.99475 Z39.40000 E0.26435 F1200.00000
G0 X123.99475 Y121.99475 Z39.40000 F20000.00000
G1 X124.33630 Y122.33630 Z39.40000 E0.01594 F1200.00000
G1 X131.66371 Y122.33630 Z39.40000 E0.24180 F1200.00000
G1 X131.66371 Y129.66371 Z39.40000 E0.24180 F1200.00000
G1 X124.33630 Y129.66371 Z39.40000 E0.24180 F1200.00000
G1 X124.33630 Y122.33630 Z39.40000 E0.24180 F1200.00000
G0 X124.33630 Y122.33630 Z39.40000 F20000.00000
G1 X124.67785 Y122.67785 Z39.40000 E0.01594 F1100.00000
G1 X131.32216 Y122.67785 Z39.40000 E0.21926 F1100.00000
G1 X131.32216 Y129.32216 Z39.40000 E0.21926 F1100.00000
G1 X124.67785 Y129.32216 Z39.40000 E0.21926 F1100.00000
G1 X124.67785 Y122.67785 Z39.40000 E0.21926 F1100.00000
G0 X124.67785 Y122.67785 Z39.40000 F20000.00000
G1 X125.01940 Y123.01940 Z39.40000 E0.01594 F1100.00000
G1 X130.98061 Y123.01940 Z39.40000 E0.19672 F1100.00000
G1 X130.98061 Y128.98061 Z39.40000 E0.19672 F1100.00000
G1 X125.01940 Y128.98061 Z39.40000 E0.19672 F1100.00000
G1 X125.01940 Y123.01940 Z39.40000 E0.19672 F1100.00000
G0 X125.01940 Y123.01940 Z39.40000 F20000.00000
G1 X125.36095 Y123.36095 Z39.40000 E0.01594 F1100.00000
G1 X130.63906 Y123.36095 Z39.40000 E0.17418 F1100.00000
G1 X130.63906 Y128.63906 Z39.40000 E0.17418 F1100.00000
G1 X125.36095 Y128.63906 Z39.40000 E0.17418 F1100.00000
G1 X125.36095 Y123.36095 Z39.40000 E0.17418 F1100.00000
G0 X125.36095 Y123.36095 Z39.40000 F20000.00000
G1 X125.70250 Y123.70250 Z39.40000 E0.01594 F1100.00000
G1 X130.29751 Y123.70250 Z39.40000 E0.15164 F1100.00000
G1 X130.29751 Y128.29751 Z39.40000 E0.15164 F1100.00000
G1 X125.70250 Y128.29751 Z39.40000 E0.15164 F1100.00000
G1 X125.70250 Y123.70250 Z39.40000 E0.15164 F1100.00000
G0 X125.70250 Y123.70250 Z39.40000 F20000.00000
G1 X126.04405 Y124.04405 Z39.40000 E0.01594 F1000.00000
G1 X129.95596 Y124.04405 Z39.40000 E0.12909 F1000.00000
G1 X129.95596 Y127.95596 Z39.40000 E0.12909 F1000.00000
G1 X126.04405 Y127.95596 Z39.40000 E0.12909 F1000.00000
G1 X126.04405 Y124.04405 Z39.40000 E0.12909 F1000.00000
G0 X126.04405 Y124.04405 Z39.40000 F20000.00000
G1 X126.38560 Y124.38560 Z39.40000 E0.01594 F1000.00000
G1 X129.61441 Y124.38560 Z39.40000 E0.10655 F1000.00000
G1 X129.61441 Y127.61441 Z39.40000 E0.10655 F1000.00000
G1 X126.38560 Y127.61441 Z39.40000 E0.10655 F1000.00000
G1 X126.38560 Y124.38560 Z39.40000 E0.10655 F1000.00000
G0 X126.38560 Y124.38560 Z39.40000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 1237
G1 Z39.60000
; Move to next
G0 X115.45600 Y113.45600 Z39.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.45600 Y113.45600 Z39.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X140.54401 Y113.45600 Z39.60000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z39.60000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z39.60000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z39.60000 E0.82790 F2400.00000
G1 X118.16545 Y113.45600 Z39.60000 E-0.76000 F2400.00000
G1 X118.16545 Y113.45600 Z39.60000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z39.90000 F20000.00000
G0 X117.62088 Y113.85200 F20000.00000
G0 Z39.60000 F20000.00000
G0 X117.62088 Y113.85200 Z39.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.14801 Y136.37913 Z39.60000 E1.05132 F2400.00000
G1 X136.98017 Y138.14801 Z39.60000 E0.11973 F2400.00000
G1 X140.14801 Y134.98017 Z39.60000 E0.14784 F2400.00000
G1 X140.14801 Y127.44241 Z39.60000 E0.24875 F2400.00000
G1 X129.44241 Y138.14801 Z39.60000 E0.49962 F2400.00000
G1 X121.90465 Y138.14801 Z39.60000 E0.24875 F2400.00000
G1 X140.14801 Y119.90465 Z39.60000 E0.85140 F2400.00000
G1 X138.66290 Y113.85200 Z39.60000 E0.20566 F2400.00000
G1 X115.85200 Y136.66290 Z39.60000 E1.06456 F2400.00000
G1 X119.30361 Y138.14801 Z39.60000 E0.12400 F2400.00000
G1 X115.85200 Y134.69640 Z39.60000 E0.16108 F2400.00000
G1 X115.85200 Y129.12514 Z39.60000 E0.18385 F2400.00000
G1 X131.12514 Y113.85200 Z39.60000 E0.71278 F2400.00000
G1 X132.69640 Y113.85200 Z39.60000 E0.05185 F2400.00000
G1 X140.14801 Y121.30361 Z39.60000 E0.34776 F2400.00000
G1 X140.14801 Y128.84137 Z39.60000 E0.24875 F2400.00000
G1 X125.15864 Y113.85200 Z39.60000 E0.69954 F2400.00000
G1 X123.58738 Y113.85200 Z39.60000 E0.05185 F2400.00000
G1 X115.85200 Y121.58738 Z39.60000 E0.36100 F2400.00000
G1 X115.85200 Y127.15864 Z39.60000 E0.18385 F2400.00000
G1 X126.84137 Y138.14801 Z39.60000 E0.51286 F2400.00000
G1 X134.37913 Y138.14801 Z39.60000 E0.24875 F2400.00000
G1 X115.85200 Y119.62088 Z39.60000 E0.86464 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1238
G1 Z39.80000
; Move to next
G0 X115.45600 Y113.45600 Z39.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.45600 Y113.45600 Z39.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X140.54401 Y113.45600 Z39.80000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z39.80000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z39.80000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z39.80000 E0.82790 F2400.00000
G1 X118.16545 Y113.45600 Z39.80000 E-0.76000 F2400.00000
G1 X118.16545 Y113.45600 Z39.80000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z40.10000 F20000.00000
G0 X117.62088 Y113.85200 F20000.00000
G0 Z39.80000 F20000.00000
G0 X117.62088 Y113.85200 Z39.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.14801 Y136.37913 Z39.80000 E1.05132 F2400.00000
G1 X136.98017 Y138.14801 Z39.80000 E0.11973 F2400.00000
G1 X140.14801 Y134.98017 Z39.80000 E0.14784 F2400.00000
G1 X140.14801 Y127.44241 Z39.80000 E0.24875 F2400.00000
G1 X129.44241 Y138.14801 Z39.80000 E0.49962 F2400.00000
G1 X121.90465 Y138.14801 Z39.80000 E0.24875 F2400.00000
G1 X140.14801 Y119.90465 Z39.80000 E0.85140 F2400.00000
G1 X138.66290 Y113.85200 Z39.80000 E0.20566 F2400.00000
G1 X115.85200 Y136.66290 Z39.80000 E1.06456 F2400.00000
G1 X119.30361 Y138.14801 Z39.80000 E0.12400 F2400.00000
G1 X115.85200 Y134.69640 Z39.80000 E0.16108 F2400.00000
G1 X115.85200 Y129.12514 Z39.80000 E0.18385 F2400.00000
G1 X131.12514 Y113.85200 Z39.80000 E0.71278 F2400.00000
G1 X132.69640 Y113.85200 Z39.80000 E0.05185 F2400.00000
G1 X140.14801 Y121.30361 Z39.80000 E0.34776 F2400.00000
G1 X140.14801 Y128.84137 Z39.80000 E0.24875 F2400.00000
G1 X125.15864 Y113.85200 Z39.80000 E0.69954 F2400.00000
G1 X123.58738 Y113.85200 Z39.80000 E0.05185 F2400.00000
G1 X115.85200 Y121.58738 Z39.80000 E0.36100 F2400.00000
G1 X115.85200 Y127.15864 Z39.80000 E0.18385 F2400.00000
G1 X126.84137 Y138.14801 Z39.80000 E0.51286 F2400.00000
G1 X134.37913 Y138.14801 Z39.80000 E0.24875 F2400.00000
G1 X115.85200 Y119.62088 Z39.80000 E0.86464 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1239
G1 Z40.00000
; Move to next
G0 X115.45600 Y113.45600 Z40.00000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.45600 Y113.45600 Z40.00000 F20000.00000
G1 E0.80000 F1800.00000
G1 X140.54401 Y113.45600 Z40.00000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z40.00000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z40.00000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z40.00000 E0.82790 F2400.00000
G1 X118.16545 Y113.45600 Z40.00000 E-0.76000 F2400.00000
G1 X118.16545 Y113.45600 Z40.00000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z40.30000 F20000.00000
G0 X117.62088 Y113.85200 F20000.00000
G0 Z40.00000 F20000.00000
G0 X117.62088 Y113.85200 Z40.00000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.14801 Y136.37913 Z40.00000 E1.05132 F2400.00000
G1 X136.98017 Y138.14801 Z40.00000 E0.11973 F2400.00000
G1 X140.14801 Y134.98017 Z40.00000 E0.14784 F2400.00000
G1 X140.14801 Y127.44241 Z40.00000 E0.24875 F2400.00000
G1 X129.44241 Y138.14801 Z40.00000 E0.49962 F2400.00000
G1 X121.90465 Y138.14801 Z40.00000 E0.24875 F2400.00000
G1 X140.14801 Y119.90465 Z40.00000 E0.85140 F2400.00000
G1 X138.66290 Y113.85200 Z40.00000 E0.20566 F2400.00000
G1 X115.85200 Y136.66290 Z40.00000 E1.06456 F2400.00000
G1 X119.30361 Y138.14801 Z40.00000 E0.12400 F2400.00000
G1 X115.85200 Y134.69640 Z40.00000 E0.16108 F2400.00000
G1 X115.85200 Y129.12514 Z40.00000 E0.18385 F2400.00000
G1 X131.12514 Y113.85200 Z40.00000 E0.71278 F2400.00000
G1 X132.69640 Y113.85200 Z40.00000 E0.05185 F2400.00000
G1 X140.14801 Y121.30361 Z40.00000 E0.34776 F2400.00000
G1 X140.14801 Y128.84137 Z40.00000 E0.24875 F2400.00000
G1 X125.15864 Y113.85200 Z40.00000 E0.69954 F2400.00000
G1 X123.58738 Y113.85200 Z40.00000 E0.05185 F2400.00000
G1 X115.85200 Y121.58738 Z40.00000 E0.36100 F2400.00000
G1 X115.85200 Y127.15864 Z40.00000 E0.18385 F2400.00000
G1 X126.84137 Y138.14801 Z40.00000 E0.51286 F2400.00000
G1 X134.37913 Y138.14801 Z40.00000 E0.24875 F2400.00000
G1 X115.85200 Y119.62088 Z40.00000 E0.86464 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1240
G1 Z40.20000
; Move to next
G0 X115.45600 Y113.45600 Z40.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X115.45600 Y113.45600 Z40.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X140.54401 Y113.45600 Z40.20000 E0.82790 F2400.00000
G1 X140.54401 Y138.54401 Z40.20000 E0.82790 F2400.00000
G1 X115.45600 Y138.54401 Z40.20000 E0.82790 F2400.00000
G1 X115.45600 Y113.45600 Z40.20000 E0.82790 F2400.00000
G1 X115.39500 Y113.39500 Z40.20000 E0.00280 F2400.00000
G1 X118.16545 Y113.45600 Z40.20000 E-0.76000 F2400.00000
G1 X118.16545 Y113.45600 Z40.20000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z40.50000 F20000.00000
G0 X117.62088 Y113.85200 F20000.00000
G0 Z40.20000 F20000.00000
G0 X117.62088 Y113.85200 Z40.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X140.14801 Y136.37913 Z40.20000 E1.05132 F2400.00000
G1 X136.98017 Y138.14801 Z40.20000 E0.11973 F2400.00000
G1 X140.14801 Y134.98017 Z40.20000 E0.14784 F2400.00000
G1 X140.14801 Y127.44241 Z40.20000 E0.24875 F2400.00000
G1 X129.44241 Y138.14801 Z40.20000 E0.49962 F2400.00000
G1 X121.90465 Y138.14801 Z40.20000 E0.24875 F2400.00000
G1 X140.14801 Y119.90465 Z40.20000 E0.85140 F2400.00000
G1 X138.66290 Y113.85200 Z40.20000 E0.20566 F2400.00000
G1 X115.85200 Y136.66290 Z40.20000 E1.06456 F2400.00000
G1 X119.30361 Y138.14801 Z40.20000 E0.12400 F2400.00000
G1 X115.85200 Y134.69640 Z40.20000 E0.16108 F2400.00000
G1 X115.85200 Y129.12514 Z40.20000 E0.18385 F2400.00000
G1 X131.12514 Y113.85200 Z40.20000 E0.71278 F2400.00000
G1 X132.69640 Y113.85200 Z40.20000 E0.05185 F2400.00000
G1 X140.14801 Y121.30361 Z40.20000 E0.34776 F2400.00000
G1 X140.14801 Y128.84137 Z40.20000 E0.24875 F2400.00000
G1 X125.15864 Y113.85200 Z40.20000 E0.69954 F2400.00000
G1 X123.58738 Y113.85200 Z40.20000 E0.05185 F2400.00000
G1 X115.85200 Y121.58738 Z40.20000 E0.36100 F2400.00000
G1 X115.85200 Y127.15864 Z40.20000 E0.18385 F2400.00000
G1 X126.84137 Y138.14801 Z40.20000 E0.51286 F2400.00000
G1 X134.37913 Y138.14801 Z40.20000 E0.24875 F2400.00000
G1 X115.85200 Y119.62088 Z40.20000 E0.86464 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 1241
G0 X115.39500 Y113.39500 Z40.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X127.73300 Y113.39500 Z40.40000 E0.40715 F2400.00000
G1 X127.73300 Y125.73300 Z40.40000 E0.40715 F2400.00000
G1 X115.39500 Y125.73300 Z40.40000 E0.40715 F2400.00000
G1 X115.39500 Y113.39500 Z40.40000 E0.40715 F2400.00000
G1 X118.10444 Y113.39500 Z40.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1242
G0 X115.39500 Y113.39500 Z40.80000 F20000.00000
G0 X128.27400 Y125.73300 Z40.80000 F20000.00000
G0 X128.27400 Y125.73300 Z40.60000 F20000.00000
G0 X128.27400 Y125.73300 Z40.40000 F20000.00000
; Layers: 1243
G0 X128.27400 Y125.73300 Z40.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.27400 Y113.39500 Z40.40000 E0.40715 F2400.00000
G1 X140.60500 Y113.39500 Z40.40000 E0.40692 F2400.00000
G1 X140.60500 Y125.73300 Z40.40000 E0.40715 F2400.00000
G1 X128.27400 Y125.73300 Z40.40000 E0.40692 F2400.00000
G1 X128.27400 Y123.02355 Z40.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1244
G0 X128.27400 Y125.73300 Z40.80000 F20000.00000
G0 X128.27400 Y126.27400 Z40.80000 F20000.00000
G0 X128.27400 Y126.27400 Z40.60000 F20000.00000
G0 X128.27400 Y126.27400 Z40.40000 F20000.00000
; Layers: 1245
G0 X128.27400 Y126.27400 Z40.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.60500 Y126.27400 Z40.40000 E0.40692 F2400.00000
G1 X140.60500 Y138.60500 Z40.40000 E0.40692 F2400.00000
G1 X128.27400 Y138.60500 Z40.40000 E0.40692 F2400.00000
G1 X128.27400 Y126.27400 Z40.40000 E0.40692 F2400.00000
G1 X130.98345 Y126.27400 Z40.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1246
G0 X128.27400 Y126.27400 Z40.80000 F20000.00000
G0 X127.73300 Y126.27400 Z40.80000 F20000.00000
G0 X127.73300 Y126.27400 Z40.60000 F20000.00000
G0 X127.73300 Y126.27400 Z40.40000 F20000.00000
; Layers: 1247
G0 X127.73300 Y126.27400 Z40.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.73300 Y138.60500 Z40.40000 E0.40692 F2400.00000
G1 X115.39500 Y138.60500 Z40.40000 E0.40715 F2400.00000
G1 X115.39500 Y126.27400 Z40.40000 E0.40692 F2400.00000
G1 X127.73300 Y126.27400 Z40.40000 E0.40715 F2400.00000
G1 X127.73300 Y128.98345 Z40.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1248
G0 X127.73300 Y126.27400 Z40.80000 F20000.00000
G0 X127.49000 Y125.49000 Z40.80000 F20000.00000
G0 X127.49000 Y125.49000 Z40.60000 F20000.00000
; Layers: 1249
G0 X127.49000 Y125.49000 Z40.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.15300 Y125.49000 Z40.60000 E0.40712 F2400.00000
G1 X115.15300 Y113.15300 Z40.60000 E0.40712 F2400.00000
G1 X127.49000 Y113.15300 Z40.60000 E0.40712 F2400.00000
G1 X127.49000 Y125.49000 Z40.60000 E0.40712 F2400.00000
G1 X124.78055 Y125.49000 Z40.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1250
G0 X127.49000 Y125.49000 Z41.00000 F20000.00000
G0 X128.51601 Y125.49000 Z41.00000 F20000.00000
G0 X128.51601 Y125.49000 Z40.80000 F20000.00000
G0 X128.51601 Y125.49000 Z40.60000 F20000.00000
; Layers: 1251
G0 X128.51601 Y125.49000 Z40.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.51601 Y113.15300 Z40.60000 E0.40712 F2400.00000
G1 X140.84700 Y113.15300 Z40.60000 E0.40692 F2400.00000
G1 X140.84700 Y125.49000 Z40.60000 E0.40712 F2400.00000
G1 X128.51601 Y125.49000 Z40.60000 E0.40692 F2400.00000
G1 X128.51601 Y122.78055 Z40.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1252
G0 X128.51601 Y125.49000 Z41.00000 F20000.00000
G0 X128.51601 Y126.51600 Z41.00000 F20000.00000
G0 X128.51601 Y126.51600 Z40.80000 F20000.00000
G0 X128.51601 Y126.51600 Z40.60000 F20000.00000
; Layers: 1253
G0 X128.51601 Y126.51600 Z40.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.84700 Y126.51600 Z40.60000 E0.40692 F2400.00000
G1 X140.84700 Y138.84700 Z40.60000 E0.40692 F2400.00000
G1 X128.51601 Y138.84700 Z40.60000 E0.40692 F2400.00000
G1 X128.51601 Y126.51600 Z40.60000 E0.40692 F2400.00000
G1 X131.22545 Y126.51600 Z40.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1254
G0 X128.51601 Y126.51600 Z41.00000 F20000.00000
G0 X127.49000 Y126.51600 Z41.00000 F20000.00000
G0 X127.49000 Y126.51600 Z40.80000 F20000.00000
G0 X127.49000 Y126.51600 Z40.60000 F20000.00000
; Layers: 1255
G0 X127.49000 Y126.51600 Z40.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.49000 Y138.84700 Z40.60000 E0.40692 F2400.00000
G1 X115.15300 Y138.84700 Z40.60000 E0.40712 F2400.00000
G1 X115.15300 Y126.51600 Z40.60000 E0.40692 F2400.00000
G1 X127.49000 Y126.51600 Z40.60000 E0.40712 F2400.00000
G1 X127.49000 Y129.22545 Z40.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1256
G0 X127.49000 Y126.51600 Z41.00000 F20000.00000
G0 X127.24700 Y125.24700 Z41.00000 F20000.00000
G0 X127.24700 Y125.24700 Z40.80000 F20000.00000
; Layers: 1257
G0 X127.24700 Y125.24700 Z40.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.91000 Y125.24700 Z40.80000 E0.40712 F2400.00000
G1 X114.91000 Y112.91000 Z40.80000 E0.40712 F2400.00000
G1 X127.24700 Y112.91000 Z40.80000 E0.40712 F2400.00000
G1 X127.24700 Y125.24700 Z40.80000 E0.40712 F2400.00000
G1 X124.53755 Y125.24700 Z40.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1258
G0 X127.24700 Y125.24700 Z41.20000 F20000.00000
G0 X128.75900 Y125.24700 Z41.20000 F20000.00000
G0 X128.75900 Y125.24700 Z41.00000 F20000.00000
G0 X128.75900 Y125.24700 Z40.80000 F20000.00000
; Layers: 1259
G0 X128.75900 Y125.24700 Z40.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.75900 Y112.91000 Z40.80000 E0.40712 F2400.00000
G1 X141.09000 Y112.91000 Z40.80000 E0.40692 F2400.00000
G1 X141.09000 Y125.24700 Z40.80000 E0.40712 F2400.00000
G1 X128.75900 Y125.24700 Z40.80000 E0.40692 F2400.00000
G1 X128.75900 Y122.53755 Z40.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1260
G0 X128.75900 Y125.24700 Z41.20000 F20000.00000
G0 X128.75900 Y126.75900 Z41.20000 F20000.00000
G0 X128.75900 Y126.75900 Z41.00000 F20000.00000
G0 X128.75900 Y126.75900 Z40.80000 F20000.00000
; Layers: 1261
G0 X128.75900 Y126.75900 Z40.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.09000 Y126.75900 Z40.80000 E0.40692 F2400.00000
G1 X141.09000 Y139.09000 Z40.80000 E0.40692 F2400.00000
G1 X128.75900 Y139.09000 Z40.80000 E0.40692 F2400.00000
G1 X128.75900 Y126.75900 Z40.80000 E0.40692 F2400.00000
G1 X131.46845 Y126.75900 Z40.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1262
G0 X128.75900 Y126.75900 Z41.20000 F20000.00000
G0 X127.24700 Y126.75900 Z41.20000 F20000.00000
G0 X127.24700 Y126.75900 Z41.00000 F20000.00000
G0 X127.24700 Y126.75900 Z40.80000 F20000.00000
; Layers: 1263
G0 X127.24700 Y126.75900 Z40.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.24700 Y139.09000 Z40.80000 E0.40692 F2400.00000
G1 X114.91000 Y139.09000 Z40.80000 E0.40712 F2400.00000
G1 X114.91000 Y126.75900 Z40.80000 E0.40692 F2400.00000
G1 X127.24700 Y126.75900 Z40.80000 E0.40712 F2400.00000
G1 X127.24700 Y129.46845 Z40.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1264
G0 X127.24700 Y126.75900 Z41.20000 F20000.00000
G0 X127.00500 Y125.00500 Z41.20000 F20000.00000
G0 X127.00500 Y125.00500 Z41.00000 F20000.00000
; Layers: 1265
G0 X127.00500 Y125.00500 Z41.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.66700 Y125.00500 Z41.00000 E0.40715 F2400.00000
G1 X114.66700 Y112.66700 Z41.00000 E0.40715 F2400.00000
G1 X127.00500 Y112.66700 Z41.00000 E0.40715 F2400.00000
G1 X127.00500 Y125.00500 Z41.00000 E0.40715 F2400.00000
G1 X124.29555 Y125.00500 Z41.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1266
G0 X127.00500 Y125.00500 Z41.40000 F20000.00000
G0 X129.00200 Y125.00500 Z41.40000 F20000.00000
G0 X129.00200 Y125.00500 Z41.20000 F20000.00000
G0 X129.00200 Y125.00500 Z41.00000 F20000.00000
; Layers: 1267
G0 X129.00200 Y125.00500 Z41.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.00200 Y112.66700 Z41.00000 E0.40715 F2400.00000
G1 X141.33299 Y112.66700 Z41.00000 E0.40692 F2400.00000
G1 X141.33299 Y125.00500 Z41.00000 E0.40715 F2400.00000
G1 X129.00200 Y125.00500 Z41.00000 E0.40692 F2400.00000
G1 X129.00200 Y122.29555 Z41.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1268
G0 X129.00200 Y125.00500 Z41.40000 F20000.00000
G0 X129.00200 Y127.00200 Z41.40000 F20000.00000
G0 X129.00200 Y127.00200 Z41.20000 F20000.00000
G0 X129.00200 Y127.00200 Z41.00000 F20000.00000
; Layers: 1269
G0 X129.00200 Y127.00200 Z41.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.33299 Y127.00200 Z41.00000 E0.40692 F2400.00000
G1 X141.33299 Y139.33299 Z41.00000 E0.40692 F2400.00000
G1 X129.00200 Y139.33299 Z41.00000 E0.40692 F2400.00000
G1 X129.00200 Y127.00200 Z41.00000 E0.40692 F2400.00000
G1 X131.71145 Y127.00200 Z41.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1270
G0 X129.00200 Y127.00200 Z41.40000 F20000.00000
G0 X127.00500 Y127.00200 Z41.40000 F20000.00000
G0 X127.00500 Y127.00200 Z41.20000 F20000.00000
G0 X127.00500 Y127.00200 Z41.00000 F20000.00000
; Layers: 1271
G0 X127.00500 Y127.00200 Z41.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.00500 Y139.33299 Z41.00000 E0.40692 F2400.00000
G1 X114.66700 Y139.33299 Z41.00000 E0.40715 F2400.00000
G1 X114.66700 Y127.00200 Z41.00000 E0.40692 F2400.00000
G1 X127.00500 Y127.00200 Z41.00000 E0.40715 F2400.00000
G1 X127.00500 Y129.71145 Z41.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1272
G0 X127.00500 Y127.00200 Z41.40000 F20000.00000
G0 X126.76200 Y124.76200 Z41.40000 F20000.00000
G0 X126.76200 Y124.76200 Z41.20000 F20000.00000
; Layers: 1273
G0 X126.76200 Y124.76200 Z41.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.42500 Y124.76200 Z41.20000 E0.40712 F2400.00000
G1 X114.42500 Y112.42500 Z41.20000 E0.40712 F2400.00000
G1 X126.76200 Y112.42500 Z41.20000 E0.40712 F2400.00000
G1 X126.76200 Y124.76200 Z41.20000 E0.40712 F2400.00000
G1 X124.05255 Y124.76200 Z41.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1274
G0 X126.76200 Y124.76200 Z41.60000 F20000.00000
G0 X129.24400 Y124.76200 Z41.60000 F20000.00000
G0 X129.24400 Y124.76200 Z41.40000 F20000.00000
G0 X129.24400 Y124.76200 Z41.20000 F20000.00000
; Layers: 1275
G0 X129.24400 Y124.76200 Z41.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.24400 Y112.42500 Z41.20000 E0.40712 F2400.00000
G1 X141.57500 Y112.42500 Z41.20000 E0.40692 F2400.00000
G1 X141.57500 Y124.76200 Z41.20000 E0.40712 F2400.00000
G1 X129.24400 Y124.76200 Z41.20000 E0.40692 F2400.00000
G1 X129.24400 Y122.05255 Z41.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1276
G0 X129.24400 Y124.76200 Z41.60000 F20000.00000
G0 X129.24400 Y127.24400 Z41.60000 F20000.00000
G0 X129.24400 Y127.24400 Z41.40000 F20000.00000
G0 X129.24400 Y127.24400 Z41.20000 F20000.00000
; Layers: 1277
G0 X129.24400 Y127.24400 Z41.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.57500 Y127.24400 Z41.20000 E0.40692 F2400.00000
G1 X141.57500 Y139.57500 Z41.20000 E0.40692 F2400.00000
G1 X129.24400 Y139.57500 Z41.20000 E0.40692 F2400.00000
G1 X129.24400 Y127.24400 Z41.20000 E0.40692 F2400.00000
G1 X131.95345 Y127.24400 Z41.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1278
G0 X129.24400 Y127.24400 Z41.60000 F20000.00000
G0 X126.76200 Y127.24400 Z41.60000 F20000.00000
G0 X126.76200 Y127.24400 Z41.40000 F20000.00000
G0 X126.76200 Y127.24400 Z41.20000 F20000.00000
; Layers: 1279
G0 X126.76200 Y127.24400 Z41.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.76200 Y139.57500 Z41.20000 E0.40692 F2400.00000
G1 X114.42500 Y139.57500 Z41.20000 E0.40712 F2400.00000
G1 X114.42500 Y127.24400 Z41.20000 E0.40692 F2400.00000
G1 X126.76200 Y127.24400 Z41.20000 E0.40712 F2400.00000
G1 X126.76200 Y129.95345 Z41.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1280
G0 X126.76200 Y127.24400 Z41.60000 F20000.00000
G0 X126.51900 Y124.51900 Z41.60000 F20000.00000
G0 X126.51900 Y124.51900 Z41.40000 F20000.00000
; Layers: 1281
G0 X126.51900 Y124.51900 Z41.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.18200 Y124.51900 Z41.40000 E0.40712 F2400.00000
G1 X114.18200 Y112.18200 Z41.40000 E0.40712 F2400.00000
G1 X126.51900 Y112.18200 Z41.40000 E0.40712 F2400.00000
G1 X126.51900 Y124.51900 Z41.40000 E0.40712 F2400.00000
G1 X123.80955 Y124.51900 Z41.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1282
G0 X126.51900 Y124.51900 Z41.80000 F20000.00000
G0 X129.48700 Y124.51900 Z41.80000 F20000.00000
G0 X129.48700 Y124.51900 Z41.60000 F20000.00000
G0 X129.48700 Y124.51900 Z41.40000 F20000.00000
; Layers: 1283
G0 X129.48700 Y124.51900 Z41.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.48700 Y112.18200 Z41.40000 E0.40712 F2400.00000
G1 X141.81799 Y112.18200 Z41.40000 E0.40692 F2400.00000
G1 X141.81799 Y124.51900 Z41.40000 E0.40712 F2400.00000
G1 X129.48700 Y124.51900 Z41.40000 E0.40692 F2400.00000
G1 X129.48700 Y121.80955 Z41.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1284
G0 X129.48700 Y124.51900 Z41.80000 F20000.00000
G0 X129.48700 Y127.48700 Z41.80000 F20000.00000
G0 X129.48700 Y127.48700 Z41.60000 F20000.00000
G0 X129.48700 Y127.48700 Z41.40000 F20000.00000
; Layers: 1285
G0 X129.48700 Y127.48700 Z41.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.81799 Y127.48700 Z41.40000 E0.40692 F2400.00000
G1 X141.81799 Y139.81799 Z41.40000 E0.40692 F2400.00000
G1 X129.48700 Y139.81799 Z41.40000 E0.40692 F2400.00000
G1 X129.48700 Y127.48700 Z41.40000 E0.40692 F2400.00000
G1 X132.19645 Y127.48700 Z41.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1286
G0 X129.48700 Y127.48700 Z41.80000 F20000.00000
G0 X126.51900 Y127.48700 Z41.80000 F20000.00000
G0 X126.51900 Y127.48700 Z41.60000 F20000.00000
G0 X126.51900 Y127.48700 Z41.40000 F20000.00000
; Layers: 1287
G0 X126.51900 Y127.48700 Z41.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.51900 Y139.81799 Z41.40000 E0.40692 F2400.00000
G1 X114.18200 Y139.81799 Z41.40000 E0.40712 F2400.00000
G1 X114.18200 Y127.48700 Z41.40000 E0.40692 F2400.00000
G1 X126.51900 Y127.48700 Z41.40000 E0.40712 F2400.00000
G1 X126.51900 Y130.19645 Z41.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1288
G0 X126.51900 Y127.48700 Z41.80000 F20000.00000
G0 X126.27600 Y124.27600 Z41.80000 F20000.00000
G0 X126.27600 Y124.27600 Z41.60000 F20000.00000
; Layers: 1289
G0 X126.27600 Y124.27600 Z41.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.93900 Y124.27600 Z41.60000 E0.40712 F2400.00000
G1 X113.93900 Y111.93900 Z41.60000 E0.40712 F2400.00000
G1 X126.27600 Y111.93900 Z41.60000 E0.40712 F2400.00000
G1 X126.27600 Y124.27600 Z41.60000 E0.40712 F2400.00000
G1 X123.56655 Y124.27600 Z41.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1290
G0 X126.27600 Y124.27600 Z42.00000 F20000.00000
G0 X129.73000 Y124.27600 Z42.00000 F20000.00000
G0 X129.73000 Y124.27600 Z41.80000 F20000.00000
G0 X129.73000 Y124.27600 Z41.60000 F20000.00000
; Layers: 1291
G0 X129.73000 Y124.27600 Z41.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.73000 Y111.93900 Z41.60000 E0.40712 F2400.00000
G1 X142.06100 Y111.93900 Z41.60000 E0.40692 F2400.00000
G1 X142.06100 Y124.27600 Z41.60000 E0.40712 F2400.00000
G1 X129.73000 Y124.27600 Z41.60000 E0.40692 F2400.00000
G1 X129.73000 Y121.56655 Z41.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1292
G0 X129.73000 Y124.27600 Z42.00000 F20000.00000
G0 X129.73000 Y127.73000 Z42.00000 F20000.00000
G0 X129.73000 Y127.73000 Z41.80000 F20000.00000
G0 X129.73000 Y127.73000 Z41.60000 F20000.00000
; Layers: 1293
G0 X129.73000 Y127.73000 Z41.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.06100 Y127.73000 Z41.60000 E0.40692 F2400.00000
G1 X142.06100 Y140.06100 Z41.60000 E0.40692 F2400.00000
G1 X129.73000 Y140.06100 Z41.60000 E0.40692 F2400.00000
G1 X129.73000 Y127.73000 Z41.60000 E0.40692 F2400.00000
G1 X132.43944 Y127.73000 Z41.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1294
G0 X129.73000 Y127.73000 Z42.00000 F20000.00000
G0 X126.27600 Y127.73000 Z42.00000 F20000.00000
G0 X126.27600 Y127.73000 Z41.80000 F20000.00000
G0 X126.27600 Y127.73000 Z41.60000 F20000.00000
; Layers: 1295
G0 X126.27600 Y127.73000 Z41.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.27600 Y140.06100 Z41.60000 E0.40692 F2400.00000
G1 X113.93900 Y140.06100 Z41.60000 E0.40712 F2400.00000
G1 X113.93900 Y127.73000 Z41.60000 E0.40692 F2400.00000
G1 X126.27600 Y127.73000 Z41.60000 E0.40712 F2400.00000
G1 X126.27600 Y130.43945 Z41.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1296
G0 X126.27600 Y127.73000 Z42.00000 F20000.00000
G0 X126.03300 Y124.03300 Z42.00000 F20000.00000
G0 X126.03300 Y124.03300 Z41.80000 F20000.00000
; Layers: 1297
G0 X126.03300 Y124.03300 Z41.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.69700 Y124.03300 Z41.80000 E0.40709 F2400.00000
G1 X113.69700 Y111.69700 Z41.80000 E0.40709 F2400.00000
G1 X126.03300 Y111.69700 Z41.80000 E0.40709 F2400.00000
G1 X126.03300 Y124.03300 Z41.80000 E0.40709 F2400.00000
G1 X123.32355 Y124.03300 Z41.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1298
G0 X126.03300 Y124.03300 Z42.20000 F20000.00000
G0 X129.97200 Y124.03300 Z42.20000 F20000.00000
G0 X129.97200 Y124.03300 Z42.00000 F20000.00000
G0 X129.97200 Y124.03300 Z41.80000 F20000.00000
; Layers: 1299
G0 X129.97200 Y124.03300 Z41.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.97200 Y111.69700 Z41.80000 E0.40709 F2400.00000
G1 X142.30299 Y111.69700 Z41.80000 E0.40692 F2400.00000
G1 X142.30299 Y124.03300 Z41.80000 E0.40709 F2400.00000
G1 X129.97200 Y124.03300 Z41.80000 E0.40692 F2400.00000
G1 X129.97200 Y121.32355 Z41.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1300
G0 X129.97200 Y124.03300 Z42.20000 F20000.00000
G0 X129.97200 Y127.97200 Z42.20000 F20000.00000
G0 X129.97200 Y127.97200 Z42.00000 F20000.00000
G0 X129.97200 Y127.97200 Z41.80000 F20000.00000
; Layers: 1301
G0 X129.97200 Y127.97200 Z41.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.30299 Y127.97200 Z41.80000 E0.40692 F2400.00000
G1 X142.30299 Y140.30299 Z41.80000 E0.40692 F2400.00000
G1 X129.97200 Y140.30299 Z41.80000 E0.40692 F2400.00000
G1 X129.97200 Y127.97200 Z41.80000 E0.40692 F2400.00000
G1 X132.68145 Y127.97200 Z41.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1302
G0 X129.97200 Y127.97200 Z42.20000 F20000.00000
G0 X126.03300 Y127.97200 Z42.20000 F20000.00000
G0 X126.03300 Y127.97200 Z42.00000 F20000.00000
G0 X126.03300 Y127.97200 Z41.80000 F20000.00000
; Layers: 1303
G0 X126.03300 Y127.97200 Z41.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.03300 Y140.30299 Z41.80000 E0.40692 F2400.00000
G1 X113.69700 Y140.30299 Z41.80000 E0.40709 F2400.00000
G1 X113.69700 Y127.97200 Z41.80000 E0.40692 F2400.00000
G1 X126.03300 Y127.97200 Z41.80000 E0.40709 F2400.00000
G1 X126.03300 Y130.68145 Z41.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1304
G0 X126.03300 Y127.97200 Z42.20000 F20000.00000
G0 X125.79000 Y123.79000 Z42.20000 F20000.00000
G0 X125.79000 Y123.79000 Z42.00000 F20000.00000
; Layers: 1305
G0 X125.79000 Y123.79000 Z42.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.45400 Y123.79000 Z42.00000 E0.40709 F2400.00000
G1 X113.45400 Y111.45400 Z42.00000 E0.40709 F2400.00000
G1 X125.79000 Y111.45400 Z42.00000 E0.40709 F2400.00000
G1 X125.79000 Y123.79000 Z42.00000 E0.40709 F2400.00000
G1 X123.08055 Y123.79000 Z42.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1306
G0 X125.79000 Y123.79000 Z42.40000 F20000.00000
G0 X130.21500 Y123.79000 Z42.40000 F20000.00000
G0 X130.21500 Y123.79000 Z42.20000 F20000.00000
G0 X130.21500 Y123.79000 Z42.00000 F20000.00000
; Layers: 1307
G0 X130.21500 Y123.79000 Z42.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.21500 Y111.45400 Z42.00000 E0.40709 F2400.00000
G1 X142.54601 Y111.45400 Z42.00000 E0.40692 F2400.00000
G1 X142.54601 Y123.79000 Z42.00000 E0.40709 F2400.00000
G1 X130.21500 Y123.79000 Z42.00000 E0.40692 F2400.00000
G1 X130.21500 Y121.08055 Z42.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1308
G0 X130.21500 Y123.79000 Z42.40000 F20000.00000
G0 X130.21500 Y128.21500 Z42.40000 F20000.00000
G0 X130.21500 Y128.21500 Z42.20000 F20000.00000
G0 X130.21500 Y128.21500 Z42.00000 F20000.00000
; Layers: 1309
G0 X130.21500 Y128.21500 Z42.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.54601 Y128.21500 Z42.00000 E0.40692 F2400.00000
G1 X142.54601 Y140.54601 Z42.00000 E0.40692 F2400.00000
G1 X130.21500 Y140.54601 Z42.00000 E0.40692 F2400.00000
G1 X130.21500 Y128.21500 Z42.00000 E0.40692 F2400.00000
G1 X132.92444 Y128.21500 Z42.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1310
G0 X130.21500 Y128.21500 Z42.40000 F20000.00000
G0 X125.79000 Y128.21500 Z42.40000 F20000.00000
G0 X125.79000 Y128.21500 Z42.20000 F20000.00000
G0 X125.79000 Y128.21500 Z42.00000 F20000.00000
; Layers: 1311
G0 X125.79000 Y128.21500 Z42.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.79000 Y140.54601 Z42.00000 E0.40692 F2400.00000
G1 X113.45400 Y140.54601 Z42.00000 E0.40709 F2400.00000
G1 X113.45400 Y128.21500 Z42.00000 E0.40692 F2400.00000
G1 X125.79000 Y128.21500 Z42.00000 E0.40709 F2400.00000
G1 X125.79000 Y130.92444 Z42.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1312
G0 X125.79000 Y128.21500 Z42.40000 F20000.00000
G0 X125.54700 Y123.54700 Z42.40000 F20000.00000
G0 X125.54700 Y123.54700 Z42.20000 F20000.00000
; Layers: 1313
G0 X125.54700 Y123.54700 Z42.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.21100 Y123.54700 Z42.20000 E0.40709 F2400.00000
G1 X113.21100 Y111.21100 Z42.20000 E0.40709 F2400.00000
G1 X125.54700 Y111.21100 Z42.20000 E0.40709 F2400.00000
G1 X125.54700 Y123.54700 Z42.20000 E0.40709 F2400.00000
G1 X122.83755 Y123.54700 Z42.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1314
G0 X125.54700 Y123.54700 Z42.60000 F20000.00000
G0 X130.45799 Y123.54700 Z42.60000 F20000.00000
G0 X130.45799 Y123.54700 Z42.40000 F20000.00000
G0 X130.45799 Y123.54700 Z42.20000 F20000.00000
; Layers: 1315
G0 X130.45799 Y123.54700 Z42.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.45799 Y111.21100 Z42.20000 E0.40709 F2400.00000
G1 X142.78900 Y111.21100 Z42.20000 E0.40692 F2400.00000
G1 X142.78900 Y123.54700 Z42.20000 E0.40709 F2400.00000
G1 X130.45799 Y123.54700 Z42.20000 E0.40692 F2400.00000
G1 X130.45799 Y120.83755 Z42.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1316
G0 X130.45799 Y123.54700 Z42.60000 F20000.00000
G0 X130.45799 Y128.45799 Z42.60000 F20000.00000
G0 X130.45799 Y128.45799 Z42.40000 F20000.00000
G0 X130.45799 Y128.45799 Z42.20000 F20000.00000
; Layers: 1317
G0 X130.45799 Y128.45799 Z42.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.78900 Y128.45799 Z42.20000 E0.40692 F2400.00000
G1 X142.78900 Y140.78900 Z42.20000 E0.40692 F2400.00000
G1 X130.45799 Y140.78900 Z42.20000 E0.40692 F2400.00000
G1 X130.45799 Y128.45799 Z42.20000 E0.40692 F2400.00000
G1 X133.16744 Y128.45799 Z42.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1318
G0 X130.45799 Y128.45799 Z42.60000 F20000.00000
G0 X125.54700 Y128.45799 Z42.60000 F20000.00000
G0 X125.54700 Y128.45799 Z42.40000 F20000.00000
G0 X125.54700 Y128.45799 Z42.20000 F20000.00000
; Layers: 1319
G0 X125.54700 Y128.45799 Z42.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.54700 Y140.78900 Z42.20000 E0.40692 F2400.00000
G1 X113.21100 Y140.78900 Z42.20000 E0.40709 F2400.00000
G1 X113.21100 Y128.45799 Z42.20000 E0.40692 F2400.00000
G1 X125.54700 Y128.45799 Z42.20000 E0.40709 F2400.00000
G1 X125.54700 Y131.16744 Z42.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1320
G0 X125.54700 Y128.45799 Z42.60000 F20000.00000
G0 X125.30500 Y123.30500 Z42.60000 F20000.00000
G0 X125.30500 Y123.30500 Z42.40000 F20000.00000
; Layers: 1321
G0 X125.30500 Y123.30500 Z42.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.96900 Y123.30500 Z42.40000 E0.40709 F2400.00000
G1 X112.96900 Y110.96900 Z42.40000 E0.40709 F2400.00000
G1 X125.30500 Y110.96900 Z42.40000 E0.40709 F2400.00000
G1 X125.30500 Y123.30500 Z42.40000 E0.40709 F2400.00000
G1 X122.59555 Y123.30500 Z42.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1322
G0 X125.30500 Y123.30500 Z42.80000 F20000.00000
G0 X130.70000 Y123.30500 Z42.80000 F20000.00000
G0 X130.70000 Y123.30500 Z42.60000 F20000.00000
G0 X130.70000 Y123.30500 Z42.40000 F20000.00000
; Layers: 1323
G0 X130.70000 Y123.30500 Z42.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.70000 Y110.96900 Z42.40000 E0.40709 F2400.00000
G1 X143.03101 Y110.96900 Z42.40000 E0.40692 F2400.00000
G1 X143.03101 Y123.30500 Z42.40000 E0.40709 F2400.00000
G1 X130.70000 Y123.30500 Z42.40000 E0.40692 F2400.00000
G1 X130.70000 Y120.59555 Z42.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1324
G0 X130.70000 Y123.30500 Z42.80000 F20000.00000
G0 X130.70000 Y128.70000 Z42.80000 F20000.00000
G0 X130.70000 Y128.70000 Z42.60000 F20000.00000
G0 X130.70000 Y128.70000 Z42.40000 F20000.00000
; Layers: 1325
G0 X130.70000 Y128.70000 Z42.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.03101 Y128.70000 Z42.40000 E0.40692 F2400.00000
G1 X143.03101 Y141.03101 Z42.40000 E0.40692 F2400.00000
G1 X130.70000 Y141.03101 Z42.40000 E0.40692 F2400.00000
G1 X130.70000 Y128.70000 Z42.40000 E0.40692 F2400.00000
G1 X133.40944 Y128.70000 Z42.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1326
G0 X130.70000 Y128.70000 Z42.80000 F20000.00000
G0 X125.30500 Y128.70000 Z42.80000 F20000.00000
G0 X125.30500 Y128.70000 Z42.60000 F20000.00000
G0 X125.30500 Y128.70000 Z42.40000 F20000.00000
; Layers: 1327
G0 X125.30500 Y128.70000 Z42.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.30500 Y141.03101 Z42.40000 E0.40692 F2400.00000
G1 X112.96900 Y141.03101 Z42.40000 E0.40709 F2400.00000
G1 X112.96900 Y128.70000 Z42.40000 E0.40692 F2400.00000
G1 X125.30500 Y128.70000 Z42.40000 E0.40709 F2400.00000
G1 X125.30500 Y131.40944 Z42.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1328
G0 X125.30500 Y128.70000 Z42.80000 F20000.00000
G0 X125.06200 Y123.06200 Z42.80000 F20000.00000
G0 X125.06200 Y123.06200 Z42.60000 F20000.00000
; Layers: 1329
G0 X125.06200 Y123.06200 Z42.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.72600 Y123.06200 Z42.60000 E0.40709 F2400.00000
G1 X112.72600 Y110.72600 Z42.60000 E0.40709 F2400.00000
G1 X125.06200 Y110.72600 Z42.60000 E0.40709 F2400.00000
G1 X125.06200 Y123.06200 Z42.60000 E0.40709 F2400.00000
G1 X122.35255 Y123.06200 Z42.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1330
G0 X125.06200 Y123.06200 Z43.00000 F20000.00000
G0 X130.94299 Y123.06200 Z43.00000 F20000.00000
G0 X130.94299 Y123.06200 Z42.80000 F20000.00000
G0 X130.94299 Y123.06200 Z42.60000 F20000.00000
; Layers: 1331
G0 X130.94299 Y123.06200 Z42.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.94299 Y110.72600 Z42.60000 E0.40709 F2400.00000
G1 X143.27400 Y110.72600 Z42.60000 E0.40692 F2400.00000
G1 X143.27400 Y123.06200 Z42.60000 E0.40709 F2400.00000
G1 X130.94299 Y123.06200 Z42.60000 E0.40692 F2400.00000
G1 X130.94299 Y120.35255 Z42.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1332
G0 X130.94299 Y123.06200 Z43.00000 F20000.00000
G0 X130.94299 Y128.94299 Z43.00000 F20000.00000
G0 X130.94299 Y128.94299 Z42.80000 F20000.00000
G0 X130.94299 Y128.94299 Z42.60000 F20000.00000
; Layers: 1333
G0 X130.94299 Y128.94299 Z42.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.27400 Y128.94299 Z42.60000 E0.40692 F2400.00000
G1 X143.27400 Y141.27400 Z42.60000 E0.40692 F2400.00000
G1 X130.94299 Y141.27400 Z42.60000 E0.40692 F2400.00000
G1 X130.94299 Y128.94299 Z42.60000 E0.40692 F2400.00000
G1 X133.65244 Y128.94299 Z42.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1334
G0 X130.94299 Y128.94299 Z43.00000 F20000.00000
G0 X125.06200 Y128.94299 Z43.00000 F20000.00000
G0 X125.06200 Y128.94299 Z42.80000 F20000.00000
G0 X125.06200 Y128.94299 Z42.60000 F20000.00000
; Layers: 1335
G0 X125.06200 Y128.94299 Z42.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.06200 Y141.27400 Z42.60000 E0.40692 F2400.00000
G1 X112.72600 Y141.27400 Z42.60000 E0.40709 F2400.00000
G1 X112.72600 Y128.94299 Z42.60000 E0.40692 F2400.00000
G1 X125.06200 Y128.94299 Z42.60000 E0.40709 F2400.00000
G1 X125.06200 Y131.65244 Z42.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1336
G0 X125.06200 Y128.94299 Z43.00000 F20000.00000
G0 X124.81900 Y122.81900 Z43.00000 F20000.00000
G0 X124.81900 Y122.81900 Z42.80000 F20000.00000
; Layers: 1337
G0 X124.81900 Y122.81900 Z42.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.48300 Y122.81900 Z42.80000 E0.40709 F2400.00000
G1 X112.48300 Y110.48300 Z42.80000 E0.40709 F2400.00000
G1 X124.81900 Y110.48300 Z42.80000 E0.40709 F2400.00000
G1 X124.81900 Y122.81900 Z42.80000 E0.40709 F2400.00000
G1 X122.10955 Y122.81900 Z42.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1338
G0 X124.81900 Y122.81900 Z43.20000 F20000.00000
G0 X131.18600 Y122.81900 Z43.20000 F20000.00000
G0 X131.18600 Y122.81900 Z43.00000 F20000.00000
G0 X131.18600 Y122.81900 Z42.80000 F20000.00000
; Layers: 1339
G0 X131.18600 Y122.81900 Z42.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.18600 Y110.48300 Z42.80000 E0.40709 F2400.00000
G1 X143.51700 Y110.48300 Z42.80000 E0.40692 F2400.00000
G1 X143.51700 Y122.81900 Z42.80000 E0.40709 F2400.00000
G1 X131.18600 Y122.81900 Z42.80000 E0.40692 F2400.00000
G1 X131.18600 Y120.10955 Z42.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1340
G0 X131.18600 Y122.81900 Z43.20000 F20000.00000
G0 X131.18600 Y129.18600 Z43.20000 F20000.00000
G0 X131.18600 Y129.18600 Z43.00000 F20000.00000
G0 X131.18600 Y129.18600 Z42.80000 F20000.00000
; Layers: 1341
G0 X131.18600 Y129.18600 Z42.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.51700 Y129.18600 Z42.80000 E0.40692 F2400.00000
G1 X143.51700 Y141.51700 Z42.80000 E0.40692 F2400.00000
G1 X131.18600 Y141.51700 Z42.80000 E0.40692 F2400.00000
G1 X131.18600 Y129.18600 Z42.80000 E0.40692 F2400.00000
G1 X133.89545 Y129.18600 Z42.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1342
G0 X131.18600 Y129.18600 Z43.20000 F20000.00000
G0 X124.81900 Y129.18600 Z43.20000 F20000.00000
G0 X124.81900 Y129.18600 Z43.00000 F20000.00000
G0 X124.81900 Y129.18600 Z42.80000 F20000.00000
; Layers: 1343
G0 X124.81900 Y129.18600 Z42.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.81900 Y141.51700 Z42.80000 E0.40692 F2400.00000
G1 X112.48300 Y141.51700 Z42.80000 E0.40709 F2400.00000
G1 X112.48300 Y129.18600 Z42.80000 E0.40692 F2400.00000
G1 X124.81900 Y129.18600 Z42.80000 E0.40709 F2400.00000
G1 X124.81900 Y131.89545 Z42.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1344
G0 X124.81900 Y129.18600 Z43.20000 F20000.00000
G0 X124.57600 Y122.57600 Z43.20000 F20000.00000
G0 X124.57600 Y122.57600 Z43.00000 F20000.00000
; Layers: 1345
G0 X124.57600 Y122.57600 Z43.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.24000 Y122.57600 Z43.00000 E0.40709 F2400.00000
G1 X112.24000 Y110.24000 Z43.00000 E0.40709 F2400.00000
G1 X124.57600 Y110.24000 Z43.00000 E0.40709 F2400.00000
G1 X124.57600 Y122.57600 Z43.00000 E0.40709 F2400.00000
G1 X121.86655 Y122.57600 Z43.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1346
G0 X124.57600 Y122.57600 Z43.40000 F20000.00000
G0 X131.42900 Y122.57600 Z43.40000 F20000.00000
G0 X131.42900 Y122.57600 Z43.20000 F20000.00000
G0 X131.42900 Y122.57600 Z43.00000 F20000.00000
; Layers: 1347
G0 X131.42900 Y122.57600 Z43.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.42900 Y110.24000 Z43.00000 E0.40709 F2400.00000
G1 X143.75999 Y110.24000 Z43.00000 E0.40692 F2400.00000
G1 X143.75999 Y122.57600 Z43.00000 E0.40709 F2400.00000
G1 X131.42900 Y122.57600 Z43.00000 E0.40692 F2400.00000
G1 X131.42900 Y119.86655 Z43.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1348
G0 X131.42900 Y122.57600 Z43.40000 F20000.00000
G0 X131.42900 Y129.42900 Z43.40000 F20000.00000
G0 X131.42900 Y129.42900 Z43.20000 F20000.00000
G0 X131.42900 Y129.42900 Z43.00000 F20000.00000
; Layers: 1349
G0 X131.42900 Y129.42900 Z43.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.75999 Y129.42900 Z43.00000 E0.40692 F2400.00000
G1 X143.75999 Y141.75999 Z43.00000 E0.40692 F2400.00000
G1 X131.42900 Y141.75999 Z43.00000 E0.40692 F2400.00000
G1 X131.42900 Y129.42900 Z43.00000 E0.40692 F2400.00000
G1 X134.13845 Y129.42900 Z43.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1350
G0 X131.42900 Y129.42900 Z43.40000 F20000.00000
G0 X124.57600 Y129.42900 Z43.40000 F20000.00000
G0 X124.57600 Y129.42900 Z43.20000 F20000.00000
G0 X124.57600 Y129.42900 Z43.00000 F20000.00000
; Layers: 1351
G0 X124.57600 Y129.42900 Z43.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.57600 Y141.75999 Z43.00000 E0.40692 F2400.00000
G1 X112.24000 Y141.75999 Z43.00000 E0.40709 F2400.00000
G1 X112.24000 Y129.42900 Z43.00000 E0.40692 F2400.00000
G1 X124.57600 Y129.42900 Z43.00000 E0.40709 F2400.00000
G1 X124.57600 Y132.13845 Z43.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1352
G0 X124.57600 Y129.42900 Z43.40000 F20000.00000
G0 X124.33300 Y122.33300 Z43.40000 F20000.00000
G0 X124.33300 Y122.33300 Z43.20000 F20000.00000
; Layers: 1353
G0 X124.33300 Y122.33300 Z43.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.99800 Y122.33300 Z43.20000 E0.40705 F2400.00000
G1 X111.99800 Y109.99800 Z43.20000 E0.40705 F2400.00000
G1 X124.33300 Y109.99800 Z43.20000 E0.40705 F2400.00000
G1 X124.33300 Y122.33300 Z43.20000 E0.40705 F2400.00000
G1 X121.62355 Y122.33300 Z43.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1354
G0 X124.33300 Y122.33300 Z43.60000 F20000.00000
G0 X131.67101 Y122.33300 Z43.60000 F20000.00000
G0 X131.67101 Y122.33300 Z43.40000 F20000.00000
G0 X131.67101 Y122.33300 Z43.20000 F20000.00000
; Layers: 1355
G0 X131.67101 Y122.33300 Z43.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.67101 Y109.99800 Z43.20000 E0.40705 F2400.00000
G1 X144.00200 Y109.99800 Z43.20000 E0.40692 F2400.00000
G1 X144.00200 Y122.33300 Z43.20000 E0.40705 F2400.00000
G1 X131.67101 Y122.33300 Z43.20000 E0.40692 F2400.00000
G1 X131.67101 Y119.62355 Z43.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1356
G0 X131.67101 Y122.33300 Z43.60000 F20000.00000
G0 X131.67101 Y129.67101 Z43.60000 F20000.00000
G0 X131.67101 Y129.67101 Z43.40000 F20000.00000
G0 X131.67101 Y129.67101 Z43.20000 F20000.00000
; Layers: 1357
G0 X131.67101 Y129.67101 Z43.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.00200 Y129.67101 Z43.20000 E0.40692 F2400.00000
G1 X144.00200 Y142.00200 Z43.20000 E0.40692 F2400.00000
G1 X131.67101 Y142.00200 Z43.20000 E0.40692 F2400.00000
G1 X131.67101 Y129.67101 Z43.20000 E0.40692 F2400.00000
G1 X134.38045 Y129.67101 Z43.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1358
G0 X131.67101 Y129.67101 Z43.60000 F20000.00000
G0 X124.33300 Y129.67101 Z43.60000 F20000.00000
G0 X124.33300 Y129.67101 Z43.40000 F20000.00000
G0 X124.33300 Y129.67101 Z43.20000 F20000.00000
; Layers: 1359
G0 X124.33300 Y129.67101 Z43.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.33300 Y142.00200 Z43.20000 E0.40692 F2400.00000
G1 X111.99800 Y142.00200 Z43.20000 E0.40705 F2400.00000
G1 X111.99800 Y129.67101 Z43.20000 E0.40692 F2400.00000
G1 X124.33300 Y129.67101 Z43.20000 E0.40705 F2400.00000
G1 X124.33300 Y132.38045 Z43.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1360
G0 X124.33300 Y129.67101 Z43.60000 F20000.00000
G0 X124.09000 Y122.09000 Z43.60000 F20000.00000
G0 X124.09000 Y122.09000 Z43.40000 F20000.00000
; Layers: 1361
G0 X124.09000 Y122.09000 Z43.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.75500 Y122.09000 Z43.40000 E0.40705 F2400.00000
G1 X111.75500 Y109.75500 Z43.40000 E0.40705 F2400.00000
G1 X124.09000 Y109.75500 Z43.40000 E0.40705 F2400.00000
G1 X124.09000 Y122.09000 Z43.40000 E0.40705 F2400.00000
G1 X121.38055 Y122.09000 Z43.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1362
G0 X124.09000 Y122.09000 Z43.80000 F20000.00000
G0 X131.91400 Y122.09000 Z43.80000 F20000.00000
G0 X131.91400 Y122.09000 Z43.60000 F20000.00000
G0 X131.91400 Y122.09000 Z43.40000 F20000.00000
; Layers: 1363
G0 X131.91400 Y122.09000 Z43.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.91400 Y109.75500 Z43.40000 E0.40705 F2400.00000
G1 X144.24500 Y109.75500 Z43.40000 E0.40692 F2400.00000
G1 X144.24500 Y122.09000 Z43.40000 E0.40705 F2400.00000
G1 X131.91400 Y122.09000 Z43.40000 E0.40692 F2400.00000
G1 X131.91400 Y119.38055 Z43.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1364
G0 X131.91400 Y122.09000 Z43.80000 F20000.00000
G0 X131.91400 Y129.91400 Z43.80000 F20000.00000
G0 X131.91400 Y129.91400 Z43.60000 F20000.00000
G0 X131.91400 Y129.91400 Z43.40000 F20000.00000
; Layers: 1365
G0 X131.91400 Y129.91400 Z43.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.24500 Y129.91400 Z43.40000 E0.40692 F2400.00000
G1 X144.24500 Y142.24500 Z43.40000 E0.40692 F2400.00000
G1 X131.91400 Y142.24500 Z43.40000 E0.40692 F2400.00000
G1 X131.91400 Y129.91400 Z43.40000 E0.40692 F2400.00000
G1 X134.62345 Y129.91400 Z43.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1366
G0 X131.91400 Y129.91400 Z43.80000 F20000.00000
G0 X124.09000 Y129.91400 Z43.80000 F20000.00000
G0 X124.09000 Y129.91400 Z43.60000 F20000.00000
G0 X124.09000 Y129.91400 Z43.40000 F20000.00000
; Layers: 1367
G0 X124.09000 Y129.91400 Z43.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.09000 Y142.24500 Z43.40000 E0.40692 F2400.00000
G1 X111.75500 Y142.24500 Z43.40000 E0.40705 F2400.00000
G1 X111.75500 Y129.91400 Z43.40000 E0.40692 F2400.00000
G1 X124.09000 Y129.91400 Z43.40000 E0.40705 F2400.00000
G1 X124.09000 Y132.62345 Z43.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1368
G0 X124.09000 Y129.91400 Z43.80000 F20000.00000
G0 X123.84700 Y121.84700 Z43.80000 F20000.00000
G0 X123.84700 Y121.84700 Z43.60000 F20000.00000
; Layers: 1369
G0 X123.84700 Y121.84700 Z43.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.51200 Y121.84700 Z43.60000 E0.40705 F2400.00000
G1 X111.51200 Y109.51200 Z43.60000 E0.40705 F2400.00000
G1 X123.84700 Y109.51200 Z43.60000 E0.40705 F2400.00000
G1 X123.84700 Y121.84700 Z43.60000 E0.40705 F2400.00000
G1 X121.13755 Y121.84700 Z43.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1370
G0 X123.84700 Y121.84700 Z44.00000 F20000.00000
G0 X132.15700 Y121.84700 Z44.00000 F20000.00000
G0 X132.15700 Y121.84700 Z43.80000 F20000.00000
G0 X132.15700 Y121.84700 Z43.60000 F20000.00000
; Layers: 1371
G0 X132.15700 Y121.84700 Z43.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.15700 Y109.51200 Z43.60000 E0.40705 F2400.00000
G1 X144.48801 Y109.51200 Z43.60000 E0.40692 F2400.00000
G1 X144.48801 Y121.84700 Z43.60000 E0.40705 F2400.00000
G1 X132.15700 Y121.84700 Z43.60000 E0.40692 F2400.00000
G1 X132.15700 Y119.13755 Z43.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1372
G0 X132.15700 Y121.84700 Z44.00000 F20000.00000
G0 X132.15700 Y130.15700 Z44.00000 F20000.00000
G0 X132.15700 Y130.15700 Z43.80000 F20000.00000
G0 X132.15700 Y130.15700 Z43.60000 F20000.00000
; Layers: 1373
G0 X132.15700 Y130.15700 Z43.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.48801 Y130.15700 Z43.60000 E0.40692 F2400.00000
G1 X144.48801 Y142.48801 Z43.60000 E0.40692 F2400.00000
G1 X132.15700 Y142.48801 Z43.60000 E0.40692 F2400.00000
G1 X132.15700 Y130.15700 Z43.60000 E0.40692 F2400.00000
G1 X134.86645 Y130.15700 Z43.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1374
G0 X132.15700 Y130.15700 Z44.00000 F20000.00000
G0 X123.84700 Y130.15700 Z44.00000 F20000.00000
G0 X123.84700 Y130.15700 Z43.80000 F20000.00000
G0 X123.84700 Y130.15700 Z43.60000 F20000.00000
; Layers: 1375
G0 X123.84700 Y130.15700 Z43.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.84700 Y142.48801 Z43.60000 E0.40692 F2400.00000
G1 X111.51200 Y142.48801 Z43.60000 E0.40705 F2400.00000
G1 X111.51200 Y130.15700 Z43.60000 E0.40692 F2400.00000
G1 X123.84700 Y130.15700 Z43.60000 E0.40705 F2400.00000
G1 X123.84700 Y132.86645 Z43.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1376
G0 X123.84700 Y130.15700 Z44.00000 F20000.00000
G0 X123.60500 Y121.60500 Z44.00000 F20000.00000
G0 X123.60500 Y121.60500 Z43.80000 F20000.00000
; Layers: 1377
G0 X123.60500 Y121.60500 Z43.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.27000 Y121.60500 Z43.80000 E0.40706 F2400.00000
G1 X111.27000 Y109.27000 Z43.80000 E0.40706 F2400.00000
G1 X123.60500 Y109.27000 Z43.80000 E0.40706 F2400.00000
G1 X123.60500 Y121.60500 Z43.80000 E0.40706 F2400.00000
G1 X120.89556 Y121.60500 Z43.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1378
G0 X123.60500 Y121.60500 Z44.20000 F20000.00000
G0 X132.39900 Y121.60500 Z44.20000 F20000.00000
G0 X132.39900 Y121.60500 Z44.00000 F20000.00000
G0 X132.39900 Y121.60500 Z43.80000 F20000.00000
; Layers: 1379
G0 X132.39900 Y121.60500 Z43.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.39900 Y109.27000 Z43.80000 E0.40706 F2400.00000
G1 X144.73000 Y109.27000 Z43.80000 E0.40692 F2400.00000
G1 X144.73000 Y121.60500 Z43.80000 E0.40706 F2400.00000
G1 X132.39900 Y121.60500 Z43.80000 E0.40692 F2400.00000
G1 X132.39900 Y118.89556 Z43.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1380
G0 X132.39900 Y121.60500 Z44.20000 F20000.00000
G0 X132.39900 Y130.39900 Z44.20000 F20000.00000
G0 X132.39900 Y130.39900 Z44.00000 F20000.00000
G0 X132.39900 Y130.39900 Z43.80000 F20000.00000
; Layers: 1381
G0 X132.39900 Y130.39900 Z43.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.73000 Y130.39900 Z43.80000 E0.40692 F2400.00000
G1 X144.73000 Y142.73000 Z43.80000 E0.40692 F2400.00000
G1 X132.39900 Y142.73000 Z43.80000 E0.40692 F2400.00000
G1 X132.39900 Y130.39900 Z43.80000 E0.40692 F2400.00000
G1 X135.10845 Y130.39900 Z43.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1382
G0 X132.39900 Y130.39900 Z44.20000 F20000.00000
G0 X123.60500 Y130.39900 Z44.20000 F20000.00000
G0 X123.60500 Y130.39900 Z44.00000 F20000.00000
G0 X123.60500 Y130.39900 Z43.80000 F20000.00000
; Layers: 1383
G0 X123.60500 Y130.39900 Z43.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.60500 Y142.73000 Z43.80000 E0.40692 F2400.00000
G1 X111.27000 Y142.73000 Z43.80000 E0.40706 F2400.00000
G1 X111.27000 Y130.39900 Z43.80000 E0.40692 F2400.00000
G1 X123.60500 Y130.39900 Z43.80000 E0.40706 F2400.00000
G1 X123.60500 Y133.10845 Z43.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1384
G0 X123.60500 Y130.39900 Z44.20000 F20000.00000
G0 X123.36200 Y121.36200 Z44.20000 F20000.00000
G0 X123.36200 Y121.36200 Z44.00000 F20000.00000
; Layers: 1385
G0 X123.36200 Y121.36200 Z44.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.02700 Y121.36200 Z44.00000 E0.40705 F2400.00000
G1 X111.02700 Y109.02700 Z44.00000 E0.40705 F2400.00000
G1 X123.36200 Y109.02700 Z44.00000 E0.40705 F2400.00000
G1 X123.36200 Y121.36200 Z44.00000 E0.40705 F2400.00000
G1 X120.65255 Y121.36200 Z44.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1386
G0 X123.36200 Y121.36200 Z44.40000 F20000.00000
G0 X132.64200 Y121.36200 Z44.40000 F20000.00000
G0 X132.64200 Y121.36200 Z44.20000 F20000.00000
G0 X132.64200 Y121.36200 Z44.00000 F20000.00000
; Layers: 1387
G0 X132.64200 Y121.36200 Z44.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.64200 Y109.02700 Z44.00000 E0.40705 F2400.00000
G1 X144.97301 Y109.02700 Z44.00000 E0.40692 F2400.00000
G1 X144.97301 Y121.36200 Z44.00000 E0.40705 F2400.00000
G1 X132.64200 Y121.36200 Z44.00000 E0.40692 F2400.00000
G1 X132.64200 Y118.65255 Z44.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1388
G0 X132.64200 Y121.36200 Z44.40000 F20000.00000
G0 X132.64200 Y130.64200 Z44.40000 F20000.00000
G0 X132.64200 Y130.64200 Z44.20000 F20000.00000
G0 X132.64200 Y130.64200 Z44.00000 F20000.00000
; Layers: 1389
G0 X132.64200 Y130.64200 Z44.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.97301 Y130.64200 Z44.00000 E0.40692 F2400.00000
G1 X144.97301 Y142.97301 Z44.00000 E0.40692 F2400.00000
G1 X132.64200 Y142.97301 Z44.00000 E0.40692 F2400.00000
G1 X132.64200 Y130.64200 Z44.00000 E0.40692 F2400.00000
G1 X135.35145 Y130.64200 Z44.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1390
G0 X132.64200 Y130.64200 Z44.40000 F20000.00000
G0 X123.36200 Y130.64200 Z44.40000 F20000.00000
G0 X123.36200 Y130.64200 Z44.20000 F20000.00000
G0 X123.36200 Y130.64200 Z44.00000 F20000.00000
; Layers: 1391
G0 X123.36200 Y130.64200 Z44.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.36200 Y142.97301 Z44.00000 E0.40692 F2400.00000
G1 X111.02700 Y142.97301 Z44.00000 E0.40705 F2400.00000
G1 X111.02700 Y130.64200 Z44.00000 E0.40692 F2400.00000
G1 X123.36200 Y130.64200 Z44.00000 E0.40705 F2400.00000
G1 X123.36200 Y133.35145 Z44.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1392
G0 X123.36200 Y130.64200 Z44.40000 F20000.00000
G0 X123.11900 Y121.11900 Z44.40000 F20000.00000
G0 X123.11900 Y121.11900 Z44.20000 F20000.00000
; Layers: 1393
G0 X123.11900 Y121.11900 Z44.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.78400 Y121.11900 Z44.20000 E0.40706 F2400.00000
G1 X110.78400 Y108.78400 Z44.20000 E0.40706 F2400.00000
G1 X123.11900 Y108.78400 Z44.20000 E0.40706 F2400.00000
G1 X123.11900 Y121.11900 Z44.20000 E0.40706 F2400.00000
G1 X120.40956 Y121.11900 Z44.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1394
G0 X123.11900 Y121.11900 Z44.60000 F20000.00000
G0 X132.88499 Y121.11900 Z44.60000 F20000.00000
G0 X132.88499 Y121.11900 Z44.40000 F20000.00000
G0 X132.88499 Y121.11900 Z44.20000 F20000.00000
; Layers: 1395
G0 X132.88499 Y121.11900 Z44.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.88499 Y108.78400 Z44.20000 E0.40706 F2400.00000
G1 X145.21600 Y108.78400 Z44.20000 E0.40692 F2400.00000
G1 X145.21600 Y121.11900 Z44.20000 E0.40706 F2400.00000
G1 X132.88499 Y121.11900 Z44.20000 E0.40692 F2400.00000
G1 X132.88499 Y118.40956 Z44.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1396
G0 X132.88499 Y121.11900 Z44.60000 F20000.00000
G0 X132.88499 Y130.88499 Z44.60000 F20000.00000
G0 X132.88499 Y130.88499 Z44.40000 F20000.00000
G0 X132.88499 Y130.88499 Z44.20000 F20000.00000
; Layers: 1397
G0 X132.88499 Y130.88499 Z44.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.21600 Y130.88499 Z44.20000 E0.40692 F2400.00000
G1 X145.21600 Y143.21600 Z44.20000 E0.40692 F2400.00000
G1 X132.88499 Y143.21600 Z44.20000 E0.40692 F2400.00000
G1 X132.88499 Y130.88499 Z44.20000 E0.40692 F2400.00000
G1 X135.59444 Y130.88499 Z44.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1398
G0 X132.88499 Y130.88499 Z44.60000 F20000.00000
G0 X123.11900 Y130.88499 Z44.60000 F20000.00000
G0 X123.11900 Y130.88499 Z44.40000 F20000.00000
G0 X123.11900 Y130.88499 Z44.20000 F20000.00000
; Layers: 1399
G0 X123.11900 Y130.88499 Z44.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.11900 Y143.21600 Z44.20000 E0.40692 F2400.00000
G1 X110.78400 Y143.21600 Z44.20000 E0.40706 F2400.00000
G1 X110.78400 Y130.88499 Z44.20000 E0.40692 F2400.00000
G1 X123.11900 Y130.88499 Z44.20000 E0.40706 F2400.00000
G1 X123.11900 Y133.59444 Z44.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1400
G0 X123.11900 Y130.88499 Z44.60000 F20000.00000
G0 X122.87600 Y120.87600 Z44.60000 F20000.00000
G0 X122.87600 Y120.87600 Z44.40000 F20000.00000
; Layers: 1401
G0 X122.87600 Y120.87600 Z44.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.54200 Y120.87600 Z44.40000 E0.40702 F2400.00000
G1 X110.54200 Y108.54200 Z44.40000 E0.40702 F2400.00000
G1 X122.87600 Y108.54200 Z44.40000 E0.40702 F2400.00000
G1 X122.87600 Y120.87600 Z44.40000 E0.40702 F2400.00000
G1 X120.16655 Y120.87600 Z44.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1402
G0 X122.87600 Y120.87600 Z44.80000 F20000.00000
G0 X133.12700 Y120.87600 Z44.80000 F20000.00000
G0 X133.12700 Y120.87600 Z44.60000 F20000.00000
G0 X133.12700 Y120.87600 Z44.40000 F20000.00000
; Layers: 1403
G0 X133.12700 Y120.87600 Z44.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.12700 Y108.54200 Z44.40000 E0.40702 F2400.00000
G1 X145.45799 Y108.54200 Z44.40000 E0.40692 F2400.00000
G1 X145.45799 Y120.87600 Z44.40000 E0.40702 F2400.00000
G1 X133.12700 Y120.87600 Z44.40000 E0.40692 F2400.00000
G1 X133.12700 Y118.16655 Z44.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1404
G0 X133.12700 Y120.87600 Z44.80000 F20000.00000
G0 X133.12700 Y131.12700 Z44.80000 F20000.00000
G0 X133.12700 Y131.12700 Z44.60000 F20000.00000
G0 X133.12700 Y131.12700 Z44.40000 F20000.00000
; Layers: 1405
G0 X133.12700 Y131.12700 Z44.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.45799 Y131.12700 Z44.40000 E0.40692 F2400.00000
G1 X145.45799 Y143.45799 Z44.40000 E0.40692 F2400.00000
G1 X133.12700 Y143.45799 Z44.40000 E0.40692 F2400.00000
G1 X133.12700 Y131.12700 Z44.40000 E0.40692 F2400.00000
G1 X135.83645 Y131.12700 Z44.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1406
G0 X133.12700 Y131.12700 Z44.80000 F20000.00000
G0 X122.87600 Y131.12700 Z44.80000 F20000.00000
G0 X122.87600 Y131.12700 Z44.60000 F20000.00000
G0 X122.87600 Y131.12700 Z44.40000 F20000.00000
; Layers: 1407
G0 X122.87600 Y131.12700 Z44.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.87600 Y143.45799 Z44.40000 E0.40692 F2400.00000
G1 X110.54200 Y143.45799 Z44.40000 E0.40702 F2400.00000
G1 X110.54200 Y131.12700 Z44.40000 E0.40692 F2400.00000
G1 X122.87600 Y131.12700 Z44.40000 E0.40702 F2400.00000
G1 X122.87600 Y133.83645 Z44.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1408
G0 X122.87600 Y131.12700 Z44.80000 F20000.00000
G0 X122.63300 Y120.63300 Z44.80000 F20000.00000
G0 X122.63300 Y120.63300 Z44.60000 F20000.00000
; Layers: 1409
G0 X122.63300 Y120.63300 Z44.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.29900 Y120.63300 Z44.60000 E0.40702 F2400.00000
G1 X110.29900 Y108.29900 Z44.60000 E0.40702 F2400.00000
G1 X122.63300 Y108.29900 Z44.60000 E0.40702 F2400.00000
G1 X122.63300 Y120.63300 Z44.60000 E0.40702 F2400.00000
G1 X119.92356 Y120.63300 Z44.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1410
G0 X122.63300 Y120.63300 Z45.00000 F20000.00000
G0 X133.37000 Y120.63300 Z45.00000 F20000.00000
G0 X133.37000 Y120.63300 Z44.80000 F20000.00000
G0 X133.37000 Y120.63300 Z44.60000 F20000.00000
; Layers: 1411
G0 X133.37000 Y120.63300 Z44.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.37000 Y108.29900 Z44.60000 E0.40702 F2400.00000
G1 X145.70100 Y108.29900 Z44.60000 E0.40692 F2400.00000
G1 X145.70100 Y120.63300 Z44.60000 E0.40702 F2400.00000
G1 X133.37000 Y120.63300 Z44.60000 E0.40692 F2400.00000
G1 X133.37000 Y117.92356 Z44.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1412
G0 X133.37000 Y120.63300 Z45.00000 F20000.00000
G0 X133.37000 Y131.37000 Z45.00000 F20000.00000
G0 X133.37000 Y131.37000 Z44.80000 F20000.00000
G0 X133.37000 Y131.37000 Z44.60000 F20000.00000
; Layers: 1413
G0 X133.37000 Y131.37000 Z44.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.70100 Y131.37000 Z44.60000 E0.40692 F2400.00000
G1 X145.70100 Y143.70100 Z44.60000 E0.40692 F2400.00000
G1 X133.37000 Y143.70100 Z44.60000 E0.40692 F2400.00000
G1 X133.37000 Y131.37000 Z44.60000 E0.40692 F2400.00000
G1 X136.07944 Y131.37000 Z44.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1414
G0 X133.37000 Y131.37000 Z45.00000 F20000.00000
G0 X122.63300 Y131.37000 Z45.00000 F20000.00000
G0 X122.63300 Y131.37000 Z44.80000 F20000.00000
G0 X122.63300 Y131.37000 Z44.60000 F20000.00000
; Layers: 1415
G0 X122.63300 Y131.37000 Z44.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.63300 Y143.70100 Z44.60000 E0.40692 F2400.00000
G1 X110.29900 Y143.70100 Z44.60000 E0.40702 F2400.00000
G1 X110.29900 Y131.37000 Z44.60000 E0.40692 F2400.00000
G1 X122.63300 Y131.37000 Z44.60000 E0.40702 F2400.00000
G1 X122.63300 Y134.07944 Z44.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1416
G0 X122.63300 Y131.37000 Z45.00000 F20000.00000
G0 X122.39000 Y120.39000 Z45.00000 F20000.00000
G0 X122.39000 Y120.39000 Z44.80000 F20000.00000
; Layers: 1417
G0 X122.39000 Y120.39000 Z44.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.05600 Y120.39000 Z44.80000 E0.40702 F2400.00000
G1 X110.05600 Y108.05600 Z44.80000 E0.40702 F2400.00000
G1 X122.39000 Y108.05600 Z44.80000 E0.40702 F2400.00000
G1 X122.39000 Y120.39000 Z44.80000 E0.40702 F2400.00000
G1 X119.68055 Y120.39000 Z44.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1418
G0 X122.39000 Y120.39000 Z45.20000 F20000.00000
G0 X133.61301 Y120.39000 Z45.20000 F20000.00000
G0 X133.61301 Y120.39000 Z45.00000 F20000.00000
G0 X133.61301 Y120.39000 Z44.80000 F20000.00000
; Layers: 1419
G0 X133.61301 Y120.39000 Z44.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.61301 Y108.05600 Z44.80000 E0.40702 F2400.00000
G1 X145.94400 Y108.05600 Z44.80000 E0.40692 F2400.00000
G1 X145.94400 Y120.39000 Z44.80000 E0.40702 F2400.00000
G1 X133.61301 Y120.39000 Z44.80000 E0.40692 F2400.00000
G1 X133.61301 Y117.68055 Z44.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1420
G0 X133.61301 Y120.39000 Z45.20000 F20000.00000
G0 X133.61301 Y131.61301 Z45.20000 F20000.00000
G0 X133.61301 Y131.61301 Z45.00000 F20000.00000
G0 X133.61301 Y131.61301 Z44.80000 F20000.00000
; Layers: 1421
G0 X133.61301 Y131.61301 Z44.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.94400 Y131.61301 Z44.80000 E0.40692 F2400.00000
G1 X145.94400 Y143.94400 Z44.80000 E0.40692 F2400.00000
G1 X133.61301 Y143.94400 Z44.80000 E0.40692 F2400.00000
G1 X133.61301 Y131.61301 Z44.80000 E0.40692 F2400.00000
G1 X136.32245 Y131.61301 Z44.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1422
G0 X133.61301 Y131.61301 Z45.20000 F20000.00000
G0 X122.39000 Y131.61301 Z45.20000 F20000.00000
G0 X122.39000 Y131.61301 Z45.00000 F20000.00000
G0 X122.39000 Y131.61301 Z44.80000 F20000.00000
; Layers: 1423
G0 X122.39000 Y131.61301 Z44.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.39000 Y143.94400 Z44.80000 E0.40692 F2400.00000
G1 X110.05600 Y143.94400 Z44.80000 E0.40702 F2400.00000
G1 X110.05600 Y131.61301 Z44.80000 E0.40692 F2400.00000
G1 X122.39000 Y131.61301 Z44.80000 E0.40702 F2400.00000
G1 X122.39000 Y134.32245 Z44.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1424
G0 X122.39000 Y131.61301 Z45.20000 F20000.00000
G0 X122.14700 Y120.14700 Z45.20000 F20000.00000
G0 X122.14700 Y120.14700 Z45.00000 F20000.00000
; Layers: 1425
G0 X122.14700 Y120.14700 Z45.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.81400 Y120.14700 Z45.00000 E0.40699 F2400.00000
G1 X109.81400 Y107.81400 Z45.00000 E0.40699 F2400.00000
G1 X122.14700 Y107.81400 Z45.00000 E0.40699 F2400.00000
G1 X122.14700 Y120.14700 Z45.00000 E0.40699 F2400.00000
G1 X119.43756 Y120.14700 Z45.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1426
G0 X122.14700 Y120.14700 Z45.40000 F20000.00000
G0 X133.85500 Y120.14700 Z45.40000 F20000.00000
G0 X133.85500 Y120.14700 Z45.20000 F20000.00000
G0 X133.85500 Y120.14700 Z45.00000 F20000.00000
; Layers: 1427
G0 X133.85500 Y120.14700 Z45.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.85500 Y107.81400 Z45.00000 E0.40699 F2400.00000
G1 X146.18600 Y107.81400 Z45.00000 E0.40692 F2400.00000
G1 X146.18600 Y120.14700 Z45.00000 E0.40699 F2400.00000
G1 X133.85500 Y120.14700 Z45.00000 E0.40692 F2400.00000
G1 X133.85500 Y117.43756 Z45.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1428
G0 X133.85500 Y120.14700 Z45.40000 F20000.00000
G0 X133.85500 Y131.85500 Z45.40000 F20000.00000
G0 X133.85500 Y131.85500 Z45.20000 F20000.00000
G0 X133.85500 Y131.85500 Z45.00000 F20000.00000
; Layers: 1429
G0 X133.85500 Y131.85500 Z45.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.18600 Y131.85500 Z45.00000 E0.40692 F2400.00000
G1 X146.18600 Y144.18600 Z45.00000 E0.40692 F2400.00000
G1 X133.85500 Y144.18600 Z45.00000 E0.40692 F2400.00000
G1 X133.85500 Y131.85500 Z45.00000 E0.40692 F2400.00000
G1 X136.56444 Y131.85500 Z45.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1430
G0 X133.85500 Y131.85500 Z45.40000 F20000.00000
G0 X122.14700 Y131.85500 Z45.40000 F20000.00000
G0 X122.14700 Y131.85500 Z45.20000 F20000.00000
G0 X122.14700 Y131.85500 Z45.00000 F20000.00000
; Layers: 1431
G0 X122.14700 Y131.85500 Z45.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.14700 Y144.18600 Z45.00000 E0.40692 F2400.00000
G1 X109.81400 Y144.18600 Z45.00000 E0.40699 F2400.00000
G1 X109.81400 Y131.85500 Z45.00000 E0.40692 F2400.00000
G1 X122.14700 Y131.85500 Z45.00000 E0.40699 F2400.00000
G1 X122.14700 Y134.56444 Z45.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1432
G0 X122.14700 Y131.85500 Z45.40000 F20000.00000
G0 X121.90500 Y119.90500 Z45.40000 F20000.00000
G0 X121.90500 Y119.90500 Z45.20000 F20000.00000
; Layers: 1433
G0 X121.90500 Y119.90500 Z45.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.57100 Y119.90500 Z45.20000 E0.40702 F2400.00000
G1 X109.57100 Y107.57100 Z45.20000 E0.40702 F2400.00000
G1 X121.90500 Y107.57100 Z45.20000 E0.40702 F2400.00000
G1 X121.90500 Y119.90500 Z45.20000 E0.40702 F2400.00000
G1 X119.19555 Y119.90500 Z45.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1434
G0 X121.90500 Y119.90500 Z45.60000 F20000.00000
G0 X134.09801 Y119.90500 Z45.60000 F20000.00000
G0 X134.09801 Y119.90500 Z45.40000 F20000.00000
G0 X134.09801 Y119.90500 Z45.20000 F20000.00000
; Layers: 1435
G0 X134.09801 Y119.90500 Z45.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.09801 Y107.57100 Z45.20000 E0.40702 F2400.00000
G1 X146.42900 Y107.57100 Z45.20000 E0.40692 F2400.00000
G1 X146.42900 Y119.90500 Z45.20000 E0.40702 F2400.00000
G1 X134.09801 Y119.90500 Z45.20000 E0.40692 F2400.00000
G1 X134.09801 Y117.19555 Z45.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1436
G0 X134.09801 Y119.90500 Z45.60000 F20000.00000
G0 X134.09801 Y132.09801 Z45.60000 F20000.00000
G0 X134.09801 Y132.09801 Z45.40000 F20000.00000
G0 X134.09801 Y132.09801 Z45.20000 F20000.00000
; Layers: 1437
G0 X134.09801 Y132.09801 Z45.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.42900 Y132.09801 Z45.20000 E0.40692 F2400.00000
G1 X146.42900 Y144.42900 Z45.20000 E0.40692 F2400.00000
G1 X134.09801 Y144.42900 Z45.20000 E0.40692 F2400.00000
G1 X134.09801 Y132.09801 Z45.20000 E0.40692 F2400.00000
G1 X136.80745 Y132.09801 Z45.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1438
G0 X134.09801 Y132.09801 Z45.60000 F20000.00000
G0 X121.90500 Y132.09801 Z45.60000 F20000.00000
G0 X121.90500 Y132.09801 Z45.40000 F20000.00000
G0 X121.90500 Y132.09801 Z45.20000 F20000.00000
; Layers: 1439
G0 X121.90500 Y132.09801 Z45.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.90500 Y144.42900 Z45.20000 E0.40692 F2400.00000
G1 X109.57100 Y144.42900 Z45.20000 E0.40702 F2400.00000
G1 X109.57100 Y132.09801 Z45.20000 E0.40692 F2400.00000
G1 X121.90500 Y132.09801 Z45.20000 E0.40702 F2400.00000
G1 X121.90500 Y134.80745 Z45.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1440
G0 X121.90500 Y132.09801 Z45.60000 F20000.00000
G0 X121.66200 Y119.66200 Z45.60000 F20000.00000
G0 X121.66200 Y119.66200 Z45.40000 F20000.00000
; Layers: 1441
G0 X121.66200 Y119.66200 Z45.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.32800 Y119.66200 Z45.40000 E0.40702 F2400.00000
G1 X109.32800 Y107.32800 Z45.40000 E0.40702 F2400.00000
G1 X121.66200 Y107.32800 Z45.40000 E0.40702 F2400.00000
G1 X121.66200 Y119.66200 Z45.40000 E0.40702 F2400.00000
G1 X118.95256 Y119.66200 Z45.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1442
G0 X121.66200 Y119.66200 Z45.80000 F20000.00000
G0 X134.34100 Y119.66200 Z45.80000 F20000.00000
G0 X134.34100 Y119.66200 Z45.60000 F20000.00000
G0 X134.34100 Y119.66200 Z45.40000 F20000.00000
; Layers: 1443
G0 X134.34100 Y119.66200 Z45.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.34100 Y107.32800 Z45.40000 E0.40702 F2400.00000
G1 X146.67200 Y107.32800 Z45.40000 E0.40692 F2400.00000
G1 X146.67200 Y119.66200 Z45.40000 E0.40702 F2400.00000
G1 X134.34100 Y119.66200 Z45.40000 E0.40692 F2400.00000
G1 X134.34100 Y116.95256 Z45.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1444
G0 X134.34100 Y119.66200 Z45.80000 F20000.00000
G0 X134.34100 Y132.34100 Z45.80000 F20000.00000
G0 X134.34100 Y132.34100 Z45.60000 F20000.00000
G0 X134.34100 Y132.34100 Z45.40000 F20000.00000
; Layers: 1445
G0 X134.34100 Y132.34100 Z45.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.67200 Y132.34100 Z45.40000 E0.40692 F2400.00000
G1 X146.67200 Y144.67200 Z45.40000 E0.40692 F2400.00000
G1 X134.34100 Y144.67200 Z45.40000 E0.40692 F2400.00000
G1 X134.34100 Y132.34100 Z45.40000 E0.40692 F2400.00000
G1 X137.05045 Y132.34100 Z45.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1446
G0 X134.34100 Y132.34100 Z45.80000 F20000.00000
G0 X121.66200 Y132.34100 Z45.80000 F20000.00000
G0 X121.66200 Y132.34100 Z45.60000 F20000.00000
G0 X121.66200 Y132.34100 Z45.40000 F20000.00000
; Layers: 1447
G0 X121.66200 Y132.34100 Z45.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.66200 Y144.67200 Z45.40000 E0.40692 F2400.00000
G1 X109.32800 Y144.67200 Z45.40000 E0.40702 F2400.00000
G1 X109.32800 Y132.34100 Z45.40000 E0.40692 F2400.00000
G1 X121.66200 Y132.34100 Z45.40000 E0.40702 F2400.00000
G1 X121.66200 Y135.05045 Z45.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1448
G0 X121.66200 Y132.34100 Z45.80000 F20000.00000
G0 X121.41900 Y119.41900 Z45.80000 F20000.00000
G0 X121.41900 Y119.41900 Z45.60000 F20000.00000
; Layers: 1449
G0 X121.41900 Y119.41900 Z45.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.08500 Y119.41900 Z45.60000 E0.40702 F2400.00000
G1 X109.08500 Y107.08500 Z45.60000 E0.40702 F2400.00000
G1 X121.41900 Y107.08500 Z45.60000 E0.40702 F2400.00000
G1 X121.41900 Y119.41900 Z45.60000 E0.40702 F2400.00000
G1 X118.70955 Y119.41900 Z45.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1450
G0 X121.41900 Y119.41900 Z46.00000 F20000.00000
G0 X134.58400 Y119.41900 Z46.00000 F20000.00000
G0 X134.58400 Y119.41900 Z45.80000 F20000.00000
G0 X134.58400 Y119.41900 Z45.60000 F20000.00000
; Layers: 1451
G0 X134.58400 Y119.41900 Z45.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.58400 Y107.08500 Z45.60000 E0.40702 F2400.00000
G1 X146.91499 Y107.08500 Z45.60000 E0.40692 F2400.00000
G1 X146.91499 Y119.41900 Z45.60000 E0.40702 F2400.00000
G1 X134.58400 Y119.41900 Z45.60000 E0.40692 F2400.00000
G1 X134.58400 Y116.70955 Z45.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1452
G0 X134.58400 Y119.41900 Z46.00000 F20000.00000
G0 X134.58400 Y132.58400 Z46.00000 F20000.00000
G0 X134.58400 Y132.58400 Z45.80000 F20000.00000
G0 X134.58400 Y132.58400 Z45.60000 F20000.00000
; Layers: 1453
G0 X134.58400 Y132.58400 Z45.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.91499 Y132.58400 Z45.60000 E0.40692 F2400.00000
G1 X146.91499 Y144.91499 Z45.60000 E0.40692 F2400.00000
G1 X134.58400 Y144.91499 Z45.60000 E0.40692 F2400.00000
G1 X134.58400 Y132.58400 Z45.60000 E0.40692 F2400.00000
G1 X137.29345 Y132.58400 Z45.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1454
G0 X134.58400 Y132.58400 Z46.00000 F20000.00000
G0 X121.41900 Y132.58400 Z46.00000 F20000.00000
G0 X121.41900 Y132.58400 Z45.80000 F20000.00000
G0 X121.41900 Y132.58400 Z45.60000 F20000.00000
; Layers: 1455
G0 X121.41900 Y132.58400 Z45.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.41900 Y144.91499 Z45.60000 E0.40692 F2400.00000
G1 X109.08500 Y144.91499 Z45.60000 E0.40702 F2400.00000
G1 X109.08500 Y132.58400 Z45.60000 E0.40692 F2400.00000
G1 X121.41900 Y132.58400 Z45.60000 E0.40702 F2400.00000
G1 X121.41900 Y135.29345 Z45.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1456
G0 X121.41900 Y132.58400 Z46.00000 F20000.00000
G0 X121.17600 Y119.17600 Z46.00000 F20000.00000
G0 X121.17600 Y119.17600 Z45.80000 F20000.00000
; Layers: 1457
G0 X121.17600 Y119.17600 Z45.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.84300 Y119.17600 Z45.80000 E0.40699 F2400.00000
G1 X108.84300 Y106.84300 Z45.80000 E0.40699 F2400.00000
G1 X121.17600 Y106.84300 Z45.80000 E0.40699 F2400.00000
G1 X121.17600 Y119.17600 Z45.80000 E0.40699 F2400.00000
G1 X118.46656 Y119.17600 Z45.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1458
G0 X121.17600 Y119.17600 Z46.20000 F20000.00000
G0 X134.82600 Y119.17600 Z46.20000 F20000.00000
G0 X134.82600 Y119.17600 Z46.00000 F20000.00000
G0 X134.82600 Y119.17600 Z45.80000 F20000.00000
; Layers: 1459
G0 X134.82600 Y119.17600 Z45.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.82600 Y106.84300 Z45.80000 E0.40699 F2400.00000
G1 X147.15700 Y106.84300 Z45.80000 E0.40692 F2400.00000
G1 X147.15700 Y119.17600 Z45.80000 E0.40699 F2400.00000
G1 X134.82600 Y119.17600 Z45.80000 E0.40692 F2400.00000
G1 X134.82600 Y116.46656 Z45.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1460
G0 X134.82600 Y119.17600 Z46.20000 F20000.00000
G0 X134.82600 Y132.82600 Z46.20000 F20000.00000
G0 X134.82600 Y132.82600 Z46.00000 F20000.00000
G0 X134.82600 Y132.82600 Z45.80000 F20000.00000
; Layers: 1461
G0 X134.82600 Y132.82600 Z45.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.15700 Y132.82600 Z45.80000 E0.40692 F2400.00000
G1 X147.15700 Y145.15700 Z45.80000 E0.40692 F2400.00000
G1 X134.82600 Y145.15700 Z45.80000 E0.40692 F2400.00000
G1 X134.82600 Y132.82600 Z45.80000 E0.40692 F2400.00000
G1 X137.53545 Y132.82600 Z45.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1462
G0 X134.82600 Y132.82600 Z46.20000 F20000.00000
G0 X121.17600 Y132.82600 Z46.20000 F20000.00000
G0 X121.17600 Y132.82600 Z46.00000 F20000.00000
G0 X121.17600 Y132.82600 Z45.80000 F20000.00000
; Layers: 1463
G0 X121.17600 Y132.82600 Z45.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.17600 Y145.15700 Z45.80000 E0.40692 F2400.00000
G1 X108.84300 Y145.15700 Z45.80000 E0.40699 F2400.00000
G1 X108.84300 Y132.82600 Z45.80000 E0.40692 F2400.00000
G1 X121.17600 Y132.82600 Z45.80000 E0.40699 F2400.00000
G1 X121.17600 Y135.53545 Z45.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1464
G0 X121.17600 Y132.82600 Z46.20000 F20000.00000
G0 X120.93300 Y118.93300 Z46.20000 F20000.00000
G0 X120.93300 Y118.93300 Z46.00000 F20000.00000
; Layers: 1465
G0 X120.93300 Y118.93300 Z46.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.60000 Y118.93300 Z46.00000 E0.40699 F2400.00000
G1 X108.60000 Y106.60000 Z46.00000 E0.40699 F2400.00000
G1 X120.93300 Y106.60000 Z46.00000 E0.40699 F2400.00000
G1 X120.93300 Y118.93300 Z46.00000 E0.40699 F2400.00000
G1 X118.22355 Y118.93300 Z46.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1466
G0 X120.93300 Y118.93300 Z46.40000 F20000.00000
G0 X135.06900 Y118.93300 Z46.40000 F20000.00000
G0 X135.06900 Y118.93300 Z46.20000 F20000.00000
G0 X135.06900 Y118.93300 Z46.00000 F20000.00000
; Layers: 1467
G0 X135.06900 Y118.93300 Z46.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.06900 Y106.60000 Z46.00000 E0.40699 F2400.00000
G1 X147.39999 Y106.60000 Z46.00000 E0.40692 F2400.00000
G1 X147.39999 Y118.93300 Z46.00000 E0.40699 F2400.00000
G1 X135.06900 Y118.93300 Z46.00000 E0.40692 F2400.00000
G1 X135.06900 Y116.22355 Z46.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1468
G0 X135.06900 Y118.93300 Z46.40000 F20000.00000
G0 X135.06900 Y133.06900 Z46.40000 F20000.00000
G0 X135.06900 Y133.06900 Z46.20000 F20000.00000
G0 X135.06900 Y133.06900 Z46.00000 F20000.00000
; Layers: 1469
G0 X135.06900 Y133.06900 Z46.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.39999 Y133.06900 Z46.00000 E0.40692 F2400.00000
G1 X147.39999 Y145.39999 Z46.00000 E0.40692 F2400.00000
G1 X135.06900 Y145.39999 Z46.00000 E0.40692 F2400.00000
G1 X135.06900 Y133.06900 Z46.00000 E0.40692 F2400.00000
G1 X137.77845 Y133.06900 Z46.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1470
G0 X135.06900 Y133.06900 Z46.40000 F20000.00000
G0 X120.93300 Y133.06900 Z46.40000 F20000.00000
G0 X120.93300 Y133.06900 Z46.20000 F20000.00000
G0 X120.93300 Y133.06900 Z46.00000 F20000.00000
; Layers: 1471
G0 X120.93300 Y133.06900 Z46.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.93300 Y145.39999 Z46.00000 E0.40692 F2400.00000
G1 X108.60000 Y145.39999 Z46.00000 E0.40699 F2400.00000
G1 X108.60000 Y133.06900 Z46.00000 E0.40692 F2400.00000
G1 X120.93300 Y133.06900 Z46.00000 E0.40699 F2400.00000
G1 X120.93300 Y135.77845 Z46.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1472
G0 X120.93300 Y133.06900 Z46.40000 F20000.00000
G0 X120.69000 Y118.69000 Z46.40000 F20000.00000
G0 X120.69000 Y118.69000 Z46.20000 F20000.00000
; Layers: 1473
G0 X120.69000 Y118.69000 Z46.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.35700 Y118.69000 Z46.20000 E0.40699 F2400.00000
G1 X108.35700 Y106.35700 Z46.20000 E0.40699 F2400.00000
G1 X120.69000 Y106.35700 Z46.20000 E0.40699 F2400.00000
G1 X120.69000 Y118.69000 Z46.20000 E0.40699 F2400.00000
G1 X117.98056 Y118.69000 Z46.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1474
G0 X120.69000 Y118.69000 Z46.60000 F20000.00000
G0 X135.31200 Y118.69000 Z46.60000 F20000.00000
G0 X135.31200 Y118.69000 Z46.40000 F20000.00000
G0 X135.31200 Y118.69000 Z46.20000 F20000.00000
; Layers: 1475
G0 X135.31200 Y118.69000 Z46.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.31200 Y106.35700 Z46.20000 E0.40699 F2400.00000
G1 X147.64301 Y106.35700 Z46.20000 E0.40692 F2400.00000
G1 X147.64301 Y118.69000 Z46.20000 E0.40699 F2400.00000
G1 X135.31200 Y118.69000 Z46.20000 E0.40692 F2400.00000
G1 X135.31200 Y115.98056 Z46.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1476
G0 X135.31200 Y118.69000 Z46.60000 F20000.00000
G0 X135.31200 Y133.31200 Z46.60000 F20000.00000
G0 X135.31200 Y133.31200 Z46.40000 F20000.00000
G0 X135.31200 Y133.31200 Z46.20000 F20000.00000
; Layers: 1477
G0 X135.31200 Y133.31200 Z46.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.64301 Y133.31200 Z46.20000 E0.40692 F2400.00000
G1 X147.64301 Y145.64301 Z46.20000 E0.40692 F2400.00000
G1 X135.31200 Y145.64301 Z46.20000 E0.40692 F2400.00000
G1 X135.31200 Y133.31200 Z46.20000 E0.40692 F2400.00000
G1 X138.02144 Y133.31200 Z46.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1478
G0 X135.31200 Y133.31200 Z46.60000 F20000.00000
G0 X120.69000 Y133.31200 Z46.60000 F20000.00000
G0 X120.69000 Y133.31200 Z46.40000 F20000.00000
G0 X120.69000 Y133.31200 Z46.20000 F20000.00000
; Layers: 1479
G0 X120.69000 Y133.31200 Z46.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.69000 Y145.64301 Z46.20000 E0.40692 F2400.00000
G1 X108.35700 Y145.64301 Z46.20000 E0.40699 F2400.00000
G1 X108.35700 Y133.31200 Z46.20000 E0.40692 F2400.00000
G1 X120.69000 Y133.31200 Z46.20000 E0.40699 F2400.00000
G1 X120.69000 Y136.02144 Z46.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1480
G0 X120.69000 Y133.31200 Z46.60000 F20000.00000
G0 X120.44700 Y118.44700 Z46.60000 F20000.00000
G0 X120.44700 Y118.44700 Z46.40000 F20000.00000
; Layers: 1481
G0 X120.44700 Y118.44700 Z46.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.11500 Y118.44700 Z46.40000 E0.40696 F2400.00000
G1 X108.11500 Y106.11500 Z46.40000 E0.40696 F2400.00000
G1 X120.44700 Y106.11500 Z46.40000 E0.40696 F2400.00000
G1 X120.44700 Y118.44700 Z46.40000 E0.40696 F2400.00000
G1 X117.73755 Y118.44700 Z46.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1482
G0 X120.44700 Y118.44700 Z46.80000 F20000.00000
G0 X135.55400 Y118.44700 Z46.80000 F20000.00000
G0 X135.55400 Y118.44700 Z46.60000 F20000.00000
G0 X135.55400 Y118.44700 Z46.40000 F20000.00000
; Layers: 1483
G0 X135.55400 Y118.44700 Z46.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.55400 Y106.11500 Z46.40000 E0.40696 F2400.00000
G1 X147.88499 Y106.11500 Z46.40000 E0.40692 F2400.00000
G1 X147.88499 Y118.44700 Z46.40000 E0.40696 F2400.00000
G1 X135.55400 Y118.44700 Z46.40000 E0.40692 F2400.00000
G1 X135.55400 Y115.73755 Z46.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1484
G0 X135.55400 Y118.44700 Z46.80000 F20000.00000
G0 X135.55400 Y133.55400 Z46.80000 F20000.00000
G0 X135.55400 Y133.55400 Z46.60000 F20000.00000
G0 X135.55400 Y133.55400 Z46.40000 F20000.00000
; Layers: 1485
G0 X135.55400 Y133.55400 Z46.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.88499 Y133.55400 Z46.40000 E0.40692 F2400.00000
G1 X147.88499 Y145.88499 Z46.40000 E0.40692 F2400.00000
G1 X135.55400 Y145.88499 Z46.40000 E0.40692 F2400.00000
G1 X135.55400 Y133.55400 Z46.40000 E0.40692 F2400.00000
G1 X138.26345 Y133.55400 Z46.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1486
G0 X135.55400 Y133.55400 Z46.80000 F20000.00000
G0 X120.44700 Y133.55400 Z46.80000 F20000.00000
G0 X120.44700 Y133.55400 Z46.60000 F20000.00000
G0 X120.44700 Y133.55400 Z46.40000 F20000.00000
; Layers: 1487
G0 X120.44700 Y133.55400 Z46.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.44700 Y145.88499 Z46.40000 E0.40692 F2400.00000
G1 X108.11500 Y145.88499 Z46.40000 E0.40696 F2400.00000
G1 X108.11500 Y133.55400 Z46.40000 E0.40692 F2400.00000
G1 X120.44700 Y133.55400 Z46.40000 E0.40696 F2400.00000
G1 X120.44700 Y136.26345 Z46.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1488
G0 X120.44700 Y133.55400 Z46.80000 F20000.00000
G0 X120.20500 Y118.20500 Z46.80000 F20000.00000
G0 X120.20500 Y118.20500 Z46.60000 F20000.00000
; Layers: 1489
G0 X120.20500 Y118.20500 Z46.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.87200 Y118.20500 Z46.60000 E0.40699 F2400.00000
G1 X107.87200 Y105.87200 Z46.60000 E0.40699 F2400.00000
G1 X120.20500 Y105.87200 Z46.60000 E0.40699 F2400.00000
G1 X120.20500 Y118.20500 Z46.60000 E0.40699 F2400.00000
G1 X117.49555 Y118.20500 Z46.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1490
G0 X120.20500 Y118.20500 Z47.00000 F20000.00000
G0 X135.79700 Y118.20500 Z47.00000 F20000.00000
G0 X135.79700 Y118.20500 Z46.80000 F20000.00000
G0 X135.79700 Y118.20500 Z46.60000 F20000.00000
; Layers: 1491
G0 X135.79700 Y118.20500 Z46.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.79700 Y105.87200 Z46.60000 E0.40699 F2400.00000
G1 X148.12801 Y105.87200 Z46.60000 E0.40692 F2400.00000
G1 X148.12801 Y118.20500 Z46.60000 E0.40699 F2400.00000
G1 X135.79700 Y118.20500 Z46.60000 E0.40692 F2400.00000
G1 X135.79700 Y115.49555 Z46.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1492
G0 X135.79700 Y118.20500 Z47.00000 F20000.00000
G0 X135.79700 Y133.79700 Z47.00000 F20000.00000
G0 X135.79700 Y133.79700 Z46.80000 F20000.00000
G0 X135.79700 Y133.79700 Z46.60000 F20000.00000
; Layers: 1493
G0 X135.79700 Y133.79700 Z46.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.12801 Y133.79700 Z46.60000 E0.40692 F2400.00000
G1 X148.12801 Y146.12801 Z46.60000 E0.40692 F2400.00000
G1 X135.79700 Y146.12801 Z46.60000 E0.40692 F2400.00000
G1 X135.79700 Y133.79700 Z46.60000 E0.40692 F2400.00000
G1 X138.50644 Y133.79700 Z46.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1494
G0 X135.79700 Y133.79700 Z47.00000 F20000.00000
G0 X120.20500 Y133.79700 Z47.00000 F20000.00000
G0 X120.20500 Y133.79700 Z46.80000 F20000.00000
G0 X120.20500 Y133.79700 Z46.60000 F20000.00000
; Layers: 1495
G0 X120.20500 Y133.79700 Z46.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.20500 Y146.12801 Z46.60000 E0.40692 F2400.00000
G1 X107.87200 Y146.12801 Z46.60000 E0.40699 F2400.00000
G1 X107.87200 Y133.79700 Z46.60000 E0.40692 F2400.00000
G1 X120.20500 Y133.79700 Z46.60000 E0.40699 F2400.00000
G1 X120.20500 Y136.50644 Z46.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1496
G0 X120.20500 Y133.79700 Z47.00000 F20000.00000
G0 X119.96200 Y117.96200 Z47.00000 F20000.00000
G0 X119.96200 Y117.96200 Z46.80000 F20000.00000
; Layers: 1497
G0 X119.96200 Y117.96200 Z46.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.62900 Y117.96200 Z46.80000 E0.40699 F2400.00000
G1 X107.62900 Y105.62900 Z46.80000 E0.40699 F2400.00000
G1 X119.96200 Y105.62900 Z46.80000 E0.40699 F2400.00000
G1 X119.96200 Y117.96200 Z46.80000 E0.40699 F2400.00000
G1 X117.25255 Y117.96200 Z46.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1498
G0 X119.96200 Y117.96200 Z47.20000 F20000.00000
G0 X136.03999 Y117.96200 Z47.20000 F20000.00000
G0 X136.03999 Y117.96200 Z47.00000 F20000.00000
G0 X136.03999 Y117.96200 Z46.80000 F20000.00000
; Layers: 1499
G0 X136.03999 Y117.96200 Z46.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.03999 Y105.62900 Z46.80000 E0.40699 F2400.00000
G1 X148.37100 Y105.62900 Z46.80000 E0.40692 F2400.00000
G1 X148.37100 Y117.96200 Z46.80000 E0.40699 F2400.00000
G1 X136.03999 Y117.96200 Z46.80000 E0.40692 F2400.00000
G1 X136.03999 Y115.25255 Z46.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1500
G0 X136.03999 Y117.96200 Z47.20000 F20000.00000
G0 X136.03999 Y134.03999 Z47.20000 F20000.00000
G0 X136.03999 Y134.03999 Z47.00000 F20000.00000
G0 X136.03999 Y134.03999 Z46.80000 F20000.00000
; Layers: 1501
G0 X136.03999 Y134.03999 Z46.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.37100 Y134.03999 Z46.80000 E0.40692 F2400.00000
G1 X148.37100 Y146.37100 Z46.80000 E0.40692 F2400.00000
G1 X136.03999 Y146.37100 Z46.80000 E0.40692 F2400.00000
G1 X136.03999 Y134.03999 Z46.80000 E0.40692 F2400.00000
G1 X138.74944 Y134.03999 Z46.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1502
G0 X136.03999 Y134.03999 Z47.20000 F20000.00000
G0 X119.96200 Y134.03999 Z47.20000 F20000.00000
G0 X119.96200 Y134.03999 Z47.00000 F20000.00000
G0 X119.96200 Y134.03999 Z46.80000 F20000.00000
; Layers: 1503
G0 X119.96200 Y134.03999 Z46.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.96200 Y146.37100 Z46.80000 E0.40692 F2400.00000
G1 X107.62900 Y146.37100 Z46.80000 E0.40699 F2400.00000
G1 X107.62900 Y134.03999 Z46.80000 E0.40692 F2400.00000
G1 X119.96200 Y134.03999 Z46.80000 E0.40699 F2400.00000
G1 X119.96200 Y136.74944 Z46.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1504
G0 X119.96200 Y134.03999 Z47.20000 F20000.00000
G0 X119.71900 Y117.71900 Z47.20000 F20000.00000
G0 X119.71900 Y117.71900 Z47.00000 F20000.00000
; Layers: 1505
G0 X119.71900 Y117.71900 Z47.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.38700 Y117.71900 Z47.00000 E0.40696 F2400.00000
G1 X107.38700 Y105.38700 Z47.00000 E0.40696 F2400.00000
G1 X119.71900 Y105.38700 Z47.00000 E0.40696 F2400.00000
G1 X119.71900 Y117.71900 Z47.00000 E0.40696 F2400.00000
G1 X117.00955 Y117.71900 Z47.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1506
G0 X119.71900 Y117.71900 Z47.40000 F20000.00000
G0 X136.28200 Y117.71900 Z47.40000 F20000.00000
G0 X136.28200 Y117.71900 Z47.20000 F20000.00000
G0 X136.28200 Y117.71900 Z47.00000 F20000.00000
; Layers: 1507
G0 X136.28200 Y117.71900 Z47.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.28200 Y105.38700 Z47.00000 E0.40696 F2400.00000
G1 X148.61301 Y105.38700 Z47.00000 E0.40692 F2400.00000
G1 X148.61301 Y117.71900 Z47.00000 E0.40696 F2400.00000
G1 X136.28200 Y117.71900 Z47.00000 E0.40692 F2400.00000
G1 X136.28200 Y115.00955 Z47.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1508
G0 X136.28200 Y117.71900 Z47.40000 F20000.00000
G0 X136.28200 Y134.28200 Z47.40000 F20000.00000
G0 X136.28200 Y134.28200 Z47.20000 F20000.00000
G0 X136.28200 Y134.28200 Z47.00000 F20000.00000
; Layers: 1509
G0 X136.28200 Y134.28200 Z47.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.61301 Y134.28200 Z47.00000 E0.40692 F2400.00000
G1 X148.61301 Y146.61301 Z47.00000 E0.40692 F2400.00000
G1 X136.28200 Y146.61301 Z47.00000 E0.40692 F2400.00000
G1 X136.28200 Y134.28200 Z47.00000 E0.40692 F2400.00000
G1 X138.99145 Y134.28200 Z47.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1510
G0 X136.28200 Y134.28200 Z47.40000 F20000.00000
G0 X119.71900 Y134.28200 Z47.40000 F20000.00000
G0 X119.71900 Y134.28200 Z47.20000 F20000.00000
G0 X119.71900 Y134.28200 Z47.00000 F20000.00000
; Layers: 1511
G0 X119.71900 Y134.28200 Z47.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.71900 Y146.61301 Z47.00000 E0.40692 F2400.00000
G1 X107.38700 Y146.61301 Z47.00000 E0.40696 F2400.00000
G1 X107.38700 Y134.28200 Z47.00000 E0.40692 F2400.00000
G1 X119.71900 Y134.28200 Z47.00000 E0.40696 F2400.00000
G1 X119.71900 Y136.99145 Z47.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1512
G0 X119.71900 Y134.28200 Z47.40000 F20000.00000
G0 X119.47600 Y117.47600 Z47.40000 F20000.00000
G0 X119.47600 Y117.47600 Z47.20000 F20000.00000
; Layers: 1513
G0 X119.47600 Y117.47600 Z47.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.14400 Y117.47600 Z47.20000 E0.40696 F2400.00000
G1 X107.14400 Y105.14400 Z47.20000 E0.40696 F2400.00000
G1 X119.47600 Y105.14400 Z47.20000 E0.40696 F2400.00000
G1 X119.47600 Y117.47600 Z47.20000 E0.40696 F2400.00000
G1 X116.76655 Y117.47600 Z47.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1514
G0 X119.47600 Y117.47600 Z47.60000 F20000.00000
G0 X136.52499 Y117.47600 Z47.60000 F20000.00000
G0 X136.52499 Y117.47600 Z47.40000 F20000.00000
G0 X136.52499 Y117.47600 Z47.20000 F20000.00000
; Layers: 1515
G0 X136.52499 Y117.47600 Z47.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.52499 Y105.14400 Z47.20000 E0.40696 F2400.00000
G1 X148.85600 Y105.14400 Z47.20000 E0.40692 F2400.00000
G1 X148.85600 Y117.47600 Z47.20000 E0.40696 F2400.00000
G1 X136.52499 Y117.47600 Z47.20000 E0.40692 F2400.00000
G1 X136.52499 Y114.76655 Z47.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1516
G0 X136.52499 Y117.47600 Z47.60000 F20000.00000
G0 X136.52499 Y134.52499 Z47.60000 F20000.00000
G0 X136.52499 Y134.52499 Z47.40000 F20000.00000
G0 X136.52499 Y134.52499 Z47.20000 F20000.00000
; Layers: 1517
G0 X136.52499 Y134.52499 Z47.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.85600 Y134.52499 Z47.20000 E0.40692 F2400.00000
G1 X148.85600 Y146.85600 Z47.20000 E0.40692 F2400.00000
G1 X136.52499 Y146.85600 Z47.20000 E0.40692 F2400.00000
G1 X136.52499 Y134.52499 Z47.20000 E0.40692 F2400.00000
G1 X139.23444 Y134.52499 Z47.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1518
G0 X136.52499 Y134.52499 Z47.60000 F20000.00000
G0 X119.47600 Y134.52499 Z47.60000 F20000.00000
G0 X119.47600 Y134.52499 Z47.40000 F20000.00000
G0 X119.47600 Y134.52499 Z47.20000 F20000.00000
; Layers: 1519
G0 X119.47600 Y134.52499 Z47.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.47600 Y146.85600 Z47.20000 E0.40692 F2400.00000
G1 X107.14400 Y146.85600 Z47.20000 E0.40696 F2400.00000
G1 X107.14400 Y134.52499 Z47.20000 E0.40692 F2400.00000
G1 X119.47600 Y134.52499 Z47.20000 E0.40696 F2400.00000
G1 X119.47600 Y137.23444 Z47.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1520
G0 X119.47600 Y134.52499 Z47.60000 F20000.00000
G0 X119.23300 Y117.23300 Z47.60000 F20000.00000
G0 X119.23300 Y117.23300 Z47.40000 F20000.00000
; Layers: 1521
G0 X119.23300 Y117.23300 Z47.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.90100 Y117.23300 Z47.40000 E0.40696 F2400.00000
G1 X106.90100 Y104.90100 Z47.40000 E0.40696 F2400.00000
G1 X119.23300 Y104.90100 Z47.40000 E0.40696 F2400.00000
G1 X119.23300 Y117.23300 Z47.40000 E0.40696 F2400.00000
G1 X116.52355 Y117.23300 Z47.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1522
G0 X119.23300 Y117.23300 Z47.80000 F20000.00000
G0 X136.76801 Y117.23300 Z47.80000 F20000.00000
G0 X136.76801 Y117.23300 Z47.60000 F20000.00000
G0 X136.76801 Y117.23300 Z47.40000 F20000.00000
; Layers: 1523
G0 X136.76801 Y117.23300 Z47.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.76801 Y104.90100 Z47.40000 E0.40696 F2400.00000
G1 X149.09900 Y104.90100 Z47.40000 E0.40692 F2400.00000
G1 X149.09900 Y117.23300 Z47.40000 E0.40696 F2400.00000
G1 X136.76801 Y117.23300 Z47.40000 E0.40692 F2400.00000
G1 X136.76801 Y114.52355 Z47.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1524
G0 X136.76801 Y117.23300 Z47.80000 F20000.00000
G0 X136.76801 Y134.76801 Z47.80000 F20000.00000
G0 X136.76801 Y134.76801 Z47.60000 F20000.00000
G0 X136.76801 Y134.76801 Z47.40000 F20000.00000
; Layers: 1525
G0 X136.76801 Y134.76801 Z47.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.09900 Y134.76801 Z47.40000 E0.40692 F2400.00000
G1 X149.09900 Y147.09900 Z47.40000 E0.40692 F2400.00000
G1 X136.76801 Y147.09900 Z47.40000 E0.40692 F2400.00000
G1 X136.76801 Y134.76801 Z47.40000 E0.40692 F2400.00000
G1 X139.47745 Y134.76801 Z47.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1526
G0 X136.76801 Y134.76801 Z47.80000 F20000.00000
G0 X119.23300 Y134.76801 Z47.80000 F20000.00000
G0 X119.23300 Y134.76801 Z47.60000 F20000.00000
G0 X119.23300 Y134.76801 Z47.40000 F20000.00000
; Layers: 1527
G0 X119.23300 Y134.76801 Z47.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.23300 Y147.09900 Z47.40000 E0.40692 F2400.00000
G1 X106.90100 Y147.09900 Z47.40000 E0.40696 F2400.00000
G1 X106.90100 Y134.76801 Z47.40000 E0.40692 F2400.00000
G1 X119.23300 Y134.76801 Z47.40000 E0.40696 F2400.00000
G1 X119.23300 Y137.47745 Z47.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1528
G0 X119.23300 Y134.76801 Z47.80000 F20000.00000
G0 X118.99000 Y116.99000 Z47.80000 F20000.00000
G0 X118.99000 Y116.99000 Z47.60000 F20000.00000
; Layers: 1529
G0 X118.99000 Y116.99000 Z47.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.65900 Y116.99000 Z47.60000 E0.40692 F2400.00000
G1 X106.65900 Y104.65900 Z47.60000 E0.40692 F2400.00000
G1 X118.99000 Y104.65900 Z47.60000 E0.40692 F2400.00000
G1 X118.99000 Y116.99000 Z47.60000 E0.40692 F2400.00000
G1 X116.28055 Y116.99000 Z47.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1530
G0 X118.99000 Y116.99000 Z48.00000 F20000.00000
G0 X137.00999 Y116.99000 Z48.00000 F20000.00000
G0 X137.00999 Y116.99000 Z47.80000 F20000.00000
G0 X137.00999 Y116.99000 Z47.60000 F20000.00000
; Layers: 1531
G0 X137.00999 Y116.99000 Z47.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.00999 Y104.65900 Z47.60000 E0.40692 F2400.00000
G1 X149.34100 Y104.65900 Z47.60000 E0.40692 F2400.00000
G1 X149.34100 Y116.99000 Z47.60000 E0.40692 F2400.00000
G1 X137.00999 Y116.99000 Z47.60000 E0.40692 F2400.00000
G1 X137.00999 Y114.28055 Z47.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1532
G0 X137.00999 Y116.99000 Z48.00000 F20000.00000
G0 X137.00999 Y135.00999 Z48.00000 F20000.00000
G0 X137.00999 Y135.00999 Z47.80000 F20000.00000
G0 X137.00999 Y135.00999 Z47.60000 F20000.00000
; Layers: 1533
G0 X137.00999 Y135.00999 Z47.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.34100 Y135.00999 Z47.60000 E0.40692 F2400.00000
G1 X149.34100 Y147.34100 Z47.60000 E0.40692 F2400.00000
G1 X137.00999 Y147.34100 Z47.60000 E0.40692 F2400.00000
G1 X137.00999 Y135.00999 Z47.60000 E0.40692 F2400.00000
G1 X139.71944 Y135.00999 Z47.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1534
G0 X137.00999 Y135.00999 Z48.00000 F20000.00000
G0 X118.99000 Y135.00999 Z48.00000 F20000.00000
G0 X118.99000 Y135.00999 Z47.80000 F20000.00000
G0 X118.99000 Y135.00999 Z47.60000 F20000.00000
; Layers: 1535
G0 X118.99000 Y135.00999 Z47.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.99000 Y147.34100 Z47.60000 E0.40692 F2400.00000
G1 X106.65900 Y147.34100 Z47.60000 E0.40692 F2400.00000
G1 X106.65900 Y135.00999 Z47.60000 E0.40692 F2400.00000
G1 X118.99000 Y135.00999 Z47.60000 E0.40692 F2400.00000
G1 X118.99000 Y137.71944 Z47.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1536
G0 X118.99000 Y135.00999 Z48.00000 F20000.00000
G0 X118.74700 Y116.74700 Z48.00000 F20000.00000
G0 X118.74700 Y116.74700 Z47.80000 F20000.00000
; Layers: 1537
G0 X118.74700 Y116.74700 Z47.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.41600 Y116.74700 Z47.80000 E0.40692 F2400.00000
G1 X106.41600 Y104.41600 Z47.80000 E0.40692 F2400.00000
G1 X118.74700 Y104.41600 Z47.80000 E0.40692 F2400.00000
G1 X118.74700 Y116.74700 Z47.80000 E0.40692 F2400.00000
G1 X116.03755 Y116.74700 Z47.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1538
G0 X118.74700 Y116.74700 Z48.20000 F20000.00000
G0 X137.25301 Y116.74700 Z48.20000 F20000.00000
G0 X137.25301 Y116.74700 Z48.00000 F20000.00000
G0 X137.25301 Y116.74700 Z47.80000 F20000.00000
; Layers: 1539
G0 X137.25301 Y116.74700 Z47.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.25301 Y104.41600 Z47.80000 E0.40692 F2400.00000
G1 X149.58400 Y104.41600 Z47.80000 E0.40692 F2400.00000
G1 X149.58400 Y116.74700 Z47.80000 E0.40692 F2400.00000
G1 X137.25301 Y116.74700 Z47.80000 E0.40692 F2400.00000
G1 X137.25301 Y114.03755 Z47.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1540
G0 X137.25301 Y116.74700 Z48.20000 F20000.00000
G0 X137.25301 Y135.25301 Z48.20000 F20000.00000
G0 X137.25301 Y135.25301 Z48.00000 F20000.00000
G0 X137.25301 Y135.25301 Z47.80000 F20000.00000
; Layers: 1541
G0 X137.25301 Y135.25301 Z47.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.58400 Y135.25301 Z47.80000 E0.40692 F2400.00000
G1 X149.58400 Y147.58400 Z47.80000 E0.40692 F2400.00000
G1 X137.25301 Y147.58400 Z47.80000 E0.40692 F2400.00000
G1 X137.25301 Y135.25301 Z47.80000 E0.40692 F2400.00000
G1 X139.96245 Y135.25301 Z47.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1542
G0 X137.25301 Y135.25301 Z48.20000 F20000.00000
G0 X118.74700 Y135.25301 Z48.20000 F20000.00000
G0 X118.74700 Y135.25301 Z48.00000 F20000.00000
G0 X118.74700 Y135.25301 Z47.80000 F20000.00000
; Layers: 1543
G0 X118.74700 Y135.25301 Z47.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.74700 Y147.58400 Z47.80000 E0.40692 F2400.00000
G1 X106.41600 Y147.58400 Z47.80000 E0.40692 F2400.00000
G1 X106.41600 Y135.25301 Z47.80000 E0.40692 F2400.00000
G1 X118.74700 Y135.25301 Z47.80000 E0.40692 F2400.00000
G1 X118.74700 Y137.96245 Z47.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1544
G0 X118.74700 Y135.25301 Z48.20000 F20000.00000
G0 X118.50500 Y116.50500 Z48.20000 F20000.00000
G0 X118.50500 Y116.50500 Z48.00000 F20000.00000
; Layers: 1545
G0 X118.50500 Y116.50500 Z48.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.17300 Y116.50500 Z48.00000 E0.40696 F2400.00000
G1 X106.17300 Y104.17300 Z48.00000 E0.40696 F2400.00000
G1 X118.50500 Y104.17300 Z48.00000 E0.40696 F2400.00000
G1 X118.50500 Y116.50500 Z48.00000 E0.40696 F2400.00000
G1 X115.79555 Y116.50500 Z48.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1546
G0 X118.50500 Y116.50500 Z48.40000 F20000.00000
G0 X137.49600 Y116.50500 Z48.40000 F20000.00000
G0 X137.49600 Y116.50500 Z48.20000 F20000.00000
G0 X137.49600 Y116.50500 Z48.00000 F20000.00000
; Layers: 1547
G0 X137.49600 Y116.50500 Z48.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.49600 Y104.17300 Z48.00000 E0.40696 F2400.00000
G1 X149.82700 Y104.17300 Z48.00000 E0.40692 F2400.00000
G1 X149.82700 Y116.50500 Z48.00000 E0.40696 F2400.00000
G1 X137.49600 Y116.50500 Z48.00000 E0.40692 F2400.00000
G1 X137.49600 Y113.79555 Z48.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1548
G0 X137.49600 Y116.50500 Z48.40000 F20000.00000
G0 X137.49600 Y135.49600 Z48.40000 F20000.00000
G0 X137.49600 Y135.49600 Z48.20000 F20000.00000
G0 X137.49600 Y135.49600 Z48.00000 F20000.00000
; Layers: 1549
G0 X137.49600 Y135.49600 Z48.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.82700 Y135.49600 Z48.00000 E0.40692 F2400.00000
G1 X149.82700 Y147.82700 Z48.00000 E0.40692 F2400.00000
G1 X137.49600 Y147.82700 Z48.00000 E0.40692 F2400.00000
G1 X137.49600 Y135.49600 Z48.00000 E0.40692 F2400.00000
G1 X140.20545 Y135.49600 Z48.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1550
G0 X137.49600 Y135.49600 Z48.40000 F20000.00000
G0 X118.50500 Y135.49600 Z48.40000 F20000.00000
G0 X118.50500 Y135.49600 Z48.20000 F20000.00000
G0 X118.50500 Y135.49600 Z48.00000 F20000.00000
; Layers: 1551
G0 X118.50500 Y135.49600 Z48.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.50500 Y147.82700 Z48.00000 E0.40692 F2400.00000
G1 X106.17300 Y147.82700 Z48.00000 E0.40696 F2400.00000
G1 X106.17300 Y135.49600 Z48.00000 E0.40692 F2400.00000
G1 X118.50500 Y135.49600 Z48.00000 E0.40696 F2400.00000
G1 X118.50500 Y138.20545 Z48.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1552
G0 X118.50500 Y135.49600 Z48.40000 F20000.00000
G0 X118.26200 Y116.26200 Z48.40000 F20000.00000
G0 X118.26200 Y116.26200 Z48.20000 F20000.00000
; Layers: 1553
G0 X118.26200 Y116.26200 Z48.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.93000 Y116.26200 Z48.20000 E0.40696 F2400.00000
G1 X105.93000 Y103.93000 Z48.20000 E0.40696 F2400.00000
G1 X118.26200 Y103.93000 Z48.20000 E0.40696 F2400.00000
G1 X118.26200 Y116.26200 Z48.20000 E0.40696 F2400.00000
G1 X115.55255 Y116.26200 Z48.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1554
G0 X118.26200 Y116.26200 Z48.60000 F20000.00000
G0 X137.73900 Y116.26200 Z48.60000 F20000.00000
G0 X137.73900 Y116.26200 Z48.40000 F20000.00000
G0 X137.73900 Y116.26200 Z48.20000 F20000.00000
; Layers: 1555
G0 X137.73900 Y116.26200 Z48.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.73900 Y103.93000 Z48.20000 E0.40696 F2400.00000
G1 X150.07001 Y103.93000 Z48.20000 E0.40692 F2400.00000
G1 X150.07001 Y116.26200 Z48.20000 E0.40696 F2400.00000
G1 X137.73900 Y116.26200 Z48.20000 E0.40692 F2400.00000
G1 X137.73900 Y113.55255 Z48.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1556
G0 X137.73900 Y116.26200 Z48.60000 F20000.00000
G0 X137.73900 Y135.73900 Z48.60000 F20000.00000
G0 X137.73900 Y135.73900 Z48.40000 F20000.00000
G0 X137.73900 Y135.73900 Z48.20000 F20000.00000
; Layers: 1557
G0 X137.73900 Y135.73900 Z48.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.07001 Y135.73900 Z48.20000 E0.40692 F2400.00000
G1 X150.07001 Y148.07001 Z48.20000 E0.40692 F2400.00000
G1 X137.73900 Y148.07001 Z48.20000 E0.40692 F2400.00000
G1 X137.73900 Y135.73900 Z48.20000 E0.40692 F2400.00000
G1 X140.44845 Y135.73900 Z48.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1558
G0 X137.73900 Y135.73900 Z48.60000 F20000.00000
G0 X118.26200 Y135.73900 Z48.60000 F20000.00000
G0 X118.26200 Y135.73900 Z48.40000 F20000.00000
G0 X118.26200 Y135.73900 Z48.20000 F20000.00000
; Layers: 1559
G0 X118.26200 Y135.73900 Z48.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.26200 Y148.07001 Z48.20000 E0.40692 F2400.00000
G1 X105.93000 Y148.07001 Z48.20000 E0.40696 F2400.00000
G1 X105.93000 Y135.73900 Z48.20000 E0.40692 F2400.00000
G1 X118.26200 Y135.73900 Z48.20000 E0.40696 F2400.00000
G1 X118.26200 Y138.44845 Z48.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1560
G0 X118.26200 Y135.73900 Z48.60000 F20000.00000
G0 X118.01900 Y116.01900 Z48.60000 F20000.00000
G0 X118.01900 Y116.01900 Z48.40000 F20000.00000
; Layers: 1561
G0 X118.01900 Y116.01900 Z48.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.68800 Y116.01900 Z48.40000 E0.40692 F2400.00000
G1 X105.68800 Y103.68800 Z48.40000 E0.40692 F2400.00000
G1 X118.01900 Y103.68800 Z48.40000 E0.40692 F2400.00000
G1 X118.01900 Y116.01900 Z48.40000 E0.40692 F2400.00000
G1 X115.30955 Y116.01900 Z48.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1562
G0 X118.01900 Y116.01900 Z48.80000 F20000.00000
G0 X137.98100 Y116.01900 Z48.80000 F20000.00000
G0 X137.98100 Y116.01900 Z48.60000 F20000.00000
G0 X137.98100 Y116.01900 Z48.40000 F20000.00000
; Layers: 1563
G0 X137.98100 Y116.01900 Z48.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.98100 Y103.68800 Z48.40000 E0.40692 F2400.00000
G1 X150.31200 Y103.68800 Z48.40000 E0.40692 F2400.00000
G1 X150.31200 Y116.01900 Z48.40000 E0.40692 F2400.00000
G1 X137.98100 Y116.01900 Z48.40000 E0.40692 F2400.00000
G1 X137.98100 Y113.30955 Z48.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1564
G0 X137.98100 Y116.01900 Z48.80000 F20000.00000
G0 X137.98100 Y135.98100 Z48.80000 F20000.00000
G0 X137.98100 Y135.98100 Z48.60000 F20000.00000
G0 X137.98100 Y135.98100 Z48.40000 F20000.00000
; Layers: 1565
G0 X137.98100 Y135.98100 Z48.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.31200 Y135.98100 Z48.40000 E0.40692 F2400.00000
G1 X150.31200 Y148.31200 Z48.40000 E0.40692 F2400.00000
G1 X137.98100 Y148.31200 Z48.40000 E0.40692 F2400.00000
G1 X137.98100 Y135.98100 Z48.40000 E0.40692 F2400.00000
G1 X140.69045 Y135.98100 Z48.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1566
G0 X137.98100 Y135.98100 Z48.80000 F20000.00000
G0 X118.01900 Y135.98100 Z48.80000 F20000.00000
G0 X118.01900 Y135.98100 Z48.60000 F20000.00000
G0 X118.01900 Y135.98100 Z48.40000 F20000.00000
; Layers: 1567
G0 X118.01900 Y135.98100 Z48.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.01900 Y148.31200 Z48.40000 E0.40692 F2400.00000
G1 X105.68800 Y148.31200 Z48.40000 E0.40692 F2400.00000
G1 X105.68800 Y135.98100 Z48.40000 E0.40692 F2400.00000
G1 X118.01900 Y135.98100 Z48.40000 E0.40692 F2400.00000
G1 X118.01900 Y138.69045 Z48.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1568
G0 X118.01900 Y135.98100 Z48.80000 F20000.00000
G0 X117.77600 Y115.77600 Z48.80000 F20000.00000
G0 X117.77600 Y115.77600 Z48.60000 F20000.00000
; Layers: 1569
G0 X117.77600 Y115.77600 Z48.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.44500 Y115.77600 Z48.60000 E0.40692 F2400.00000
G1 X105.44500 Y103.44500 Z48.60000 E0.40692 F2400.00000
G1 X117.77600 Y103.44500 Z48.60000 E0.40692 F2400.00000
G1 X117.77600 Y115.77600 Z48.60000 E0.40692 F2400.00000
G1 X115.06655 Y115.77600 Z48.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1570
G0 X117.77600 Y115.77600 Z49.00000 F20000.00000
G0 X138.22400 Y115.77600 Z49.00000 F20000.00000
G0 X138.22400 Y115.77600 Z48.80000 F20000.00000
G0 X138.22400 Y115.77600 Z48.60000 F20000.00000
; Layers: 1571
G0 X138.22400 Y115.77600 Z48.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.22400 Y103.44500 Z48.60000 E0.40692 F2400.00000
G1 X150.55499 Y103.44500 Z48.60000 E0.40692 F2400.00000
G1 X150.55499 Y115.77600 Z48.60000 E0.40692 F2400.00000
G1 X138.22400 Y115.77600 Z48.60000 E0.40692 F2400.00000
G1 X138.22400 Y113.06655 Z48.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1572
G0 X138.22400 Y115.77600 Z49.00000 F20000.00000
G0 X138.22400 Y136.22400 Z49.00000 F20000.00000
G0 X138.22400 Y136.22400 Z48.80000 F20000.00000
G0 X138.22400 Y136.22400 Z48.60000 F20000.00000
; Layers: 1573
G0 X138.22400 Y136.22400 Z48.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.55499 Y136.22400 Z48.60000 E0.40692 F2400.00000
G1 X150.55499 Y148.55499 Z48.60000 E0.40692 F2400.00000
G1 X138.22400 Y148.55499 Z48.60000 E0.40692 F2400.00000
G1 X138.22400 Y136.22400 Z48.60000 E0.40692 F2400.00000
G1 X140.93345 Y136.22400 Z48.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1574
G0 X138.22400 Y136.22400 Z49.00000 F20000.00000
G0 X117.77600 Y136.22400 Z49.00000 F20000.00000
G0 X117.77600 Y136.22400 Z48.80000 F20000.00000
G0 X117.77600 Y136.22400 Z48.60000 F20000.00000
; Layers: 1575
G0 X117.77600 Y136.22400 Z48.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.77600 Y148.55499 Z48.60000 E0.40692 F2400.00000
G1 X105.44500 Y148.55499 Z48.60000 E0.40692 F2400.00000
G1 X105.44500 Y136.22400 Z48.60000 E0.40692 F2400.00000
G1 X117.77600 Y136.22400 Z48.60000 E0.40692 F2400.00000
G1 X117.77600 Y138.93345 Z48.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1576
G0 X117.77600 Y136.22400 Z49.00000 F20000.00000
G0 X117.53300 Y115.53300 Z49.00000 F20000.00000
G0 X117.53300 Y115.53300 Z48.80000 F20000.00000
; Layers: 1577
G0 X117.53300 Y115.53300 Z48.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.20200 Y115.53300 Z48.80000 E0.40692 F2400.00000
G1 X105.20200 Y103.20200 Z48.80000 E0.40692 F2400.00000
G1 X117.53300 Y103.20200 Z48.80000 E0.40692 F2400.00000
G1 X117.53300 Y115.53300 Z48.80000 E0.40692 F2400.00000
G1 X114.82355 Y115.53300 Z48.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1578
G0 X117.53300 Y115.53300 Z49.20000 F20000.00000
G0 X138.46700 Y115.53300 Z49.20000 F20000.00000
G0 X138.46700 Y115.53300 Z49.00000 F20000.00000
G0 X138.46700 Y115.53300 Z48.80000 F20000.00000
; Layers: 1579
G0 X138.46700 Y115.53300 Z48.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.46700 Y103.20200 Z48.80000 E0.40692 F2400.00000
G1 X150.79800 Y103.20200 Z48.80000 E0.40692 F2400.00000
G1 X150.79800 Y115.53300 Z48.80000 E0.40692 F2400.00000
G1 X138.46700 Y115.53300 Z48.80000 E0.40692 F2400.00000
G1 X138.46700 Y112.82355 Z48.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1580
G0 X138.46700 Y115.53300 Z49.20000 F20000.00000
G0 X138.46700 Y136.46700 Z49.20000 F20000.00000
G0 X138.46700 Y136.46700 Z49.00000 F20000.00000
G0 X138.46700 Y136.46700 Z48.80000 F20000.00000
; Layers: 1581
G0 X138.46700 Y136.46700 Z48.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.79800 Y136.46700 Z48.80000 E0.40692 F2400.00000
G1 X150.79800 Y148.79800 Z48.80000 E0.40692 F2400.00000
G1 X138.46700 Y148.79800 Z48.80000 E0.40692 F2400.00000
G1 X138.46700 Y136.46700 Z48.80000 E0.40692 F2400.00000
G1 X141.17644 Y136.46700 Z48.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1582
G0 X138.46700 Y136.46700 Z49.20000 F20000.00000
G0 X117.53300 Y136.46700 Z49.20000 F20000.00000
G0 X117.53300 Y136.46700 Z49.00000 F20000.00000
G0 X117.53300 Y136.46700 Z48.80000 F20000.00000
; Layers: 1583
G0 X117.53300 Y136.46700 Z48.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.53300 Y148.79800 Z48.80000 E0.40692 F2400.00000
G1 X105.20200 Y148.79800 Z48.80000 E0.40692 F2400.00000
G1 X105.20200 Y136.46700 Z48.80000 E0.40692 F2400.00000
G1 X117.53300 Y136.46700 Z48.80000 E0.40692 F2400.00000
G1 X117.53300 Y139.17644 Z48.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1584
G0 X117.53300 Y136.46700 Z49.20000 F20000.00000
G0 X117.29000 Y115.29000 Z49.20000 F20000.00000
G0 X117.29000 Y115.29000 Z49.00000 F20000.00000
; Layers: 1585
G0 X117.29000 Y115.29000 Z49.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.95900 Y115.29000 Z49.00000 E0.40692 F2400.00000
G1 X104.95900 Y102.95900 Z49.00000 E0.40692 F2400.00000
G1 X117.29000 Y102.95900 Z49.00000 E0.40692 F2400.00000
G1 X117.29000 Y115.29000 Z49.00000 E0.40692 F2400.00000
G1 X114.58055 Y115.29000 Z49.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1586
G0 X117.29000 Y115.29000 Z49.40000 F20000.00000
G0 X138.71001 Y115.29000 Z49.40000 F20000.00000
G0 X138.71001 Y115.29000 Z49.20000 F20000.00000
G0 X138.71001 Y115.29000 Z49.00000 F20000.00000
; Layers: 1587
G0 X138.71001 Y115.29000 Z49.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.71001 Y102.95900 Z49.00000 E0.40692 F2400.00000
G1 X151.04100 Y102.95900 Z49.00000 E0.40692 F2400.00000
G1 X151.04100 Y115.29000 Z49.00000 E0.40692 F2400.00000
G1 X138.71001 Y115.29000 Z49.00000 E0.40692 F2400.00000
G1 X138.71001 Y112.58055 Z49.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1588
G0 X138.71001 Y115.29000 Z49.40000 F20000.00000
G0 X138.71001 Y136.71001 Z49.40000 F20000.00000
G0 X138.71001 Y136.71001 Z49.20000 F20000.00000
G0 X138.71001 Y136.71001 Z49.00000 F20000.00000
; Layers: 1589
G0 X138.71001 Y136.71001 Z49.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.04100 Y136.71001 Z49.00000 E0.40692 F2400.00000
G1 X151.04100 Y149.04100 Z49.00000 E0.40692 F2400.00000
G1 X138.71001 Y149.04100 Z49.00000 E0.40692 F2400.00000
G1 X138.71001 Y136.71001 Z49.00000 E0.40692 F2400.00000
G1 X141.41945 Y136.71001 Z49.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1590
G0 X138.71001 Y136.71001 Z49.40000 F20000.00000
G0 X117.29000 Y136.71001 Z49.40000 F20000.00000
G0 X117.29000 Y136.71001 Z49.20000 F20000.00000
G0 X117.29000 Y136.71001 Z49.00000 F20000.00000
; Layers: 1591
G0 X117.29000 Y136.71001 Z49.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.29000 Y149.04100 Z49.00000 E0.40692 F2400.00000
G1 X104.95900 Y149.04100 Z49.00000 E0.40692 F2400.00000
G1 X104.95900 Y136.71001 Z49.00000 E0.40692 F2400.00000
G1 X117.29000 Y136.71001 Z49.00000 E0.40692 F2400.00000
G1 X117.29000 Y139.41945 Z49.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1592
G0 X117.29000 Y136.71001 Z49.40000 F20000.00000
G0 X117.04700 Y115.04700 Z49.40000 F20000.00000
G0 X117.04700 Y115.04700 Z49.20000 F20000.00000
; Layers: 1593
G0 X117.04700 Y115.04700 Z49.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.71600 Y115.04700 Z49.20000 E0.40692 F2400.00000
G1 X104.71600 Y102.71600 Z49.20000 E0.40692 F2400.00000
G1 X117.04700 Y102.71600 Z49.20000 E0.40692 F2400.00000
G1 X117.04700 Y115.04700 Z49.20000 E0.40692 F2400.00000
G1 X114.33755 Y115.04700 Z49.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1594
G0 X117.04700 Y115.04700 Z49.60000 F20000.00000
G0 X138.95300 Y115.04700 Z49.60000 F20000.00000
G0 X138.95300 Y115.04700 Z49.40000 F20000.00000
G0 X138.95300 Y115.04700 Z49.20000 F20000.00000
; Layers: 1595
G0 X138.95300 Y115.04700 Z49.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.95300 Y102.71600 Z49.20000 E0.40692 F2400.00000
G1 X151.28400 Y102.71600 Z49.20000 E0.40692 F2400.00000
G1 X151.28400 Y115.04700 Z49.20000 E0.40692 F2400.00000
G1 X138.95300 Y115.04700 Z49.20000 E0.40692 F2400.00000
G1 X138.95300 Y112.33755 Z49.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1596
G0 X138.95300 Y115.04700 Z49.60000 F20000.00000
G0 X138.95300 Y136.95300 Z49.60000 F20000.00000
G0 X138.95300 Y136.95300 Z49.40000 F20000.00000
G0 X138.95300 Y136.95300 Z49.20000 F20000.00000
; Layers: 1597
G0 X138.95300 Y136.95300 Z49.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.28400 Y136.95300 Z49.20000 E0.40692 F2400.00000
G1 X151.28400 Y149.28400 Z49.20000 E0.40692 F2400.00000
G1 X138.95300 Y149.28400 Z49.20000 E0.40692 F2400.00000
G1 X138.95300 Y136.95300 Z49.20000 E0.40692 F2400.00000
G1 X141.66245 Y136.95300 Z49.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1598
G0 X138.95300 Y136.95300 Z49.60000 F20000.00000
G0 X117.04700 Y136.95300 Z49.60000 F20000.00000
G0 X117.04700 Y136.95300 Z49.40000 F20000.00000
G0 X117.04700 Y136.95300 Z49.20000 F20000.00000
; Layers: 1599
G0 X117.04700 Y136.95300 Z49.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.04700 Y149.28400 Z49.20000 E0.40692 F2400.00000
G1 X104.71600 Y149.28400 Z49.20000 E0.40692 F2400.00000
G1 X104.71600 Y136.95300 Z49.20000 E0.40692 F2400.00000
G1 X117.04700 Y136.95300 Z49.20000 E0.40692 F2400.00000
G1 X117.04700 Y139.66245 Z49.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1600
G0 X117.04700 Y136.95300 Z49.60000 F20000.00000
G0 X116.80400 Y114.80400 Z49.60000 F20000.00000
G0 X116.80400 Y114.80400 Z49.40000 F20000.00000
; Layers: 1601
G0 X116.80400 Y114.80400 Z49.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.47300 Y114.80400 Z49.40000 E0.40692 F2400.00000
G1 X104.47300 Y102.47300 Z49.40000 E0.40692 F2400.00000
G1 X116.80400 Y102.47300 Z49.40000 E0.40692 F2400.00000
G1 X116.80400 Y114.80400 Z49.40000 E0.40692 F2400.00000
G1 X114.09455 Y114.80400 Z49.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1602
G0 X116.80400 Y114.80400 Z49.80000 F20000.00000
G0 X139.19600 Y114.80400 Z49.80000 F20000.00000
G0 X139.19600 Y114.80400 Z49.60000 F20000.00000
G0 X139.19600 Y114.80400 Z49.40000 F20000.00000
; Layers: 1603
G0 X139.19600 Y114.80400 Z49.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.19600 Y102.47300 Z49.40000 E0.40692 F2400.00000
G1 X151.52699 Y102.47300 Z49.40000 E0.40692 F2400.00000
G1 X151.52699 Y114.80400 Z49.40000 E0.40692 F2400.00000
G1 X139.19600 Y114.80400 Z49.40000 E0.40692 F2400.00000
G1 X139.19600 Y112.09455 Z49.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1604
G0 X139.19600 Y114.80400 Z49.80000 F20000.00000
G0 X139.19600 Y137.19600 Z49.80000 F20000.00000
G0 X139.19600 Y137.19600 Z49.60000 F20000.00000
G0 X139.19600 Y137.19600 Z49.40000 F20000.00000
; Layers: 1605
G0 X139.19600 Y137.19600 Z49.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.52699 Y137.19600 Z49.40000 E0.40692 F2400.00000
G1 X151.52699 Y149.52699 Z49.40000 E0.40692 F2400.00000
G1 X139.19600 Y149.52699 Z49.40000 E0.40692 F2400.00000
G1 X139.19600 Y137.19600 Z49.40000 E0.40692 F2400.00000
G1 X141.90545 Y137.19600 Z49.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1606
G0 X139.19600 Y137.19600 Z49.80000 F20000.00000
G0 X116.80400 Y137.19600 Z49.80000 F20000.00000
G0 X116.80400 Y137.19600 Z49.60000 F20000.00000
G0 X116.80400 Y137.19600 Z49.40000 F20000.00000
; Layers: 1607
G0 X116.80400 Y137.19600 Z49.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.80400 Y149.52699 Z49.40000 E0.40692 F2400.00000
G1 X104.47300 Y149.52699 Z49.40000 E0.40692 F2400.00000
G1 X104.47300 Y137.19600 Z49.40000 E0.40692 F2400.00000
G1 X116.80400 Y137.19600 Z49.40000 E0.40692 F2400.00000
G1 X116.80400 Y139.90545 Z49.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1608
G0 X116.80400 Y137.19600 Z49.80000 F20000.00000
G0 X116.56100 Y114.56100 Z49.80000 F20000.00000
G0 X116.56100 Y114.56100 Z49.60000 F20000.00000
; Layers: 1609
G0 X116.56100 Y114.56100 Z49.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.23000 Y114.56100 Z49.60000 E0.40692 F2400.00000
G1 X104.23000 Y102.23000 Z49.60000 E0.40692 F2400.00000
G1 X116.56100 Y102.23000 Z49.60000 E0.40692 F2400.00000
G1 X116.56100 Y114.56100 Z49.60000 E0.40692 F2400.00000
G1 X113.85155 Y114.56100 Z49.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1610
G0 X116.56100 Y114.56100 Z50.00000 F20000.00000
G0 X139.43900 Y114.56100 Z50.00000 F20000.00000
G0 X139.43900 Y114.56100 Z49.80000 F20000.00000
G0 X139.43900 Y114.56100 Z49.60000 F20000.00000
; Layers: 1611
G0 X139.43900 Y114.56100 Z49.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.43900 Y102.23000 Z49.60000 E0.40692 F2400.00000
G1 X151.77000 Y102.23000 Z49.60000 E0.40692 F2400.00000
G1 X151.77000 Y114.56100 Z49.60000 E0.40692 F2400.00000
G1 X139.43900 Y114.56100 Z49.60000 E0.40692 F2400.00000
G1 X139.43900 Y111.85155 Z49.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1612
G0 X139.43900 Y114.56100 Z50.00000 F20000.00000
G0 X139.43900 Y137.43900 Z50.00000 F20000.00000
G0 X139.43900 Y137.43900 Z49.80000 F20000.00000
G0 X139.43900 Y137.43900 Z49.60000 F20000.00000
; Layers: 1613
G0 X139.43900 Y137.43900 Z49.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.77000 Y137.43900 Z49.60000 E0.40692 F2400.00000
G1 X151.77000 Y149.77000 Z49.60000 E0.40692 F2400.00000
G1 X139.43900 Y149.77000 Z49.60000 E0.40692 F2400.00000
G1 X139.43900 Y137.43900 Z49.60000 E0.40692 F2400.00000
G1 X142.14844 Y137.43900 Z49.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1614
G0 X139.43900 Y137.43900 Z50.00000 F20000.00000
G0 X116.56100 Y137.43900 Z50.00000 F20000.00000
G0 X116.56100 Y137.43900 Z49.80000 F20000.00000
G0 X116.56100 Y137.43900 Z49.60000 F20000.00000
; Layers: 1615
G0 X116.56100 Y137.43900 Z49.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.56100 Y149.77000 Z49.60000 E0.40692 F2400.00000
G1 X104.23000 Y149.77000 Z49.60000 E0.40692 F2400.00000
G1 X104.23000 Y137.43900 Z49.60000 E0.40692 F2400.00000
G1 X116.56100 Y137.43900 Z49.60000 E0.40692 F2400.00000
G1 X116.56100 Y140.14844 Z49.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1616
G0 X116.56100 Y137.43900 Z50.00000 F20000.00000
G0 X116.31800 Y114.31800 Z50.00000 F20000.00000
G0 X116.31800 Y114.31800 Z49.80000 F20000.00000
; Layers: 1617
G0 X116.31800 Y114.31800 Z49.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.98700 Y114.31800 Z49.80000 E0.40692 F2400.00000
G1 X103.98700 Y101.98700 Z49.80000 E0.40692 F2400.00000
G1 X116.31800 Y101.98700 Z49.80000 E0.40692 F2400.00000
G1 X116.31800 Y114.31800 Z49.80000 E0.40692 F2400.00000
G1 X113.60855 Y114.31800 Z49.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1618
G0 X116.31800 Y114.31800 Z50.20000 F20000.00000
G0 X139.68201 Y114.31800 Z50.20000 F20000.00000
G0 X139.68201 Y114.31800 Z50.00000 F20000.00000
G0 X139.68201 Y114.31800 Z49.80000 F20000.00000
; Layers: 1619
G0 X139.68201 Y114.31800 Z49.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.68201 Y101.98700 Z49.80000 E0.40692 F2400.00000
G1 X152.01300 Y101.98700 Z49.80000 E0.40692 F2400.00000
G1 X152.01300 Y114.31800 Z49.80000 E0.40692 F2400.00000
G1 X139.68201 Y114.31800 Z49.80000 E0.40692 F2400.00000
G1 X139.68201 Y111.60855 Z49.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1620
G0 X139.68201 Y114.31800 Z50.20000 F20000.00000
G0 X139.68201 Y137.68201 Z50.20000 F20000.00000
G0 X139.68201 Y137.68201 Z50.00000 F20000.00000
G0 X139.68201 Y137.68201 Z49.80000 F20000.00000
; Layers: 1621
G0 X139.68201 Y137.68201 Z49.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.01300 Y137.68201 Z49.80000 E0.40692 F2400.00000
G1 X152.01300 Y150.01300 Z49.80000 E0.40692 F2400.00000
G1 X139.68201 Y150.01300 Z49.80000 E0.40692 F2400.00000
G1 X139.68201 Y137.68201 Z49.80000 E0.40692 F2400.00000
G1 X142.39145 Y137.68201 Z49.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1622
G0 X139.68201 Y137.68201 Z50.20000 F20000.00000
G0 X116.31800 Y137.68201 Z50.20000 F20000.00000
G0 X116.31800 Y137.68201 Z50.00000 F20000.00000
G0 X116.31800 Y137.68201 Z49.80000 F20000.00000
; Layers: 1623
G0 X116.31800 Y137.68201 Z49.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.31800 Y150.01300 Z49.80000 E0.40692 F2400.00000
G1 X103.98700 Y150.01300 Z49.80000 E0.40692 F2400.00000
G1 X103.98700 Y137.68201 Z49.80000 E0.40692 F2400.00000
G1 X116.31800 Y137.68201 Z49.80000 E0.40692 F2400.00000
G1 X116.31800 Y140.39145 Z49.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1624
G0 X116.31800 Y137.68201 Z50.20000 F20000.00000
G0 X116.07500 Y114.07500 Z50.20000 F20000.00000
G0 X116.07500 Y114.07500 Z50.00000 F20000.00000
; Layers: 1625
G0 X116.07500 Y114.07500 Z50.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.74400 Y114.07500 Z50.00000 E0.40692 F2400.00000
G1 X103.74400 Y101.74400 Z50.00000 E0.40692 F2400.00000
G1 X116.07500 Y101.74400 Z50.00000 E0.40692 F2400.00000
G1 X116.07500 Y114.07500 Z50.00000 E0.40692 F2400.00000
G1 X113.36555 Y114.07500 Z50.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1626
G0 X116.07500 Y114.07500 Z50.40000 F20000.00000
G0 X139.92500 Y114.07500 Z50.40000 F20000.00000
G0 X139.92500 Y114.07500 Z50.20000 F20000.00000
G0 X139.92500 Y114.07500 Z50.00000 F20000.00000
; Layers: 1627
G0 X139.92500 Y114.07500 Z50.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.92500 Y101.74400 Z50.00000 E0.40692 F2400.00000
G1 X152.25600 Y101.74400 Z50.00000 E0.40692 F2400.00000
G1 X152.25600 Y114.07500 Z50.00000 E0.40692 F2400.00000
G1 X139.92500 Y114.07500 Z50.00000 E0.40692 F2400.00000
G1 X139.92500 Y111.36555 Z50.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1628
G0 X139.92500 Y114.07500 Z50.40000 F20000.00000
G0 X139.92500 Y137.92500 Z50.40000 F20000.00000
G0 X139.92500 Y137.92500 Z50.20000 F20000.00000
G0 X139.92500 Y137.92500 Z50.00000 F20000.00000
; Layers: 1629
G0 X139.92500 Y137.92500 Z50.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.25600 Y137.92500 Z50.00000 E0.40692 F2400.00000
G1 X152.25600 Y150.25600 Z50.00000 E0.40692 F2400.00000
G1 X139.92500 Y150.25600 Z50.00000 E0.40692 F2400.00000
G1 X139.92500 Y137.92500 Z50.00000 E0.40692 F2400.00000
G1 X142.63445 Y137.92500 Z50.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1630
G0 X139.92500 Y137.92500 Z50.40000 F20000.00000
G0 X116.07500 Y137.92500 Z50.40000 F20000.00000
G0 X116.07500 Y137.92500 Z50.20000 F20000.00000
G0 X116.07500 Y137.92500 Z50.00000 F20000.00000
; Layers: 1631
G0 X116.07500 Y137.92500 Z50.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.07500 Y150.25600 Z50.00000 E0.40692 F2400.00000
G1 X103.74400 Y150.25600 Z50.00000 E0.40692 F2400.00000
G1 X103.74400 Y137.92500 Z50.00000 E0.40692 F2400.00000
G1 X116.07500 Y137.92500 Z50.00000 E0.40692 F2400.00000
G1 X116.07500 Y140.63445 Z50.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1632
G0 X116.07500 Y137.92500 Z50.40000 F20000.00000
G0 X115.83200 Y113.83200 Z50.40000 F20000.00000
G0 X115.83200 Y113.83200 Z50.20000 F20000.00000
; Layers: 1633
G0 X115.83200 Y113.83200 Z50.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.50100 Y113.83200 Z50.20000 E0.40692 F2400.00000
G1 X103.50100 Y101.50100 Z50.20000 E0.40692 F2400.00000
G1 X115.83200 Y101.50100 Z50.20000 E0.40692 F2400.00000
G1 X115.83200 Y113.83200 Z50.20000 E0.40692 F2400.00000
G1 X113.12255 Y113.83200 Z50.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1634
G0 X115.83200 Y113.83200 Z50.60000 F20000.00000
G0 X140.16800 Y113.83200 Z50.60000 F20000.00000
G0 X140.16800 Y113.83200 Z50.40000 F20000.00000
G0 X140.16800 Y113.83200 Z50.20000 F20000.00000
; Layers: 1635
G0 X140.16800 Y113.83200 Z50.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.16800 Y101.50100 Z50.20000 E0.40692 F2400.00000
G1 X152.49899 Y101.50100 Z50.20000 E0.40692 F2400.00000
G1 X152.49899 Y113.83200 Z50.20000 E0.40692 F2400.00000
G1 X140.16800 Y113.83200 Z50.20000 E0.40692 F2400.00000
G1 X140.16800 Y111.12255 Z50.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1636
G0 X140.16800 Y113.83200 Z50.60000 F20000.00000
G0 X140.16800 Y138.16800 Z50.60000 F20000.00000
G0 X140.16800 Y138.16800 Z50.40000 F20000.00000
G0 X140.16800 Y138.16800 Z50.20000 F20000.00000
; Layers: 1637
G0 X140.16800 Y138.16800 Z50.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.49899 Y138.16800 Z50.20000 E0.40692 F2400.00000
G1 X152.49899 Y150.49899 Z50.20000 E0.40692 F2400.00000
G1 X140.16800 Y150.49899 Z50.20000 E0.40692 F2400.00000
G1 X140.16800 Y138.16800 Z50.20000 E0.40692 F2400.00000
G1 X142.87745 Y138.16800 Z50.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1638
G0 X140.16800 Y138.16800 Z50.60000 F20000.00000
G0 X115.83200 Y138.16800 Z50.60000 F20000.00000
G0 X115.83200 Y138.16800 Z50.40000 F20000.00000
G0 X115.83200 Y138.16800 Z50.20000 F20000.00000
; Layers: 1639
G0 X115.83200 Y138.16800 Z50.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.83200 Y150.49899 Z50.20000 E0.40692 F2400.00000
G1 X103.50100 Y150.49899 Z50.20000 E0.40692 F2400.00000
G1 X103.50100 Y138.16800 Z50.20000 E0.40692 F2400.00000
G1 X115.83200 Y138.16800 Z50.20000 E0.40692 F2400.00000
G1 X115.83200 Y140.87745 Z50.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1640
G0 X115.83200 Y138.16800 Z50.60000 F20000.00000
G0 X115.58900 Y113.58900 Z50.60000 F20000.00000
G0 X115.58900 Y113.58900 Z50.40000 F20000.00000
; Layers: 1641
G0 X115.58900 Y113.58900 Z50.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.25800 Y113.58900 Z50.40000 E0.40692 F2400.00000
G1 X103.25800 Y101.25800 Z50.40000 E0.40692 F2400.00000
G1 X115.58900 Y101.25800 Z50.40000 E0.40692 F2400.00000
G1 X115.58900 Y113.58900 Z50.40000 E0.40692 F2400.00000
G1 X112.87955 Y113.58900 Z50.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1642
G0 X115.58900 Y113.58900 Z50.80000 F20000.00000
G0 X140.41100 Y113.58900 Z50.80000 F20000.00000
G0 X140.41100 Y113.58900 Z50.60000 F20000.00000
G0 X140.41100 Y113.58900 Z50.40000 F20000.00000
; Layers: 1643
G0 X140.41100 Y113.58900 Z50.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.41100 Y101.25800 Z50.40000 E0.40692 F2400.00000
G1 X152.74200 Y101.25800 Z50.40000 E0.40692 F2400.00000
G1 X152.74200 Y113.58900 Z50.40000 E0.40692 F2400.00000
G1 X140.41100 Y113.58900 Z50.40000 E0.40692 F2400.00000
G1 X140.41100 Y110.87955 Z50.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1644
G0 X140.41100 Y113.58900 Z50.80000 F20000.00000
G0 X140.41100 Y138.41100 Z50.80000 F20000.00000
G0 X140.41100 Y138.41100 Z50.60000 F20000.00000
G0 X140.41100 Y138.41100 Z50.40000 F20000.00000
; Layers: 1645
G0 X140.41100 Y138.41100 Z50.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.74200 Y138.41100 Z50.40000 E0.40692 F2400.00000
G1 X152.74200 Y150.74200 Z50.40000 E0.40692 F2400.00000
G1 X140.41100 Y150.74200 Z50.40000 E0.40692 F2400.00000
G1 X140.41100 Y138.41100 Z50.40000 E0.40692 F2400.00000
G1 X143.12044 Y138.41100 Z50.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1646
G0 X140.41100 Y138.41100 Z50.80000 F20000.00000
G0 X115.58900 Y138.41100 Z50.80000 F20000.00000
G0 X115.58900 Y138.41100 Z50.60000 F20000.00000
G0 X115.58900 Y138.41100 Z50.40000 F20000.00000
; Layers: 1647
G0 X115.58900 Y138.41100 Z50.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.58900 Y150.74200 Z50.40000 E0.40692 F2400.00000
G1 X103.25800 Y150.74200 Z50.40000 E0.40692 F2400.00000
G1 X103.25800 Y138.41100 Z50.40000 E0.40692 F2400.00000
G1 X115.58900 Y138.41100 Z50.40000 E0.40692 F2400.00000
G1 X115.58900 Y141.12044 Z50.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1648
G0 X115.58900 Y138.41100 Z50.80000 F20000.00000
G0 X115.34600 Y113.34600 Z50.80000 F20000.00000
G0 X115.34600 Y113.34600 Z50.60000 F20000.00000
; Layers: 1649
G0 X115.34600 Y113.34600 Z50.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.01500 Y113.34600 Z50.60000 E0.40692 F2400.00000
G1 X103.01500 Y101.01500 Z50.60000 E0.40692 F2400.00000
G1 X115.34600 Y101.01500 Z50.60000 E0.40692 F2400.00000
G1 X115.34600 Y113.34600 Z50.60000 E0.40692 F2400.00000
G1 X112.63655 Y113.34600 Z50.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1650
G0 X115.34600 Y113.34600 Z51.00000 F20000.00000
G0 X140.65401 Y113.34600 Z51.00000 F20000.00000
G0 X140.65401 Y113.34600 Z50.80000 F20000.00000
G0 X140.65401 Y113.34600 Z50.60000 F20000.00000
; Layers: 1651
G0 X140.65401 Y113.34600 Z50.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.65401 Y101.01500 Z50.60000 E0.40692 F2400.00000
G1 X152.98500 Y101.01500 Z50.60000 E0.40692 F2400.00000
G1 X152.98500 Y113.34600 Z50.60000 E0.40692 F2400.00000
G1 X140.65401 Y113.34600 Z50.60000 E0.40692 F2400.00000
G1 X140.65401 Y110.63655 Z50.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1652
G0 X140.65401 Y113.34600 Z51.00000 F20000.00000
G0 X140.65401 Y138.65401 Z51.00000 F20000.00000
G0 X140.65401 Y138.65401 Z50.80000 F20000.00000
G0 X140.65401 Y138.65401 Z50.60000 F20000.00000
; Layers: 1653
G0 X140.65401 Y138.65401 Z50.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.98500 Y138.65401 Z50.60000 E0.40692 F2400.00000
G1 X152.98500 Y150.98500 Z50.60000 E0.40692 F2400.00000
G1 X140.65401 Y150.98500 Z50.60000 E0.40692 F2400.00000
G1 X140.65401 Y138.65401 Z50.60000 E0.40692 F2400.00000
G1 X143.36345 Y138.65401 Z50.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1654
G0 X140.65401 Y138.65401 Z51.00000 F20000.00000
G0 X115.34600 Y138.65401 Z51.00000 F20000.00000
G0 X115.34600 Y138.65401 Z50.80000 F20000.00000
G0 X115.34600 Y138.65401 Z50.60000 F20000.00000
; Layers: 1655
G0 X115.34600 Y138.65401 Z50.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.34600 Y150.98500 Z50.60000 E0.40692 F2400.00000
G1 X103.01500 Y150.98500 Z50.60000 E0.40692 F2400.00000
G1 X103.01500 Y138.65401 Z50.60000 E0.40692 F2400.00000
G1 X115.34600 Y138.65401 Z50.60000 E0.40692 F2400.00000
G1 X115.34600 Y141.36345 Z50.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1656
G0 X115.34600 Y138.65401 Z51.00000 F20000.00000
G0 X115.10300 Y113.10300 Z51.00000 F20000.00000
G0 X115.10300 Y113.10300 Z50.80000 F20000.00000
; Layers: 1657
G0 X115.10300 Y113.10300 Z50.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.77200 Y113.10300 Z50.80000 E0.40692 F2400.00000
G1 X102.77200 Y100.77200 Z50.80000 E0.40692 F2400.00000
G1 X115.10300 Y100.77200 Z50.80000 E0.40692 F2400.00000
G1 X115.10300 Y113.10300 Z50.80000 E0.40692 F2400.00000
G1 X112.39355 Y113.10300 Z50.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1658
G0 X115.10300 Y113.10300 Z51.20000 F20000.00000
G0 X140.89700 Y113.10300 Z51.20000 F20000.00000
G0 X140.89700 Y113.10300 Z51.00000 F20000.00000
G0 X140.89700 Y113.10300 Z50.80000 F20000.00000
; Layers: 1659
G0 X140.89700 Y113.10300 Z50.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.89700 Y100.77200 Z50.80000 E0.40692 F2400.00000
G1 X153.22800 Y100.77200 Z50.80000 E0.40692 F2400.00000
G1 X153.22800 Y113.10300 Z50.80000 E0.40692 F2400.00000
G1 X140.89700 Y113.10300 Z50.80000 E0.40692 F2400.00000
G1 X140.89700 Y110.39355 Z50.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1660
G0 X140.89700 Y113.10300 Z51.20000 F20000.00000
G0 X140.89700 Y138.89700 Z51.20000 F20000.00000
G0 X140.89700 Y138.89700 Z51.00000 F20000.00000
G0 X140.89700 Y138.89700 Z50.80000 F20000.00000
; Layers: 1661
G0 X140.89700 Y138.89700 Z50.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.22800 Y138.89700 Z50.80000 E0.40692 F2400.00000
G1 X153.22800 Y151.22800 Z50.80000 E0.40692 F2400.00000
G1 X140.89700 Y151.22800 Z50.80000 E0.40692 F2400.00000
G1 X140.89700 Y138.89700 Z50.80000 E0.40692 F2400.00000
G1 X143.60645 Y138.89700 Z50.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1662
G0 X140.89700 Y138.89700 Z51.20000 F20000.00000
G0 X115.10300 Y138.89700 Z51.20000 F20000.00000
G0 X115.10300 Y138.89700 Z51.00000 F20000.00000
G0 X115.10300 Y138.89700 Z50.80000 F20000.00000
; Layers: 1663
G0 X115.10300 Y138.89700 Z50.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.10300 Y151.22800 Z50.80000 E0.40692 F2400.00000
G1 X102.77200 Y151.22800 Z50.80000 E0.40692 F2400.00000
G1 X102.77200 Y138.89700 Z50.80000 E0.40692 F2400.00000
G1 X115.10300 Y138.89700 Z50.80000 E0.40692 F2400.00000
G1 X115.10300 Y141.60645 Z50.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1664
G0 X115.10300 Y138.89700 Z51.20000 F20000.00000
G0 X114.86000 Y112.86000 Z51.20000 F20000.00000
G0 X114.86000 Y112.86000 Z51.00000 F20000.00000
; Layers: 1665
G0 X114.86000 Y112.86000 Z51.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.52900 Y112.86000 Z51.00000 E0.40692 F2400.00000
G1 X102.52900 Y100.52900 Z51.00000 E0.40692 F2400.00000
G1 X114.86000 Y100.52900 Z51.00000 E0.40692 F2400.00000
G1 X114.86000 Y112.86000 Z51.00000 E0.40692 F2400.00000
G1 X112.15055 Y112.86000 Z51.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1666
G0 X114.86000 Y112.86000 Z51.40000 F20000.00000
G0 X141.14000 Y112.86000 Z51.40000 F20000.00000
G0 X141.14000 Y112.86000 Z51.20000 F20000.00000
G0 X141.14000 Y112.86000 Z51.00000 F20000.00000
; Layers: 1667
G0 X141.14000 Y112.86000 Z51.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.14000 Y100.52900 Z51.00000 E0.40692 F2400.00000
G1 X153.47099 Y100.52900 Z51.00000 E0.40692 F2400.00000
G1 X153.47099 Y112.86000 Z51.00000 E0.40692 F2400.00000
G1 X141.14000 Y112.86000 Z51.00000 E0.40692 F2400.00000
G1 X141.14000 Y110.15055 Z51.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1668
G0 X141.14000 Y112.86000 Z51.40000 F20000.00000
G0 X141.14000 Y139.14000 Z51.40000 F20000.00000
G0 X141.14000 Y139.14000 Z51.20000 F20000.00000
G0 X141.14000 Y139.14000 Z51.00000 F20000.00000
; Layers: 1669
G0 X141.14000 Y139.14000 Z51.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.47099 Y139.14000 Z51.00000 E0.40692 F2400.00000
G1 X153.47099 Y151.47099 Z51.00000 E0.40692 F2400.00000
G1 X141.14000 Y151.47099 Z51.00000 E0.40692 F2400.00000
G1 X141.14000 Y139.14000 Z51.00000 E0.40692 F2400.00000
G1 X143.84945 Y139.14000 Z51.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1670
G0 X141.14000 Y139.14000 Z51.40000 F20000.00000
G0 X114.86000 Y139.14000 Z51.40000 F20000.00000
G0 X114.86000 Y139.14000 Z51.20000 F20000.00000
G0 X114.86000 Y139.14000 Z51.00000 F20000.00000
; Layers: 1671
G0 X114.86000 Y139.14000 Z51.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.86000 Y151.47099 Z51.00000 E0.40692 F2400.00000
G1 X102.52900 Y151.47099 Z51.00000 E0.40692 F2400.00000
G1 X102.52900 Y139.14000 Z51.00000 E0.40692 F2400.00000
G1 X114.86000 Y139.14000 Z51.00000 E0.40692 F2400.00000
G1 X114.86000 Y141.84945 Z51.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1672
G0 X114.86000 Y139.14000 Z51.40000 F20000.00000
G0 X114.61700 Y112.61700 Z51.40000 F20000.00000
G0 X114.61700 Y112.61700 Z51.20000 F20000.00000
; Layers: 1673
G0 X114.61700 Y112.61700 Z51.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.28600 Y112.61700 Z51.20000 E0.40692 F2400.00000
G1 X102.28600 Y100.28600 Z51.20000 E0.40692 F2400.00000
G1 X114.61700 Y100.28600 Z51.20000 E0.40692 F2400.00000
G1 X114.61700 Y112.61700 Z51.20000 E0.40692 F2400.00000
G1 X111.90755 Y112.61700 Z51.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1674
G0 X114.61700 Y112.61700 Z51.60000 F20000.00000
G0 X141.38300 Y112.61700 Z51.60000 F20000.00000
G0 X141.38300 Y112.61700 Z51.40000 F20000.00000
G0 X141.38300 Y112.61700 Z51.20000 F20000.00000
; Layers: 1675
G0 X141.38300 Y112.61700 Z51.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.38300 Y100.28600 Z51.20000 E0.40692 F2400.00000
G1 X153.71400 Y100.28600 Z51.20000 E0.40692 F2400.00000
G1 X153.71400 Y112.61700 Z51.20000 E0.40692 F2400.00000
G1 X141.38300 Y112.61700 Z51.20000 E0.40692 F2400.00000
G1 X141.38300 Y109.90755 Z51.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1676
G0 X141.38300 Y112.61700 Z51.60000 F20000.00000
G0 X141.38300 Y139.38300 Z51.60000 F20000.00000
G0 X141.38300 Y139.38300 Z51.40000 F20000.00000
G0 X141.38300 Y139.38300 Z51.20000 F20000.00000
; Layers: 1677
G0 X141.38300 Y139.38300 Z51.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.71400 Y139.38300 Z51.20000 E0.40692 F2400.00000
G1 X153.71400 Y151.71400 Z51.20000 E0.40692 F2400.00000
G1 X141.38300 Y151.71400 Z51.20000 E0.40692 F2400.00000
G1 X141.38300 Y139.38300 Z51.20000 E0.40692 F2400.00000
G1 X144.09244 Y139.38300 Z51.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1678
G0 X141.38300 Y139.38300 Z51.60000 F20000.00000
G0 X114.61700 Y139.38300 Z51.60000 F20000.00000
G0 X114.61700 Y139.38300 Z51.40000 F20000.00000
G0 X114.61700 Y139.38300 Z51.20000 F20000.00000
; Layers: 1679
G0 X114.61700 Y139.38300 Z51.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.61700 Y151.71400 Z51.20000 E0.40692 F2400.00000
G1 X102.28600 Y151.71400 Z51.20000 E0.40692 F2400.00000
G1 X102.28600 Y139.38300 Z51.20000 E0.40692 F2400.00000
G1 X114.61700 Y139.38300 Z51.20000 E0.40692 F2400.00000
G1 X114.61700 Y142.09244 Z51.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1680
G0 X114.61700 Y139.38300 Z51.60000 F20000.00000
G0 X114.37400 Y112.37400 Z51.60000 F20000.00000
G0 X114.37400 Y112.37400 Z51.40000 F20000.00000
; Layers: 1681
G0 X114.37400 Y112.37400 Z51.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.04300 Y112.37400 Z51.40000 E0.40692 F2400.00000
G1 X102.04300 Y100.04300 Z51.40000 E0.40692 F2400.00000
G1 X114.37400 Y100.04300 Z51.40000 E0.40692 F2400.00000
G1 X114.37400 Y112.37400 Z51.40000 E0.40692 F2400.00000
G1 X111.66455 Y112.37400 Z51.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1682
G0 X114.37400 Y112.37400 Z51.80000 F20000.00000
G0 X141.62601 Y112.37400 Z51.80000 F20000.00000
G0 X141.62601 Y112.37400 Z51.60000 F20000.00000
G0 X141.62601 Y112.37400 Z51.40000 F20000.00000
; Layers: 1683
G0 X141.62601 Y112.37400 Z51.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.62601 Y100.04300 Z51.40000 E0.40692 F2400.00000
G1 X153.95700 Y100.04300 Z51.40000 E0.40692 F2400.00000
G1 X153.95700 Y112.37400 Z51.40000 E0.40692 F2400.00000
G1 X141.62601 Y112.37400 Z51.40000 E0.40692 F2400.00000
G1 X141.62601 Y109.66455 Z51.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1684
G0 X141.62601 Y112.37400 Z51.80000 F20000.00000
G0 X141.62601 Y139.62601 Z51.80000 F20000.00000
G0 X141.62601 Y139.62601 Z51.60000 F20000.00000
G0 X141.62601 Y139.62601 Z51.40000 F20000.00000
; Layers: 1685
G0 X141.62601 Y139.62601 Z51.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.95700 Y139.62601 Z51.40000 E0.40692 F2400.00000
G1 X153.95700 Y151.95700 Z51.40000 E0.40692 F2400.00000
G1 X141.62601 Y151.95700 Z51.40000 E0.40692 F2400.00000
G1 X141.62601 Y139.62601 Z51.40000 E0.40692 F2400.00000
G1 X144.33545 Y139.62601 Z51.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1686
G0 X141.62601 Y139.62601 Z51.80000 F20000.00000
G0 X114.37400 Y139.62601 Z51.80000 F20000.00000
G0 X114.37400 Y139.62601 Z51.60000 F20000.00000
G0 X114.37400 Y139.62601 Z51.40000 F20000.00000
; Layers: 1687
G0 X114.37400 Y139.62601 Z51.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.37400 Y151.95700 Z51.40000 E0.40692 F2400.00000
G1 X102.04300 Y151.95700 Z51.40000 E0.40692 F2400.00000
G1 X102.04300 Y139.62601 Z51.40000 E0.40692 F2400.00000
G1 X114.37400 Y139.62601 Z51.40000 E0.40692 F2400.00000
G1 X114.37400 Y142.33545 Z51.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1688
G0 X114.37400 Y139.62601 Z51.80000 F20000.00000
G0 X114.13100 Y112.13100 Z51.80000 F20000.00000
G0 X114.13100 Y112.13100 Z51.60000 F20000.00000
; Layers: 1689
G0 X114.13100 Y112.13100 Z51.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.80000 Y112.13100 Z51.60000 E0.40692 F2400.00000
G1 X101.80000 Y99.80000 Z51.60000 E0.40692 F2400.00000
G1 X114.13100 Y99.80000 Z51.60000 E0.40692 F2400.00000
G1 X114.13100 Y112.13100 Z51.60000 E0.40692 F2400.00000
G1 X111.42155 Y112.13100 Z51.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1690
G0 X114.13100 Y112.13100 Z52.00000 F20000.00000
G0 X141.86900 Y112.13100 Z52.00000 F20000.00000
G0 X141.86900 Y112.13100 Z51.80000 F20000.00000
G0 X141.86900 Y112.13100 Z51.60000 F20000.00000
; Layers: 1691
G0 X141.86900 Y112.13100 Z51.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.86900 Y99.80000 Z51.60000 E0.40692 F2400.00000
G1 X154.20000 Y99.80000 Z51.60000 E0.40692 F2400.00000
G1 X154.20000 Y112.13100 Z51.60000 E0.40692 F2400.00000
G1 X141.86900 Y112.13100 Z51.60000 E0.40692 F2400.00000
G1 X141.86900 Y109.42155 Z51.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1692
G0 X141.86900 Y112.13100 Z52.00000 F20000.00000
G0 X141.86900 Y139.86900 Z52.00000 F20000.00000
G0 X141.86900 Y139.86900 Z51.80000 F20000.00000
G0 X141.86900 Y139.86900 Z51.60000 F20000.00000
; Layers: 1693
G0 X141.86900 Y139.86900 Z51.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.20000 Y139.86900 Z51.60000 E0.40692 F2400.00000
G1 X154.20000 Y152.20000 Z51.60000 E0.40692 F2400.00000
G1 X141.86900 Y152.20000 Z51.60000 E0.40692 F2400.00000
G1 X141.86900 Y139.86900 Z51.60000 E0.40692 F2400.00000
G1 X144.57845 Y139.86900 Z51.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1694
G0 X141.86900 Y139.86900 Z52.00000 F20000.00000
G0 X114.13100 Y139.86900 Z52.00000 F20000.00000
G0 X114.13100 Y139.86900 Z51.80000 F20000.00000
G0 X114.13100 Y139.86900 Z51.60000 F20000.00000
; Layers: 1695
G0 X114.13100 Y139.86900 Z51.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.13100 Y152.20000 Z51.60000 E0.40692 F2400.00000
G1 X101.80000 Y152.20000 Z51.60000 E0.40692 F2400.00000
G1 X101.80000 Y139.86900 Z51.60000 E0.40692 F2400.00000
G1 X114.13100 Y139.86900 Z51.60000 E0.40692 F2400.00000
G1 X114.13100 Y142.57845 Z51.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1696
G0 X114.13100 Y139.86900 Z52.00000 F20000.00000
G0 X113.88800 Y111.88800 Z52.00000 F20000.00000
G0 X113.88800 Y111.88800 Z51.80000 F20000.00000
; Layers: 1697
G0 X113.88800 Y111.88800 Z51.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.55700 Y111.88800 Z51.80000 E0.40692 F2400.00000
G1 X101.55700 Y99.55700 Z51.80000 E0.40692 F2400.00000
G1 X113.88800 Y99.55700 Z51.80000 E0.40692 F2400.00000
G1 X113.88800 Y111.88800 Z51.80000 E0.40692 F2400.00000
G1 X111.17855 Y111.88800 Z51.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1698
G0 X113.88800 Y111.88800 Z52.20000 F20000.00000
G0 X142.11200 Y111.88800 Z52.20000 F20000.00000
G0 X142.11200 Y111.88800 Z52.00000 F20000.00000
G0 X142.11200 Y111.88800 Z51.80000 F20000.00000
; Layers: 1699
G0 X142.11200 Y111.88800 Z51.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.11200 Y99.55700 Z51.80000 E0.40692 F2400.00000
G1 X154.44299 Y99.55700 Z51.80000 E0.40692 F2400.00000
G1 X154.44299 Y111.88800 Z51.80000 E0.40692 F2400.00000
G1 X142.11200 Y111.88800 Z51.80000 E0.40692 F2400.00000
G1 X142.11200 Y109.17855 Z51.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1700
G0 X142.11200 Y111.88800 Z52.20000 F20000.00000
G0 X142.11200 Y140.11200 Z52.20000 F20000.00000
G0 X142.11200 Y140.11200 Z52.00000 F20000.00000
G0 X142.11200 Y140.11200 Z51.80000 F20000.00000
; Layers: 1701
G0 X142.11200 Y140.11200 Z51.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.44299 Y140.11200 Z51.80000 E0.40692 F2400.00000
G1 X154.44299 Y152.44299 Z51.80000 E0.40692 F2400.00000
G1 X142.11200 Y152.44299 Z51.80000 E0.40692 F2400.00000
G1 X142.11200 Y140.11200 Z51.80000 E0.40692 F2400.00000
G1 X144.82145 Y140.11200 Z51.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1702
G0 X142.11200 Y140.11200 Z52.20000 F20000.00000
G0 X113.88800 Y140.11200 Z52.20000 F20000.00000
G0 X113.88800 Y140.11200 Z52.00000 F20000.00000
G0 X113.88800 Y140.11200 Z51.80000 F20000.00000
; Layers: 1703
G0 X113.88800 Y140.11200 Z51.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.88800 Y152.44299 Z51.80000 E0.40692 F2400.00000
G1 X101.55700 Y152.44299 Z51.80000 E0.40692 F2400.00000
G1 X101.55700 Y140.11200 Z51.80000 E0.40692 F2400.00000
G1 X113.88800 Y140.11200 Z51.80000 E0.40692 F2400.00000
G1 X113.88800 Y142.82145 Z51.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1704
G0 X113.88800 Y140.11200 Z52.20000 F20000.00000
G0 X113.64500 Y111.64500 Z52.20000 F20000.00000
G0 X113.64500 Y111.64500 Z52.00000 F20000.00000
; Layers: 1705
G0 X113.64500 Y111.64500 Z52.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.31400 Y111.64500 Z52.00000 E0.40692 F2400.00000
G1 X101.31400 Y99.31400 Z52.00000 E0.40692 F2400.00000
G1 X113.64500 Y99.31400 Z52.00000 E0.40692 F2400.00000
G1 X113.64500 Y111.64500 Z52.00000 E0.40692 F2400.00000
G1 X110.93555 Y111.64500 Z52.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1706
G0 X113.64500 Y111.64500 Z52.40000 F20000.00000
G0 X142.35500 Y111.64500 Z52.40000 F20000.00000
G0 X142.35500 Y111.64500 Z52.20000 F20000.00000
G0 X142.35500 Y111.64500 Z52.00000 F20000.00000
; Layers: 1707
G0 X142.35500 Y111.64500 Z52.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.35500 Y99.31400 Z52.00000 E0.40692 F2400.00000
G1 X154.68600 Y99.31400 Z52.00000 E0.40692 F2400.00000
G1 X154.68600 Y111.64500 Z52.00000 E0.40692 F2400.00000
G1 X142.35500 Y111.64500 Z52.00000 E0.40692 F2400.00000
G1 X142.35500 Y108.93555 Z52.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1708
G0 X142.35500 Y111.64500 Z52.40000 F20000.00000
G0 X142.35500 Y140.35500 Z52.40000 F20000.00000
G0 X142.35500 Y140.35500 Z52.20000 F20000.00000
G0 X142.35500 Y140.35500 Z52.00000 F20000.00000
; Layers: 1709
G0 X142.35500 Y140.35500 Z52.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.68600 Y140.35500 Z52.00000 E0.40692 F2400.00000
G1 X154.68600 Y152.68600 Z52.00000 E0.40692 F2400.00000
G1 X142.35500 Y152.68600 Z52.00000 E0.40692 F2400.00000
G1 X142.35500 Y140.35500 Z52.00000 E0.40692 F2400.00000
G1 X145.06444 Y140.35500 Z52.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1710
G0 X142.35500 Y140.35500 Z52.40000 F20000.00000
G0 X113.64500 Y140.35500 Z52.40000 F20000.00000
G0 X113.64500 Y140.35500 Z52.20000 F20000.00000
G0 X113.64500 Y140.35500 Z52.00000 F20000.00000
; Layers: 1711
G0 X113.64500 Y140.35500 Z52.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.64500 Y152.68600 Z52.00000 E0.40692 F2400.00000
G1 X101.31400 Y152.68600 Z52.00000 E0.40692 F2400.00000
G1 X101.31400 Y140.35500 Z52.00000 E0.40692 F2400.00000
G1 X113.64500 Y140.35500 Z52.00000 E0.40692 F2400.00000
G1 X113.64500 Y143.06444 Z52.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1712
G0 X113.64500 Y140.35500 Z52.40000 F20000.00000
G0 X113.40200 Y111.40200 Z52.40000 F20000.00000
G0 X113.40200 Y111.40200 Z52.20000 F20000.00000
; Layers: 1713
G0 X113.40200 Y111.40200 Z52.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.07100 Y111.40200 Z52.20000 E0.40692 F2400.00000
G1 X101.07100 Y99.07100 Z52.20000 E0.40692 F2400.00000
G1 X113.40200 Y99.07100 Z52.20000 E0.40692 F2400.00000
G1 X113.40200 Y111.40200 Z52.20000 E0.40692 F2400.00000
G1 X110.69255 Y111.40200 Z52.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1714
G0 X113.40200 Y111.40200 Z52.60000 F20000.00000
G0 X142.59801 Y111.40200 Z52.60000 F20000.00000
G0 X142.59801 Y111.40200 Z52.40000 F20000.00000
G0 X142.59801 Y111.40200 Z52.20000 F20000.00000
; Layers: 1715
G0 X142.59801 Y111.40200 Z52.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.59801 Y99.07100 Z52.20000 E0.40692 F2400.00000
G1 X154.92900 Y99.07100 Z52.20000 E0.40692 F2400.00000
G1 X154.92900 Y111.40200 Z52.20000 E0.40692 F2400.00000
G1 X142.59801 Y111.40200 Z52.20000 E0.40692 F2400.00000
G1 X142.59801 Y108.69255 Z52.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1716
G0 X142.59801 Y111.40200 Z52.60000 F20000.00000
G0 X142.59801 Y140.59801 Z52.60000 F20000.00000
G0 X142.59801 Y140.59801 Z52.40000 F20000.00000
G0 X142.59801 Y140.59801 Z52.20000 F20000.00000
; Layers: 1717
G0 X142.59801 Y140.59801 Z52.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.92900 Y140.59801 Z52.20000 E0.40692 F2400.00000
G1 X154.92900 Y152.92900 Z52.20000 E0.40692 F2400.00000
G1 X142.59801 Y152.92900 Z52.20000 E0.40692 F2400.00000
G1 X142.59801 Y140.59801 Z52.20000 E0.40692 F2400.00000
G1 X145.30745 Y140.59801 Z52.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1718
G0 X142.59801 Y140.59801 Z52.60000 F20000.00000
G0 X113.40200 Y140.59801 Z52.60000 F20000.00000
G0 X113.40200 Y140.59801 Z52.40000 F20000.00000
G0 X113.40200 Y140.59801 Z52.20000 F20000.00000
; Layers: 1719
G0 X113.40200 Y140.59801 Z52.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.40200 Y152.92900 Z52.20000 E0.40692 F2400.00000
G1 X101.07100 Y152.92900 Z52.20000 E0.40692 F2400.00000
G1 X101.07100 Y140.59801 Z52.20000 E0.40692 F2400.00000
G1 X113.40200 Y140.59801 Z52.20000 E0.40692 F2400.00000
G1 X113.40200 Y143.30745 Z52.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1720
G0 X113.40200 Y140.59801 Z52.60000 F20000.00000
G0 X113.15900 Y111.15900 Z52.60000 F20000.00000
G0 X113.15900 Y111.15900 Z52.40000 F20000.00000
; Layers: 1721
G0 X113.15900 Y111.15900 Z52.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.82800 Y111.15900 Z52.40000 E0.40692 F2400.00000
G1 X100.82800 Y98.82800 Z52.40000 E0.40692 F2400.00000
G1 X113.15900 Y98.82800 Z52.40000 E0.40692 F2400.00000
G1 X113.15900 Y111.15900 Z52.40000 E0.40692 F2400.00000
G1 X110.44955 Y111.15900 Z52.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1722
G0 X113.15900 Y111.15900 Z52.80000 F20000.00000
G0 X142.84100 Y111.15900 Z52.80000 F20000.00000
G0 X142.84100 Y111.15900 Z52.60000 F20000.00000
G0 X142.84100 Y111.15900 Z52.40000 F20000.00000
; Layers: 1723
G0 X142.84100 Y111.15900 Z52.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.84100 Y98.82800 Z52.40000 E0.40692 F2400.00000
G1 X155.17200 Y98.82800 Z52.40000 E0.40692 F2400.00000
G1 X155.17200 Y111.15900 Z52.40000 E0.40692 F2400.00000
G1 X142.84100 Y111.15900 Z52.40000 E0.40692 F2400.00000
G1 X142.84100 Y108.44955 Z52.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1724
G0 X142.84100 Y111.15900 Z52.80000 F20000.00000
G0 X142.84100 Y140.84100 Z52.80000 F20000.00000
G0 X142.84100 Y140.84100 Z52.60000 F20000.00000
G0 X142.84100 Y140.84100 Z52.40000 F20000.00000
; Layers: 1725
G0 X142.84100 Y140.84100 Z52.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.17200 Y140.84100 Z52.40000 E0.40692 F2400.00000
G1 X155.17200 Y153.17200 Z52.40000 E0.40692 F2400.00000
G1 X142.84100 Y153.17200 Z52.40000 E0.40692 F2400.00000
G1 X142.84100 Y140.84100 Z52.40000 E0.40692 F2400.00000
G1 X145.55045 Y140.84100 Z52.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1726
G0 X142.84100 Y140.84100 Z52.80000 F20000.00000
G0 X113.15900 Y140.84100 Z52.80000 F20000.00000
G0 X113.15900 Y140.84100 Z52.60000 F20000.00000
G0 X113.15900 Y140.84100 Z52.40000 F20000.00000
; Layers: 1727
G0 X113.15900 Y140.84100 Z52.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.15900 Y153.17200 Z52.40000 E0.40692 F2400.00000
G1 X100.82800 Y153.17200 Z52.40000 E0.40692 F2400.00000
G1 X100.82800 Y140.84100 Z52.40000 E0.40692 F2400.00000
G1 X113.15900 Y140.84100 Z52.40000 E0.40692 F2400.00000
G1 X113.15900 Y143.55045 Z52.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1728
G0 X113.15900 Y140.84100 Z52.80000 F20000.00000
G0 X112.91500 Y110.91500 Z52.80000 F20000.00000
G0 X112.91500 Y110.91500 Z52.60000 F20000.00000
; Layers: 1729
G0 X112.91500 Y110.91500 Z52.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.58400 Y110.91500 Z52.60000 E0.40692 F2400.00000
G1 X100.58400 Y98.58400 Z52.60000 E0.40692 F2400.00000
G1 X112.91500 Y98.58400 Z52.60000 E0.40692 F2400.00000
G1 X112.91500 Y110.91500 Z52.60000 E0.40692 F2400.00000
G1 X110.20555 Y110.91500 Z52.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1730
G0 X112.91500 Y110.91500 Z53.00000 F20000.00000
G0 X143.08400 Y110.91500 Z53.00000 F20000.00000
G0 X143.08400 Y110.91500 Z52.80000 F20000.00000
G0 X143.08400 Y110.91500 Z52.60000 F20000.00000
; Layers: 1731
G0 X143.08400 Y110.91500 Z52.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.08400 Y98.58400 Z52.60000 E0.40692 F2400.00000
G1 X155.41600 Y98.58400 Z52.60000 E0.40696 F2400.00000
G1 X155.41600 Y110.91500 Z52.60000 E0.40692 F2400.00000
G1 X143.08400 Y110.91500 Z52.60000 E0.40696 F2400.00000
G1 X143.08400 Y108.20555 Z52.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1732
G0 X143.08400 Y110.91500 Z53.00000 F20000.00000
G0 X143.08400 Y141.08400 Z53.00000 F20000.00000
G0 X143.08400 Y141.08400 Z52.80000 F20000.00000
G0 X143.08400 Y141.08400 Z52.60000 F20000.00000
; Layers: 1733
G0 X143.08400 Y141.08400 Z52.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.41600 Y141.08400 Z52.60000 E0.40696 F2400.00000
G1 X155.41600 Y153.41600 Z52.60000 E0.40696 F2400.00000
G1 X143.08400 Y153.41600 Z52.60000 E0.40696 F2400.00000
G1 X143.08400 Y141.08400 Z52.60000 E0.40696 F2400.00000
G1 X145.79345 Y141.08400 Z52.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1734
G0 X143.08400 Y141.08400 Z53.00000 F20000.00000
G0 X112.91500 Y141.08400 Z53.00000 F20000.00000
G0 X112.91500 Y141.08400 Z52.80000 F20000.00000
G0 X112.91500 Y141.08400 Z52.60000 F20000.00000
; Layers: 1735
G0 X112.91500 Y141.08400 Z52.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.91500 Y153.41600 Z52.60000 E0.40696 F2400.00000
G1 X100.58400 Y153.41600 Z52.60000 E0.40692 F2400.00000
G1 X100.58400 Y141.08400 Z52.60000 E0.40696 F2400.00000
G1 X112.91500 Y141.08400 Z52.60000 E0.40692 F2400.00000
G1 X112.91500 Y143.79345 Z52.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1736
G0 X112.91500 Y141.08400 Z53.00000 F20000.00000
G0 X112.67200 Y110.67200 Z53.00000 F20000.00000
G0 X112.67200 Y110.67200 Z52.80000 F20000.00000
; Layers: 1737
G0 X112.67200 Y110.67200 Z52.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.34100 Y110.67200 Z52.80000 E0.40692 F2400.00000
G1 X100.34100 Y98.34100 Z52.80000 E0.40692 F2400.00000
G1 X112.67200 Y98.34100 Z52.80000 E0.40692 F2400.00000
G1 X112.67200 Y110.67200 Z52.80000 E0.40692 F2400.00000
G1 X109.96255 Y110.67200 Z52.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1738
G0 X112.67200 Y110.67200 Z53.20000 F20000.00000
G0 X143.32800 Y110.67200 Z53.20000 F20000.00000
G0 X143.32800 Y110.67200 Z53.00000 F20000.00000
G0 X143.32800 Y110.67200 Z52.80000 F20000.00000
; Layers: 1739
G0 X143.32800 Y110.67200 Z52.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.32800 Y98.34100 Z52.80000 E0.40692 F2400.00000
G1 X155.65900 Y98.34100 Z52.80000 E0.40692 F2400.00000
G1 X155.65900 Y110.67200 Z52.80000 E0.40692 F2400.00000
G1 X143.32800 Y110.67200 Z52.80000 E0.40692 F2400.00000
G1 X143.32800 Y107.96255 Z52.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1740
G0 X143.32800 Y110.67200 Z53.20000 F20000.00000
G0 X143.32800 Y141.32800 Z53.20000 F20000.00000
G0 X143.32800 Y141.32800 Z53.00000 F20000.00000
G0 X143.32800 Y141.32800 Z52.80000 F20000.00000
; Layers: 1741
G0 X143.32800 Y141.32800 Z52.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.65900 Y141.32800 Z52.80000 E0.40692 F2400.00000
G1 X155.65900 Y153.65900 Z52.80000 E0.40692 F2400.00000
G1 X143.32800 Y153.65900 Z52.80000 E0.40692 F2400.00000
G1 X143.32800 Y141.32800 Z52.80000 E0.40692 F2400.00000
G1 X146.03745 Y141.32800 Z52.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1742
G0 X143.32800 Y141.32800 Z53.20000 F20000.00000
G0 X112.67200 Y141.32800 Z53.20000 F20000.00000
G0 X112.67200 Y141.32800 Z53.00000 F20000.00000
G0 X112.67200 Y141.32800 Z52.80000 F20000.00000
; Layers: 1743
G0 X112.67200 Y141.32800 Z52.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.67200 Y153.65900 Z52.80000 E0.40692 F2400.00000
G1 X100.34100 Y153.65900 Z52.80000 E0.40692 F2400.00000
G1 X100.34100 Y141.32800 Z52.80000 E0.40692 F2400.00000
G1 X112.67200 Y141.32800 Z52.80000 E0.40692 F2400.00000
G1 X112.67200 Y144.03745 Z52.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1744
G0 X112.67200 Y141.32800 Z53.20000 F20000.00000
G0 X112.42900 Y110.42900 Z53.20000 F20000.00000
G0 X112.42900 Y110.42900 Z53.00000 F20000.00000
; Layers: 1745
G0 X112.42900 Y110.42900 Z53.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.09800 Y110.42900 Z53.00000 E0.40692 F2400.00000
G1 X100.09800 Y98.09800 Z53.00000 E0.40692 F2400.00000
G1 X112.42900 Y98.09800 Z53.00000 E0.40692 F2400.00000
G1 X112.42900 Y110.42900 Z53.00000 E0.40692 F2400.00000
G1 X109.71955 Y110.42900 Z53.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1746
G0 X112.42900 Y110.42900 Z53.40000 F20000.00000
G0 X143.57100 Y110.42900 Z53.40000 F20000.00000
G0 X143.57100 Y110.42900 Z53.20000 F20000.00000
G0 X143.57100 Y110.42900 Z53.00000 F20000.00000
; Layers: 1747
G0 X143.57100 Y110.42900 Z53.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.57100 Y98.09800 Z53.00000 E0.40692 F2400.00000
G1 X155.90199 Y98.09800 Z53.00000 E0.40692 F2400.00000
G1 X155.90199 Y110.42900 Z53.00000 E0.40692 F2400.00000
G1 X143.57100 Y110.42900 Z53.00000 E0.40692 F2400.00000
G1 X143.57100 Y107.71955 Z53.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1748
G0 X143.57100 Y110.42900 Z53.40000 F20000.00000
G0 X143.57100 Y141.57100 Z53.40000 F20000.00000
G0 X143.57100 Y141.57100 Z53.20000 F20000.00000
G0 X143.57100 Y141.57100 Z53.00000 F20000.00000
; Layers: 1749
G0 X143.57100 Y141.57100 Z53.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.90199 Y141.57100 Z53.00000 E0.40692 F2400.00000
G1 X155.90199 Y153.90199 Z53.00000 E0.40692 F2400.00000
G1 X143.57100 Y153.90199 Z53.00000 E0.40692 F2400.00000
G1 X143.57100 Y141.57100 Z53.00000 E0.40692 F2400.00000
G1 X146.28045 Y141.57100 Z53.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1750
G0 X143.57100 Y141.57100 Z53.40000 F20000.00000
G0 X112.42900 Y141.57100 Z53.40000 F20000.00000
G0 X112.42900 Y141.57100 Z53.20000 F20000.00000
G0 X112.42900 Y141.57100 Z53.00000 F20000.00000
; Layers: 1751
G0 X112.42900 Y141.57100 Z53.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.42900 Y153.90199 Z53.00000 E0.40692 F2400.00000
G1 X100.09800 Y153.90199 Z53.00000 E0.40692 F2400.00000
G1 X100.09800 Y141.57100 Z53.00000 E0.40692 F2400.00000
G1 X112.42900 Y141.57100 Z53.00000 E0.40692 F2400.00000
G1 X112.42900 Y144.28045 Z53.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1752
G0 X112.42900 Y141.57100 Z53.40000 F20000.00000
G0 X112.18600 Y110.18600 Z53.40000 F20000.00000
G0 X112.18600 Y110.18600 Z53.20000 F20000.00000
; Layers: 1753
G0 X112.18600 Y110.18600 Z53.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.85500 Y110.18600 Z53.20000 E0.40692 F2400.00000
G1 X99.85500 Y97.85500 Z53.20000 E0.40692 F2400.00000
G1 X112.18600 Y97.85500 Z53.20000 E0.40692 F2400.00000
G1 X112.18600 Y110.18600 Z53.20000 E0.40692 F2400.00000
G1 X109.47655 Y110.18600 Z53.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1754
G0 X112.18600 Y110.18600 Z53.60000 F20000.00000
G0 X143.81400 Y110.18600 Z53.60000 F20000.00000
G0 X143.81400 Y110.18600 Z53.40000 F20000.00000
G0 X143.81400 Y110.18600 Z53.20000 F20000.00000
; Layers: 1755
G0 X143.81400 Y110.18600 Z53.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.81400 Y97.85500 Z53.20000 E0.40692 F2400.00000
G1 X156.14500 Y97.85500 Z53.20000 E0.40692 F2400.00000
G1 X156.14500 Y110.18600 Z53.20000 E0.40692 F2400.00000
G1 X143.81400 Y110.18600 Z53.20000 E0.40692 F2400.00000
G1 X143.81400 Y107.47655 Z53.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1756
G0 X143.81400 Y110.18600 Z53.60000 F20000.00000
G0 X143.81400 Y141.81400 Z53.60000 F20000.00000
G0 X143.81400 Y141.81400 Z53.40000 F20000.00000
G0 X143.81400 Y141.81400 Z53.20000 F20000.00000
; Layers: 1757
G0 X143.81400 Y141.81400 Z53.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.14500 Y141.81400 Z53.20000 E0.40692 F2400.00000
G1 X156.14500 Y154.14500 Z53.20000 E0.40692 F2400.00000
G1 X143.81400 Y154.14500 Z53.20000 E0.40692 F2400.00000
G1 X143.81400 Y141.81400 Z53.20000 E0.40692 F2400.00000
G1 X146.52344 Y141.81400 Z53.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1758
G0 X143.81400 Y141.81400 Z53.60000 F20000.00000
G0 X112.18600 Y141.81400 Z53.60000 F20000.00000
G0 X112.18600 Y141.81400 Z53.40000 F20000.00000
G0 X112.18600 Y141.81400 Z53.20000 F20000.00000
; Layers: 1759
G0 X112.18600 Y141.81400 Z53.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X112.18600 Y154.14500 Z53.20000 E0.40692 F2400.00000
G1 X99.85500 Y154.14500 Z53.20000 E0.40692 F2400.00000
G1 X99.85500 Y141.81400 Z53.20000 E0.40692 F2400.00000
G1 X112.18600 Y141.81400 Z53.20000 E0.40692 F2400.00000
G1 X112.18600 Y144.52344 Z53.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1760
G0 X112.18600 Y141.81400 Z53.60000 F20000.00000
G0 X111.94300 Y109.94300 Z53.60000 F20000.00000
G0 X111.94300 Y109.94300 Z53.40000 F20000.00000
; Layers: 1761
G0 X111.94300 Y109.94300 Z53.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.61200 Y109.94300 Z53.40000 E0.40692 F2400.00000
G1 X99.61200 Y97.61200 Z53.40000 E0.40692 F2400.00000
G1 X111.94300 Y97.61200 Z53.40000 E0.40692 F2400.00000
G1 X111.94300 Y109.94300 Z53.40000 E0.40692 F2400.00000
G1 X109.23355 Y109.94300 Z53.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1762
G0 X111.94300 Y109.94300 Z53.80000 F20000.00000
G0 X144.05701 Y109.94300 Z53.80000 F20000.00000
G0 X144.05701 Y109.94300 Z53.60000 F20000.00000
G0 X144.05701 Y109.94300 Z53.40000 F20000.00000
; Layers: 1763
G0 X144.05701 Y109.94300 Z53.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.05701 Y97.61200 Z53.40000 E0.40692 F2400.00000
G1 X156.38800 Y97.61200 Z53.40000 E0.40692 F2400.00000
G1 X156.38800 Y109.94300 Z53.40000 E0.40692 F2400.00000
G1 X144.05701 Y109.94300 Z53.40000 E0.40692 F2400.00000
G1 X144.05701 Y107.23355 Z53.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1764
G0 X144.05701 Y109.94300 Z53.80000 F20000.00000
G0 X144.05701 Y142.05701 Z53.80000 F20000.00000
G0 X144.05701 Y142.05701 Z53.60000 F20000.00000
G0 X144.05701 Y142.05701 Z53.40000 F20000.00000
; Layers: 1765
G0 X144.05701 Y142.05701 Z53.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.38800 Y142.05701 Z53.40000 E0.40692 F2400.00000
G1 X156.38800 Y154.38800 Z53.40000 E0.40692 F2400.00000
G1 X144.05701 Y154.38800 Z53.40000 E0.40692 F2400.00000
G1 X144.05701 Y142.05701 Z53.40000 E0.40692 F2400.00000
G1 X146.76645 Y142.05701 Z53.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1766
G0 X144.05701 Y142.05701 Z53.80000 F20000.00000
G0 X111.94300 Y142.05701 Z53.80000 F20000.00000
G0 X111.94300 Y142.05701 Z53.60000 F20000.00000
G0 X111.94300 Y142.05701 Z53.40000 F20000.00000
; Layers: 1767
G0 X111.94300 Y142.05701 Z53.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.94300 Y154.38800 Z53.40000 E0.40692 F2400.00000
G1 X99.61200 Y154.38800 Z53.40000 E0.40692 F2400.00000
G1 X99.61200 Y142.05701 Z53.40000 E0.40692 F2400.00000
G1 X111.94300 Y142.05701 Z53.40000 E0.40692 F2400.00000
G1 X111.94300 Y144.76645 Z53.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1768
G0 X111.94300 Y142.05701 Z53.80000 F20000.00000
G0 X111.70000 Y109.70000 Z53.80000 F20000.00000
G0 X111.70000 Y109.70000 Z53.60000 F20000.00000
; Layers: 1769
G0 X111.70000 Y109.70000 Z53.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.36900 Y109.70000 Z53.60000 E0.40692 F2400.00000
G1 X99.36900 Y97.36900 Z53.60000 E0.40692 F2400.00000
G1 X111.70000 Y97.36900 Z53.60000 E0.40692 F2400.00000
G1 X111.70000 Y109.70000 Z53.60000 E0.40692 F2400.00000
G1 X108.99055 Y109.70000 Z53.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1770
G0 X111.70000 Y109.70000 Z54.00000 F20000.00000
G0 X144.30000 Y109.70000 Z54.00000 F20000.00000
G0 X144.30000 Y109.70000 Z53.80000 F20000.00000
G0 X144.30000 Y109.70000 Z53.60000 F20000.00000
; Layers: 1771
G0 X144.30000 Y109.70000 Z53.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.30000 Y97.36900 Z53.60000 E0.40692 F2400.00000
G1 X156.63100 Y97.36900 Z53.60000 E0.40692 F2400.00000
G1 X156.63100 Y109.70000 Z53.60000 E0.40692 F2400.00000
G1 X144.30000 Y109.70000 Z53.60000 E0.40692 F2400.00000
G1 X144.30000 Y106.99055 Z53.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1772
G0 X144.30000 Y109.70000 Z54.00000 F20000.00000
G0 X144.30000 Y142.30000 Z54.00000 F20000.00000
G0 X144.30000 Y142.30000 Z53.80000 F20000.00000
G0 X144.30000 Y142.30000 Z53.60000 F20000.00000
; Layers: 1773
G0 X144.30000 Y142.30000 Z53.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.63100 Y142.30000 Z53.60000 E0.40692 F2400.00000
G1 X156.63100 Y154.63100 Z53.60000 E0.40692 F2400.00000
G1 X144.30000 Y154.63100 Z53.60000 E0.40692 F2400.00000
G1 X144.30000 Y142.30000 Z53.60000 E0.40692 F2400.00000
G1 X147.00945 Y142.30000 Z53.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1774
G0 X144.30000 Y142.30000 Z54.00000 F20000.00000
G0 X111.70000 Y142.30000 Z54.00000 F20000.00000
G0 X111.70000 Y142.30000 Z53.80000 F20000.00000
G0 X111.70000 Y142.30000 Z53.60000 F20000.00000
; Layers: 1775
G0 X111.70000 Y142.30000 Z53.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.70000 Y154.63100 Z53.60000 E0.40692 F2400.00000
G1 X99.36900 Y154.63100 Z53.60000 E0.40692 F2400.00000
G1 X99.36900 Y142.30000 Z53.60000 E0.40692 F2400.00000
G1 X111.70000 Y142.30000 Z53.60000 E0.40692 F2400.00000
G1 X111.70000 Y145.00945 Z53.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1776
G0 X111.70000 Y142.30000 Z54.00000 F20000.00000
G0 X111.45700 Y109.45700 Z54.00000 F20000.00000
G0 X111.45700 Y109.45700 Z53.80000 F20000.00000
; Layers: 1777
G0 X111.45700 Y109.45700 Z53.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.12600 Y109.45700 Z53.80000 E0.40692 F2400.00000
G1 X99.12600 Y97.12600 Z53.80000 E0.40692 F2400.00000
G1 X111.45700 Y97.12600 Z53.80000 E0.40692 F2400.00000
G1 X111.45700 Y109.45700 Z53.80000 E0.40692 F2400.00000
G1 X108.74755 Y109.45700 Z53.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1778
G0 X111.45700 Y109.45700 Z54.20000 F20000.00000
G0 X144.54300 Y109.45700 Z54.20000 F20000.00000
G0 X144.54300 Y109.45700 Z54.00000 F20000.00000
G0 X144.54300 Y109.45700 Z53.80000 F20000.00000
; Layers: 1779
G0 X144.54300 Y109.45700 Z53.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.54300 Y97.12600 Z53.80000 E0.40692 F2400.00000
G1 X156.87399 Y97.12600 Z53.80000 E0.40692 F2400.00000
G1 X156.87399 Y109.45700 Z53.80000 E0.40692 F2400.00000
G1 X144.54300 Y109.45700 Z53.80000 E0.40692 F2400.00000
G1 X144.54300 Y106.74755 Z53.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1780
G0 X144.54300 Y109.45700 Z54.20000 F20000.00000
G0 X144.54300 Y142.54300 Z54.20000 F20000.00000
G0 X144.54300 Y142.54300 Z54.00000 F20000.00000
G0 X144.54300 Y142.54300 Z53.80000 F20000.00000
; Layers: 1781
G0 X144.54300 Y142.54300 Z53.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.87399 Y142.54300 Z53.80000 E0.40692 F2400.00000
G1 X156.87399 Y154.87399 Z53.80000 E0.40692 F2400.00000
G1 X144.54300 Y154.87399 Z53.80000 E0.40692 F2400.00000
G1 X144.54300 Y142.54300 Z53.80000 E0.40692 F2400.00000
G1 X147.25245 Y142.54300 Z53.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1782
G0 X144.54300 Y142.54300 Z54.20000 F20000.00000
G0 X111.45700 Y142.54300 Z54.20000 F20000.00000
G0 X111.45700 Y142.54300 Z54.00000 F20000.00000
G0 X111.45700 Y142.54300 Z53.80000 F20000.00000
; Layers: 1783
G0 X111.45700 Y142.54300 Z53.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.45700 Y154.87399 Z53.80000 E0.40692 F2400.00000
G1 X99.12600 Y154.87399 Z53.80000 E0.40692 F2400.00000
G1 X99.12600 Y142.54300 Z53.80000 E0.40692 F2400.00000
G1 X111.45700 Y142.54300 Z53.80000 E0.40692 F2400.00000
G1 X111.45700 Y145.25245 Z53.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1784
G0 X111.45700 Y142.54300 Z54.20000 F20000.00000
G0 X111.21400 Y109.21400 Z54.20000 F20000.00000
G0 X111.21400 Y109.21400 Z54.00000 F20000.00000
; Layers: 1785
G0 X111.21400 Y109.21400 Z54.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.88300 Y109.21400 Z54.00000 E0.40692 F2400.00000
G1 X98.88300 Y96.88300 Z54.00000 E0.40692 F2400.00000
G1 X111.21400 Y96.88300 Z54.00000 E0.40692 F2400.00000
G1 X111.21400 Y109.21400 Z54.00000 E0.40692 F2400.00000
G1 X108.50455 Y109.21400 Z54.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1786
G0 X111.21400 Y109.21400 Z54.40000 F20000.00000
G0 X144.78600 Y109.21400 Z54.40000 F20000.00000
G0 X144.78600 Y109.21400 Z54.20000 F20000.00000
G0 X144.78600 Y109.21400 Z54.00000 F20000.00000
; Layers: 1787
G0 X144.78600 Y109.21400 Z54.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.78600 Y96.88300 Z54.00000 E0.40692 F2400.00000
G1 X157.11700 Y96.88300 Z54.00000 E0.40692 F2400.00000
G1 X157.11700 Y109.21400 Z54.00000 E0.40692 F2400.00000
G1 X144.78600 Y109.21400 Z54.00000 E0.40692 F2400.00000
G1 X144.78600 Y106.50455 Z54.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1788
G0 X144.78600 Y109.21400 Z54.40000 F20000.00000
G0 X144.78600 Y142.78600 Z54.40000 F20000.00000
G0 X144.78600 Y142.78600 Z54.20000 F20000.00000
G0 X144.78600 Y142.78600 Z54.00000 F20000.00000
; Layers: 1789
G0 X144.78600 Y142.78600 Z54.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.11700 Y142.78600 Z54.00000 E0.40692 F2400.00000
G1 X157.11700 Y155.11700 Z54.00000 E0.40692 F2400.00000
G1 X144.78600 Y155.11700 Z54.00000 E0.40692 F2400.00000
G1 X144.78600 Y142.78600 Z54.00000 E0.40692 F2400.00000
G1 X147.49544 Y142.78600 Z54.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1790
G0 X144.78600 Y142.78600 Z54.40000 F20000.00000
G0 X111.21400 Y142.78600 Z54.40000 F20000.00000
G0 X111.21400 Y142.78600 Z54.20000 F20000.00000
G0 X111.21400 Y142.78600 Z54.00000 F20000.00000
; Layers: 1791
G0 X111.21400 Y142.78600 Z54.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X111.21400 Y155.11700 Z54.00000 E0.40692 F2400.00000
G1 X98.88300 Y155.11700 Z54.00000 E0.40692 F2400.00000
G1 X98.88300 Y142.78600 Z54.00000 E0.40692 F2400.00000
G1 X111.21400 Y142.78600 Z54.00000 E0.40692 F2400.00000
G1 X111.21400 Y145.49544 Z54.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1792
G0 X111.21400 Y142.78600 Z54.40000 F20000.00000
G0 X110.97100 Y108.97100 Z54.40000 F20000.00000
G0 X110.97100 Y108.97100 Z54.20000 F20000.00000
; Layers: 1793
G0 X110.97100 Y108.97100 Z54.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.64000 Y108.97100 Z54.20000 E0.40692 F2400.00000
G1 X98.64000 Y96.64000 Z54.20000 E0.40692 F2400.00000
G1 X110.97100 Y96.64000 Z54.20000 E0.40692 F2400.00000
G1 X110.97100 Y108.97100 Z54.20000 E0.40692 F2400.00000
G1 X108.26155 Y108.97100 Z54.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1794
G0 X110.97100 Y108.97100 Z54.60000 F20000.00000
G0 X145.02901 Y108.97100 Z54.60000 F20000.00000
G0 X145.02901 Y108.97100 Z54.40000 F20000.00000
G0 X145.02901 Y108.97100 Z54.20000 F20000.00000
; Layers: 1795
G0 X145.02901 Y108.97100 Z54.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.02901 Y96.64000 Z54.20000 E0.40692 F2400.00000
G1 X157.36000 Y96.64000 Z54.20000 E0.40692 F2400.00000
G1 X157.36000 Y108.97100 Z54.20000 E0.40692 F2400.00000
G1 X145.02901 Y108.97100 Z54.20000 E0.40692 F2400.00000
G1 X145.02901 Y106.26155 Z54.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1796
G0 X145.02901 Y108.97100 Z54.60000 F20000.00000
G0 X145.02901 Y143.02901 Z54.60000 F20000.00000
G0 X145.02901 Y143.02901 Z54.40000 F20000.00000
G0 X145.02901 Y143.02901 Z54.20000 F20000.00000
; Layers: 1797
G0 X145.02901 Y143.02901 Z54.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.36000 Y143.02901 Z54.20000 E0.40692 F2400.00000
G1 X157.36000 Y155.36000 Z54.20000 E0.40692 F2400.00000
G1 X145.02901 Y155.36000 Z54.20000 E0.40692 F2400.00000
G1 X145.02901 Y143.02901 Z54.20000 E0.40692 F2400.00000
G1 X147.73845 Y143.02901 Z54.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1798
G0 X145.02901 Y143.02901 Z54.60000 F20000.00000
G0 X110.97100 Y143.02901 Z54.60000 F20000.00000
G0 X110.97100 Y143.02901 Z54.40000 F20000.00000
G0 X110.97100 Y143.02901 Z54.20000 F20000.00000
; Layers: 1799
G0 X110.97100 Y143.02901 Z54.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.97100 Y155.36000 Z54.20000 E0.40692 F2400.00000
G1 X98.64000 Y155.36000 Z54.20000 E0.40692 F2400.00000
G1 X98.64000 Y143.02901 Z54.20000 E0.40692 F2400.00000
G1 X110.97100 Y143.02901 Z54.20000 E0.40692 F2400.00000
G1 X110.97100 Y145.73845 Z54.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1800
G0 X110.97100 Y143.02901 Z54.60000 F20000.00000
G0 X110.72800 Y108.72800 Z54.60000 F20000.00000
G0 X110.72800 Y108.72800 Z54.40000 F20000.00000
; Layers: 1801
G0 X110.72800 Y108.72800 Z54.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.39700 Y108.72800 Z54.40000 E0.40692 F2400.00000
G1 X98.39700 Y96.39700 Z54.40000 E0.40692 F2400.00000
G1 X110.72800 Y96.39700 Z54.40000 E0.40692 F2400.00000
G1 X110.72800 Y108.72800 Z54.40000 E0.40692 F2400.00000
G1 X108.01855 Y108.72800 Z54.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1802
G0 X110.72800 Y108.72800 Z54.80000 F20000.00000
G0 X145.27200 Y108.72800 Z54.80000 F20000.00000
G0 X145.27200 Y108.72800 Z54.60000 F20000.00000
G0 X145.27200 Y108.72800 Z54.40000 F20000.00000
; Layers: 1803
G0 X145.27200 Y108.72800 Z54.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.27200 Y96.39700 Z54.40000 E0.40692 F2400.00000
G1 X157.60300 Y96.39700 Z54.40000 E0.40692 F2400.00000
G1 X157.60300 Y108.72800 Z54.40000 E0.40692 F2400.00000
G1 X145.27200 Y108.72800 Z54.40000 E0.40692 F2400.00000
G1 X145.27200 Y106.01855 Z54.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1804
G0 X145.27200 Y108.72800 Z54.80000 F20000.00000
G0 X145.27200 Y143.27200 Z54.80000 F20000.00000
G0 X145.27200 Y143.27200 Z54.60000 F20000.00000
G0 X145.27200 Y143.27200 Z54.40000 F20000.00000
; Layers: 1805
G0 X145.27200 Y143.27200 Z54.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.60300 Y143.27200 Z54.40000 E0.40692 F2400.00000
G1 X157.60300 Y155.60300 Z54.40000 E0.40692 F2400.00000
G1 X145.27200 Y155.60300 Z54.40000 E0.40692 F2400.00000
G1 X145.27200 Y143.27200 Z54.40000 E0.40692 F2400.00000
G1 X147.98145 Y143.27200 Z54.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1806
G0 X145.27200 Y143.27200 Z54.80000 F20000.00000
G0 X110.72800 Y143.27200 Z54.80000 F20000.00000
G0 X110.72800 Y143.27200 Z54.60000 F20000.00000
G0 X110.72800 Y143.27200 Z54.40000 F20000.00000
; Layers: 1807
G0 X110.72800 Y143.27200 Z54.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.72800 Y155.60300 Z54.40000 E0.40692 F2400.00000
G1 X98.39700 Y155.60300 Z54.40000 E0.40692 F2400.00000
G1 X98.39700 Y143.27200 Z54.40000 E0.40692 F2400.00000
G1 X110.72800 Y143.27200 Z54.40000 E0.40692 F2400.00000
G1 X110.72800 Y145.98145 Z54.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1808
G0 X110.72800 Y143.27200 Z54.80000 F20000.00000
G0 X110.48500 Y108.48500 Z54.80000 F20000.00000
G0 X110.48500 Y108.48500 Z54.60000 F20000.00000
; Layers: 1809
G0 X110.48500 Y108.48500 Z54.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.15400 Y108.48500 Z54.60000 E0.40692 F2400.00000
G1 X98.15400 Y96.15400 Z54.60000 E0.40692 F2400.00000
G1 X110.48500 Y96.15400 Z54.60000 E0.40692 F2400.00000
G1 X110.48500 Y108.48500 Z54.60000 E0.40692 F2400.00000
G1 X107.77555 Y108.48500 Z54.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1810
G0 X110.48500 Y108.48500 Z55.00000 F20000.00000
G0 X145.51500 Y108.48500 Z55.00000 F20000.00000
G0 X145.51500 Y108.48500 Z54.80000 F20000.00000
G0 X145.51500 Y108.48500 Z54.60000 F20000.00000
; Layers: 1811
G0 X145.51500 Y108.48500 Z54.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.51500 Y96.15400 Z54.60000 E0.40692 F2400.00000
G1 X157.84599 Y96.15400 Z54.60000 E0.40692 F2400.00000
G1 X157.84599 Y108.48500 Z54.60000 E0.40692 F2400.00000
G1 X145.51500 Y108.48500 Z54.60000 E0.40692 F2400.00000
G1 X145.51500 Y105.77555 Z54.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1812
G0 X145.51500 Y108.48500 Z55.00000 F20000.00000
G0 X145.51500 Y143.51500 Z55.00000 F20000.00000
G0 X145.51500 Y143.51500 Z54.80000 F20000.00000
G0 X145.51500 Y143.51500 Z54.60000 F20000.00000
; Layers: 1813
G0 X145.51500 Y143.51500 Z54.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.84599 Y143.51500 Z54.60000 E0.40692 F2400.00000
G1 X157.84599 Y155.84599 Z54.60000 E0.40692 F2400.00000
G1 X145.51500 Y155.84599 Z54.60000 E0.40692 F2400.00000
G1 X145.51500 Y143.51500 Z54.60000 E0.40692 F2400.00000
G1 X148.22445 Y143.51500 Z54.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1814
G0 X145.51500 Y143.51500 Z55.00000 F20000.00000
G0 X110.48500 Y143.51500 Z55.00000 F20000.00000
G0 X110.48500 Y143.51500 Z54.80000 F20000.00000
G0 X110.48500 Y143.51500 Z54.60000 F20000.00000
; Layers: 1815
G0 X110.48500 Y143.51500 Z54.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.48500 Y155.84599 Z54.60000 E0.40692 F2400.00000
G1 X98.15400 Y155.84599 Z54.60000 E0.40692 F2400.00000
G1 X98.15400 Y143.51500 Z54.60000 E0.40692 F2400.00000
G1 X110.48500 Y143.51500 Z54.60000 E0.40692 F2400.00000
G1 X110.48500 Y146.22445 Z54.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1816
G0 X110.48500 Y143.51500 Z55.00000 F20000.00000
G0 X110.24200 Y108.24200 Z55.00000 F20000.00000
G0 X110.24200 Y108.24200 Z54.80000 F20000.00000
; Layers: 1817
G0 X110.24200 Y108.24200 Z54.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.91100 Y108.24200 Z54.80000 E0.40692 F2400.00000
G1 X97.91100 Y95.91100 Z54.80000 E0.40692 F2400.00000
G1 X110.24200 Y95.91100 Z54.80000 E0.40692 F2400.00000
G1 X110.24200 Y108.24200 Z54.80000 E0.40692 F2400.00000
G1 X107.53255 Y108.24200 Z54.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1818
G0 X110.24200 Y108.24200 Z55.20000 F20000.00000
G0 X145.75800 Y108.24200 Z55.20000 F20000.00000
G0 X145.75800 Y108.24200 Z55.00000 F20000.00000
G0 X145.75800 Y108.24200 Z54.80000 F20000.00000
; Layers: 1819
G0 X145.75800 Y108.24200 Z54.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.75800 Y95.91100 Z54.80000 E0.40692 F2400.00000
G1 X158.08900 Y95.91100 Z54.80000 E0.40692 F2400.00000
G1 X158.08900 Y108.24200 Z54.80000 E0.40692 F2400.00000
G1 X145.75800 Y108.24200 Z54.80000 E0.40692 F2400.00000
G1 X145.75800 Y105.53255 Z54.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1820
G0 X145.75800 Y108.24200 Z55.20000 F20000.00000
G0 X145.75800 Y143.75800 Z55.20000 F20000.00000
G0 X145.75800 Y143.75800 Z55.00000 F20000.00000
G0 X145.75800 Y143.75800 Z54.80000 F20000.00000
; Layers: 1821
G0 X145.75800 Y143.75800 Z54.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.08900 Y143.75800 Z54.80000 E0.40692 F2400.00000
G1 X158.08900 Y156.08900 Z54.80000 E0.40692 F2400.00000
G1 X145.75800 Y156.08900 Z54.80000 E0.40692 F2400.00000
G1 X145.75800 Y143.75800 Z54.80000 E0.40692 F2400.00000
G1 X148.46744 Y143.75800 Z54.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1822
G0 X145.75800 Y143.75800 Z55.20000 F20000.00000
G0 X110.24200 Y143.75800 Z55.20000 F20000.00000
G0 X110.24200 Y143.75800 Z55.00000 F20000.00000
G0 X110.24200 Y143.75800 Z54.80000 F20000.00000
; Layers: 1823
G0 X110.24200 Y143.75800 Z54.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X110.24200 Y156.08900 Z54.80000 E0.40692 F2400.00000
G1 X97.91100 Y156.08900 Z54.80000 E0.40692 F2400.00000
G1 X97.91100 Y143.75800 Z54.80000 E0.40692 F2400.00000
G1 X110.24200 Y143.75800 Z54.80000 E0.40692 F2400.00000
G1 X110.24200 Y146.46744 Z54.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1824
G0 X110.24200 Y143.75800 Z55.20000 F20000.00000
G0 X109.99900 Y107.99900 Z55.20000 F20000.00000
G0 X109.99900 Y107.99900 Z55.00000 F20000.00000
; Layers: 1825
G0 X109.99900 Y107.99900 Z55.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.66800 Y107.99900 Z55.00000 E0.40692 F2400.00000
G1 X97.66800 Y95.66800 Z55.00000 E0.40692 F2400.00000
G1 X109.99900 Y95.66800 Z55.00000 E0.40692 F2400.00000
G1 X109.99900 Y107.99900 Z55.00000 E0.40692 F2400.00000
G1 X107.28955 Y107.99900 Z55.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1826
G0 X109.99900 Y107.99900 Z55.40000 F20000.00000
G0 X146.00101 Y107.99900 Z55.40000 F20000.00000
G0 X146.00101 Y107.99900 Z55.20000 F20000.00000
G0 X146.00101 Y107.99900 Z55.00000 F20000.00000
; Layers: 1827
G0 X146.00101 Y107.99900 Z55.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.00101 Y95.66800 Z55.00000 E0.40692 F2400.00000
G1 X158.33200 Y95.66800 Z55.00000 E0.40692 F2400.00000
G1 X158.33200 Y107.99900 Z55.00000 E0.40692 F2400.00000
G1 X146.00101 Y107.99900 Z55.00000 E0.40692 F2400.00000
G1 X146.00101 Y105.28955 Z55.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1828
G0 X146.00101 Y107.99900 Z55.40000 F20000.00000
G0 X146.00101 Y144.00101 Z55.40000 F20000.00000
G0 X146.00101 Y144.00101 Z55.20000 F20000.00000
G0 X146.00101 Y144.00101 Z55.00000 F20000.00000
; Layers: 1829
G0 X146.00101 Y144.00101 Z55.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.33200 Y144.00101 Z55.00000 E0.40692 F2400.00000
G1 X158.33200 Y156.33200 Z55.00000 E0.40692 F2400.00000
G1 X146.00101 Y156.33200 Z55.00000 E0.40692 F2400.00000
G1 X146.00101 Y144.00101 Z55.00000 E0.40692 F2400.00000
G1 X148.71045 Y144.00101 Z55.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1830
G0 X146.00101 Y144.00101 Z55.40000 F20000.00000
G0 X109.99900 Y144.00101 Z55.40000 F20000.00000
G0 X109.99900 Y144.00101 Z55.20000 F20000.00000
G0 X109.99900 Y144.00101 Z55.00000 F20000.00000
; Layers: 1831
G0 X109.99900 Y144.00101 Z55.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.99900 Y156.33200 Z55.00000 E0.40692 F2400.00000
G1 X97.66800 Y156.33200 Z55.00000 E0.40692 F2400.00000
G1 X97.66800 Y144.00101 Z55.00000 E0.40692 F2400.00000
G1 X109.99900 Y144.00101 Z55.00000 E0.40692 F2400.00000
G1 X109.99900 Y146.71045 Z55.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1832
G0 X109.99900 Y144.00101 Z55.40000 F20000.00000
G0 X109.75600 Y107.75600 Z55.40000 F20000.00000
G0 X109.75600 Y107.75600 Z55.20000 F20000.00000
; Layers: 1833
G0 X109.75600 Y107.75600 Z55.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.42500 Y107.75600 Z55.20000 E0.40692 F2400.00000
G1 X97.42500 Y95.42500 Z55.20000 E0.40692 F2400.00000
G1 X109.75600 Y95.42500 Z55.20000 E0.40692 F2400.00000
G1 X109.75600 Y107.75600 Z55.20000 E0.40692 F2400.00000
G1 X107.04655 Y107.75600 Z55.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1834
G0 X109.75600 Y107.75600 Z55.60000 F20000.00000
G0 X146.24400 Y107.75600 Z55.60000 F20000.00000
G0 X146.24400 Y107.75600 Z55.40000 F20000.00000
G0 X146.24400 Y107.75600 Z55.20000 F20000.00000
; Layers: 1835
G0 X146.24400 Y107.75600 Z55.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.24400 Y95.42500 Z55.20000 E0.40692 F2400.00000
G1 X158.57500 Y95.42500 Z55.20000 E0.40692 F2400.00000
G1 X158.57500 Y107.75600 Z55.20000 E0.40692 F2400.00000
G1 X146.24400 Y107.75600 Z55.20000 E0.40692 F2400.00000
G1 X146.24400 Y105.04655 Z55.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1836
G0 X146.24400 Y107.75600 Z55.60000 F20000.00000
G0 X146.24400 Y144.24400 Z55.60000 F20000.00000
G0 X146.24400 Y144.24400 Z55.40000 F20000.00000
G0 X146.24400 Y144.24400 Z55.20000 F20000.00000
; Layers: 1837
G0 X146.24400 Y144.24400 Z55.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.57500 Y144.24400 Z55.20000 E0.40692 F2400.00000
G1 X158.57500 Y156.57500 Z55.20000 E0.40692 F2400.00000
G1 X146.24400 Y156.57500 Z55.20000 E0.40692 F2400.00000
G1 X146.24400 Y144.24400 Z55.20000 E0.40692 F2400.00000
G1 X148.95345 Y144.24400 Z55.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1838
G0 X146.24400 Y144.24400 Z55.60000 F20000.00000
G0 X109.75600 Y144.24400 Z55.60000 F20000.00000
G0 X109.75600 Y144.24400 Z55.40000 F20000.00000
G0 X109.75600 Y144.24400 Z55.20000 F20000.00000
; Layers: 1839
G0 X109.75600 Y144.24400 Z55.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.75600 Y156.57500 Z55.20000 E0.40692 F2400.00000
G1 X97.42500 Y156.57500 Z55.20000 E0.40692 F2400.00000
G1 X97.42500 Y144.24400 Z55.20000 E0.40692 F2400.00000
G1 X109.75600 Y144.24400 Z55.20000 E0.40692 F2400.00000
G1 X109.75600 Y146.95345 Z55.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1840
G0 X109.75600 Y144.24400 Z55.60000 F20000.00000
G0 X109.51300 Y107.51300 Z55.60000 F20000.00000
G0 X109.51300 Y107.51300 Z55.40000 F20000.00000
; Layers: 1841
G0 X109.51300 Y107.51300 Z55.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.18200 Y107.51300 Z55.40000 E0.40692 F2400.00000
G1 X97.18200 Y95.18200 Z55.40000 E0.40692 F2400.00000
G1 X109.51300 Y95.18200 Z55.40000 E0.40692 F2400.00000
G1 X109.51300 Y107.51300 Z55.40000 E0.40692 F2400.00000
G1 X106.80355 Y107.51300 Z55.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1842
G0 X109.51300 Y107.51300 Z55.80000 F20000.00000
G0 X146.48700 Y107.51300 Z55.80000 F20000.00000
G0 X146.48700 Y107.51300 Z55.60000 F20000.00000
G0 X146.48700 Y107.51300 Z55.40000 F20000.00000
; Layers: 1843
G0 X146.48700 Y107.51300 Z55.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.48700 Y95.18200 Z55.40000 E0.40692 F2400.00000
G1 X158.81799 Y95.18200 Z55.40000 E0.40692 F2400.00000
G1 X158.81799 Y107.51300 Z55.40000 E0.40692 F2400.00000
G1 X146.48700 Y107.51300 Z55.40000 E0.40692 F2400.00000
G1 X146.48700 Y104.80355 Z55.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1844
G0 X146.48700 Y107.51300 Z55.80000 F20000.00000
G0 X146.48700 Y144.48700 Z55.80000 F20000.00000
G0 X146.48700 Y144.48700 Z55.60000 F20000.00000
G0 X146.48700 Y144.48700 Z55.40000 F20000.00000
; Layers: 1845
G0 X146.48700 Y144.48700 Z55.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X158.81799 Y144.48700 Z55.40000 E0.40692 F2400.00000
G1 X158.81799 Y156.81799 Z55.40000 E0.40692 F2400.00000
G1 X146.48700 Y156.81799 Z55.40000 E0.40692 F2400.00000
G1 X146.48700 Y144.48700 Z55.40000 E0.40692 F2400.00000
G1 X149.19645 Y144.48700 Z55.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1846
G0 X146.48700 Y144.48700 Z55.80000 F20000.00000
G0 X109.51300 Y144.48700 Z55.80000 F20000.00000
G0 X109.51300 Y144.48700 Z55.60000 F20000.00000
G0 X109.51300 Y144.48700 Z55.40000 F20000.00000
; Layers: 1847
G0 X109.51300 Y144.48700 Z55.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.51300 Y156.81799 Z55.40000 E0.40692 F2400.00000
G1 X97.18200 Y156.81799 Z55.40000 E0.40692 F2400.00000
G1 X97.18200 Y144.48700 Z55.40000 E0.40692 F2400.00000
G1 X109.51300 Y144.48700 Z55.40000 E0.40692 F2400.00000
G1 X109.51300 Y147.19645 Z55.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1848
G0 X109.51300 Y144.48700 Z55.80000 F20000.00000
G0 X109.27000 Y107.27000 Z55.80000 F20000.00000
G0 X109.27000 Y107.27000 Z55.60000 F20000.00000
; Layers: 1849
G0 X109.27000 Y107.27000 Z55.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.93900 Y107.27000 Z55.60000 E0.40692 F2400.00000
G1 X96.93900 Y94.93900 Z55.60000 E0.40692 F2400.00000
G1 X109.27000 Y94.93900 Z55.60000 E0.40692 F2400.00000
G1 X109.27000 Y107.27000 Z55.60000 E0.40692 F2400.00000
G1 X106.56055 Y107.27000 Z55.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1850
G0 X109.27000 Y107.27000 Z56.00000 F20000.00000
G0 X146.73000 Y107.27000 Z56.00000 F20000.00000
G0 X146.73000 Y107.27000 Z55.80000 F20000.00000
G0 X146.73000 Y107.27000 Z55.60000 F20000.00000
; Layers: 1851
G0 X146.73000 Y107.27000 Z55.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.73000 Y94.93900 Z55.60000 E0.40692 F2400.00000
G1 X159.06100 Y94.93900 Z55.60000 E0.40692 F2400.00000
G1 X159.06100 Y107.27000 Z55.60000 E0.40692 F2400.00000
G1 X146.73000 Y107.27000 Z55.60000 E0.40692 F2400.00000
G1 X146.73000 Y104.56055 Z55.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1852
G0 X146.73000 Y107.27000 Z56.00000 F20000.00000
G0 X146.73000 Y144.73000 Z56.00000 F20000.00000
G0 X146.73000 Y144.73000 Z55.80000 F20000.00000
G0 X146.73000 Y144.73000 Z55.60000 F20000.00000
; Layers: 1853
G0 X146.73000 Y144.73000 Z55.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.06100 Y144.73000 Z55.60000 E0.40692 F2400.00000
G1 X159.06100 Y157.06100 Z55.60000 E0.40692 F2400.00000
G1 X146.73000 Y157.06100 Z55.60000 E0.40692 F2400.00000
G1 X146.73000 Y144.73000 Z55.60000 E0.40692 F2400.00000
G1 X149.43944 Y144.73000 Z55.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1854
G0 X146.73000 Y144.73000 Z56.00000 F20000.00000
G0 X109.27000 Y144.73000 Z56.00000 F20000.00000
G0 X109.27000 Y144.73000 Z55.80000 F20000.00000
G0 X109.27000 Y144.73000 Z55.60000 F20000.00000
; Layers: 1855
G0 X109.27000 Y144.73000 Z55.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.27000 Y157.06100 Z55.60000 E0.40692 F2400.00000
G1 X96.93900 Y157.06100 Z55.60000 E0.40692 F2400.00000
G1 X96.93900 Y144.73000 Z55.60000 E0.40692 F2400.00000
G1 X109.27000 Y144.73000 Z55.60000 E0.40692 F2400.00000
G1 X109.27000 Y147.43944 Z55.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1856
G0 X109.27000 Y144.73000 Z56.00000 F20000.00000
G0 X109.02700 Y107.02700 Z56.00000 F20000.00000
G0 X109.02700 Y107.02700 Z55.80000 F20000.00000
; Layers: 1857
G0 X109.02700 Y107.02700 Z55.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.69600 Y107.02700 Z55.80000 E0.40692 F2400.00000
G1 X96.69600 Y94.69600 Z55.80000 E0.40692 F2400.00000
G1 X109.02700 Y94.69600 Z55.80000 E0.40692 F2400.00000
G1 X109.02700 Y107.02700 Z55.80000 E0.40692 F2400.00000
G1 X106.31755 Y107.02700 Z55.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1858
G0 X109.02700 Y107.02700 Z56.20000 F20000.00000
G0 X146.97301 Y107.02700 Z56.20000 F20000.00000
G0 X146.97301 Y107.02700 Z56.00000 F20000.00000
G0 X146.97301 Y107.02700 Z55.80000 F20000.00000
; Layers: 1859
G0 X146.97301 Y107.02700 Z55.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.97301 Y94.69600 Z55.80000 E0.40692 F2400.00000
G1 X159.30400 Y94.69600 Z55.80000 E0.40692 F2400.00000
G1 X159.30400 Y107.02700 Z55.80000 E0.40692 F2400.00000
G1 X146.97301 Y107.02700 Z55.80000 E0.40692 F2400.00000
G1 X146.97301 Y104.31755 Z55.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1860
G0 X146.97301 Y107.02700 Z56.20000 F20000.00000
G0 X146.97301 Y144.97301 Z56.20000 F20000.00000
G0 X146.97301 Y144.97301 Z56.00000 F20000.00000
G0 X146.97301 Y144.97301 Z55.80000 F20000.00000
; Layers: 1861
G0 X146.97301 Y144.97301 Z55.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.30400 Y144.97301 Z55.80000 E0.40692 F2400.00000
G1 X159.30400 Y157.30400 Z55.80000 E0.40692 F2400.00000
G1 X146.97301 Y157.30400 Z55.80000 E0.40692 F2400.00000
G1 X146.97301 Y144.97301 Z55.80000 E0.40692 F2400.00000
G1 X149.68245 Y144.97301 Z55.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1862
G0 X146.97301 Y144.97301 Z56.20000 F20000.00000
G0 X109.02700 Y144.97301 Z56.20000 F20000.00000
G0 X109.02700 Y144.97301 Z56.00000 F20000.00000
G0 X109.02700 Y144.97301 Z55.80000 F20000.00000
; Layers: 1863
G0 X109.02700 Y144.97301 Z55.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X109.02700 Y157.30400 Z55.80000 E0.40692 F2400.00000
G1 X96.69600 Y157.30400 Z55.80000 E0.40692 F2400.00000
G1 X96.69600 Y144.97301 Z55.80000 E0.40692 F2400.00000
G1 X109.02700 Y144.97301 Z55.80000 E0.40692 F2400.00000
G1 X109.02700 Y147.68245 Z55.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1864
G0 X109.02700 Y144.97301 Z56.20000 F20000.00000
G0 X108.78400 Y106.78400 Z56.20000 F20000.00000
G0 X108.78400 Y106.78400 Z56.00000 F20000.00000
; Layers: 1865
G0 X108.78400 Y106.78400 Z56.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.45300 Y106.78400 Z56.00000 E0.40692 F2400.00000
G1 X96.45300 Y94.45300 Z56.00000 E0.40692 F2400.00000
G1 X108.78400 Y94.45300 Z56.00000 E0.40692 F2400.00000
G1 X108.78400 Y106.78400 Z56.00000 E0.40692 F2400.00000
G1 X106.07455 Y106.78400 Z56.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1866
G0 X108.78400 Y106.78400 Z56.40000 F20000.00000
G0 X147.21600 Y106.78400 Z56.40000 F20000.00000
G0 X147.21600 Y106.78400 Z56.20000 F20000.00000
G0 X147.21600 Y106.78400 Z56.00000 F20000.00000
; Layers: 1867
G0 X147.21600 Y106.78400 Z56.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.21600 Y94.45300 Z56.00000 E0.40692 F2400.00000
G1 X159.54700 Y94.45300 Z56.00000 E0.40692 F2400.00000
G1 X159.54700 Y106.78400 Z56.00000 E0.40692 F2400.00000
G1 X147.21600 Y106.78400 Z56.00000 E0.40692 F2400.00000
G1 X147.21600 Y104.07455 Z56.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1868
G0 X147.21600 Y106.78400 Z56.40000 F20000.00000
G0 X147.21600 Y145.21600 Z56.40000 F20000.00000
G0 X147.21600 Y145.21600 Z56.20000 F20000.00000
G0 X147.21600 Y145.21600 Z56.00000 F20000.00000
; Layers: 1869
G0 X147.21600 Y145.21600 Z56.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.54700 Y145.21600 Z56.00000 E0.40692 F2400.00000
G1 X159.54700 Y157.54700 Z56.00000 E0.40692 F2400.00000
G1 X147.21600 Y157.54700 Z56.00000 E0.40692 F2400.00000
G1 X147.21600 Y145.21600 Z56.00000 E0.40692 F2400.00000
G1 X149.92545 Y145.21600 Z56.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1870
G0 X147.21600 Y145.21600 Z56.40000 F20000.00000
G0 X108.78400 Y145.21600 Z56.40000 F20000.00000
G0 X108.78400 Y145.21600 Z56.20000 F20000.00000
G0 X108.78400 Y145.21600 Z56.00000 F20000.00000
; Layers: 1871
G0 X108.78400 Y145.21600 Z56.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.78400 Y157.54700 Z56.00000 E0.40692 F2400.00000
G1 X96.45300 Y157.54700 Z56.00000 E0.40692 F2400.00000
G1 X96.45300 Y145.21600 Z56.00000 E0.40692 F2400.00000
G1 X108.78400 Y145.21600 Z56.00000 E0.40692 F2400.00000
G1 X108.78400 Y147.92545 Z56.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1872
G0 X108.78400 Y145.21600 Z56.40000 F20000.00000
G0 X108.54100 Y106.54100 Z56.40000 F20000.00000
G0 X108.54100 Y106.54100 Z56.20000 F20000.00000
; Layers: 1873
G0 X108.54100 Y106.54100 Z56.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.21000 Y106.54100 Z56.20000 E0.40692 F2400.00000
G1 X96.21000 Y94.21000 Z56.20000 E0.40692 F2400.00000
G1 X108.54100 Y94.21000 Z56.20000 E0.40692 F2400.00000
G1 X108.54100 Y106.54100 Z56.20000 E0.40692 F2400.00000
G1 X105.83155 Y106.54100 Z56.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1874
G0 X108.54100 Y106.54100 Z56.60000 F20000.00000
G0 X147.45900 Y106.54100 Z56.60000 F20000.00000
G0 X147.45900 Y106.54100 Z56.40000 F20000.00000
G0 X147.45900 Y106.54100 Z56.20000 F20000.00000
; Layers: 1875
G0 X147.45900 Y106.54100 Z56.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.45900 Y94.21000 Z56.20000 E0.40692 F2400.00000
G1 X159.78999 Y94.21000 Z56.20000 E0.40692 F2400.00000
G1 X159.78999 Y106.54100 Z56.20000 E0.40692 F2400.00000
G1 X147.45900 Y106.54100 Z56.20000 E0.40692 F2400.00000
G1 X147.45900 Y103.83155 Z56.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1876
G0 X147.45900 Y106.54100 Z56.60000 F20000.00000
G0 X147.45900 Y145.45900 Z56.60000 F20000.00000
G0 X147.45900 Y145.45900 Z56.40000 F20000.00000
G0 X147.45900 Y145.45900 Z56.20000 F20000.00000
; Layers: 1877
G0 X147.45900 Y145.45900 Z56.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X159.78999 Y145.45900 Z56.20000 E0.40692 F2400.00000
G1 X159.78999 Y157.78999 Z56.20000 E0.40692 F2400.00000
G1 X147.45900 Y157.78999 Z56.20000 E0.40692 F2400.00000
G1 X147.45900 Y145.45900 Z56.20000 E0.40692 F2400.00000
G1 X150.16845 Y145.45900 Z56.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1878
G0 X147.45900 Y145.45900 Z56.60000 F20000.00000
G0 X108.54100 Y145.45900 Z56.60000 F20000.00000
G0 X108.54100 Y145.45900 Z56.40000 F20000.00000
G0 X108.54100 Y145.45900 Z56.20000 F20000.00000
; Layers: 1879
G0 X108.54100 Y145.45900 Z56.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.54100 Y157.78999 Z56.20000 E0.40692 F2400.00000
G1 X96.21000 Y157.78999 Z56.20000 E0.40692 F2400.00000
G1 X96.21000 Y145.45900 Z56.20000 E0.40692 F2400.00000
G1 X108.54100 Y145.45900 Z56.20000 E0.40692 F2400.00000
G1 X108.54100 Y148.16845 Z56.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1880
G0 X108.54100 Y145.45900 Z56.60000 F20000.00000
G0 X108.29800 Y106.29800 Z56.60000 F20000.00000
G0 X108.29800 Y106.29800 Z56.40000 F20000.00000
; Layers: 1881
G0 X108.29800 Y106.29800 Z56.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.96700 Y106.29800 Z56.40000 E0.40692 F2400.00000
G1 X95.96700 Y93.96700 Z56.40000 E0.40692 F2400.00000
G1 X108.29800 Y93.96700 Z56.40000 E0.40692 F2400.00000
G1 X108.29800 Y106.29800 Z56.40000 E0.40692 F2400.00000
G1 X105.58855 Y106.29800 Z56.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1882
G0 X108.29800 Y106.29800 Z56.80000 F20000.00000
G0 X147.70200 Y106.29800 Z56.80000 F20000.00000
G0 X147.70200 Y106.29800 Z56.60000 F20000.00000
G0 X147.70200 Y106.29800 Z56.40000 F20000.00000
; Layers: 1883
G0 X147.70200 Y106.29800 Z56.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.70200 Y93.96700 Z56.40000 E0.40692 F2400.00000
G1 X160.03300 Y93.96700 Z56.40000 E0.40692 F2400.00000
G1 X160.03300 Y106.29800 Z56.40000 E0.40692 F2400.00000
G1 X147.70200 Y106.29800 Z56.40000 E0.40692 F2400.00000
G1 X147.70200 Y103.58855 Z56.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1884
G0 X147.70200 Y106.29800 Z56.80000 F20000.00000
G0 X147.70200 Y145.70200 Z56.80000 F20000.00000
G0 X147.70200 Y145.70200 Z56.60000 F20000.00000
G0 X147.70200 Y145.70200 Z56.40000 F20000.00000
; Layers: 1885
G0 X147.70200 Y145.70200 Z56.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.03300 Y145.70200 Z56.40000 E0.40692 F2400.00000
G1 X160.03300 Y158.03300 Z56.40000 E0.40692 F2400.00000
G1 X147.70200 Y158.03300 Z56.40000 E0.40692 F2400.00000
G1 X147.70200 Y145.70200 Z56.40000 E0.40692 F2400.00000
G1 X150.41144 Y145.70200 Z56.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1886
G0 X147.70200 Y145.70200 Z56.80000 F20000.00000
G0 X108.29800 Y145.70200 Z56.80000 F20000.00000
G0 X108.29800 Y145.70200 Z56.60000 F20000.00000
G0 X108.29800 Y145.70200 Z56.40000 F20000.00000
; Layers: 1887
G0 X108.29800 Y145.70200 Z56.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.29800 Y158.03300 Z56.40000 E0.40692 F2400.00000
G1 X95.96700 Y158.03300 Z56.40000 E0.40692 F2400.00000
G1 X95.96700 Y145.70200 Z56.40000 E0.40692 F2400.00000
G1 X108.29800 Y145.70200 Z56.40000 E0.40692 F2400.00000
G1 X108.29800 Y148.41144 Z56.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1888
G0 X108.29800 Y145.70200 Z56.80000 F20000.00000
G0 X108.05500 Y106.05500 Z56.80000 F20000.00000
G0 X108.05500 Y106.05500 Z56.60000 F20000.00000
; Layers: 1889
G0 X108.05500 Y106.05500 Z56.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.72400 Y106.05500 Z56.60000 E0.40692 F2400.00000
G1 X95.72400 Y93.72400 Z56.60000 E0.40692 F2400.00000
G1 X108.05500 Y93.72400 Z56.60000 E0.40692 F2400.00000
G1 X108.05500 Y106.05500 Z56.60000 E0.40692 F2400.00000
G1 X105.34555 Y106.05500 Z56.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1890
G0 X108.05500 Y106.05500 Z57.00000 F20000.00000
G0 X147.94501 Y106.05500 Z57.00000 F20000.00000
G0 X147.94501 Y106.05500 Z56.80000 F20000.00000
G0 X147.94501 Y106.05500 Z56.60000 F20000.00000
; Layers: 1891
G0 X147.94501 Y106.05500 Z56.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.94501 Y93.72400 Z56.60000 E0.40692 F2400.00000
G1 X160.27600 Y93.72400 Z56.60000 E0.40692 F2400.00000
G1 X160.27600 Y106.05500 Z56.60000 E0.40692 F2400.00000
G1 X147.94501 Y106.05500 Z56.60000 E0.40692 F2400.00000
G1 X147.94501 Y103.34555 Z56.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1892
G0 X147.94501 Y106.05500 Z57.00000 F20000.00000
G0 X147.94501 Y145.94501 Z57.00000 F20000.00000
G0 X147.94501 Y145.94501 Z56.80000 F20000.00000
G0 X147.94501 Y145.94501 Z56.60000 F20000.00000
; Layers: 1893
G0 X147.94501 Y145.94501 Z56.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.27600 Y145.94501 Z56.60000 E0.40692 F2400.00000
G1 X160.27600 Y158.27600 Z56.60000 E0.40692 F2400.00000
G1 X147.94501 Y158.27600 Z56.60000 E0.40692 F2400.00000
G1 X147.94501 Y145.94501 Z56.60000 E0.40692 F2400.00000
G1 X150.65445 Y145.94501 Z56.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1894
G0 X147.94501 Y145.94501 Z57.00000 F20000.00000
G0 X108.05500 Y145.94501 Z57.00000 F20000.00000
G0 X108.05500 Y145.94501 Z56.80000 F20000.00000
G0 X108.05500 Y145.94501 Z56.60000 F20000.00000
; Layers: 1895
G0 X108.05500 Y145.94501 Z56.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X108.05500 Y158.27600 Z56.60000 E0.40692 F2400.00000
G1 X95.72400 Y158.27600 Z56.60000 E0.40692 F2400.00000
G1 X95.72400 Y145.94501 Z56.60000 E0.40692 F2400.00000
G1 X108.05500 Y145.94501 Z56.60000 E0.40692 F2400.00000
G1 X108.05500 Y148.65445 Z56.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1896
G0 X108.05500 Y145.94501 Z57.00000 F20000.00000
G0 X107.81200 Y105.81200 Z57.00000 F20000.00000
G0 X107.81200 Y105.81200 Z56.80000 F20000.00000
; Layers: 1897
G0 X107.81200 Y105.81200 Z56.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.48100 Y105.81200 Z56.80000 E0.40692 F2400.00000
G1 X95.48100 Y93.48100 Z56.80000 E0.40692 F2400.00000
G1 X107.81200 Y93.48100 Z56.80000 E0.40692 F2400.00000
G1 X107.81200 Y105.81200 Z56.80000 E0.40692 F2400.00000
G1 X105.10255 Y105.81200 Z56.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1898
G0 X107.81200 Y105.81200 Z57.20000 F20000.00000
G0 X148.18800 Y105.81200 Z57.20000 F20000.00000
G0 X148.18800 Y105.81200 Z57.00000 F20000.00000
G0 X148.18800 Y105.81200 Z56.80000 F20000.00000
; Layers: 1899
G0 X148.18800 Y105.81200 Z56.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.18800 Y93.48100 Z56.80000 E0.40692 F2400.00000
G1 X160.51900 Y93.48100 Z56.80000 E0.40692 F2400.00000
G1 X160.51900 Y105.81200 Z56.80000 E0.40692 F2400.00000
G1 X148.18800 Y105.81200 Z56.80000 E0.40692 F2400.00000
G1 X148.18800 Y103.10255 Z56.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1900
G0 X148.18800 Y105.81200 Z57.20000 F20000.00000
G0 X148.18800 Y146.18800 Z57.20000 F20000.00000
G0 X148.18800 Y146.18800 Z57.00000 F20000.00000
G0 X148.18800 Y146.18800 Z56.80000 F20000.00000
; Layers: 1901
G0 X148.18800 Y146.18800 Z56.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.51900 Y146.18800 Z56.80000 E0.40692 F2400.00000
G1 X160.51900 Y158.51900 Z56.80000 E0.40692 F2400.00000
G1 X148.18800 Y158.51900 Z56.80000 E0.40692 F2400.00000
G1 X148.18800 Y146.18800 Z56.80000 E0.40692 F2400.00000
G1 X150.89745 Y146.18800 Z56.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1902
G0 X148.18800 Y146.18800 Z57.20000 F20000.00000
G0 X107.81200 Y146.18800 Z57.20000 F20000.00000
G0 X107.81200 Y146.18800 Z57.00000 F20000.00000
G0 X107.81200 Y146.18800 Z56.80000 F20000.00000
; Layers: 1903
G0 X107.81200 Y146.18800 Z56.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.81200 Y158.51900 Z56.80000 E0.40692 F2400.00000
G1 X95.48100 Y158.51900 Z56.80000 E0.40692 F2400.00000
G1 X95.48100 Y146.18800 Z56.80000 E0.40692 F2400.00000
G1 X107.81200 Y146.18800 Z56.80000 E0.40692 F2400.00000
G1 X107.81200 Y148.89745 Z56.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1904
G0 X107.81200 Y146.18800 Z57.20000 F20000.00000
G0 X107.56900 Y105.56900 Z57.20000 F20000.00000
G0 X107.56900 Y105.56900 Z57.00000 F20000.00000
; Layers: 1905
G0 X107.56900 Y105.56900 Z57.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.23900 Y105.56900 Z57.00000 E0.40689 F2400.00000
G1 X95.23900 Y93.23900 Z57.00000 E0.40689 F2400.00000
G1 X107.56900 Y93.23900 Z57.00000 E0.40689 F2400.00000
G1 X107.56900 Y105.56900 Z57.00000 E0.40689 F2400.00000
G1 X104.85955 Y105.56900 Z57.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1906
G0 X107.56900 Y105.56900 Z57.40000 F20000.00000
G0 X148.43100 Y105.56900 Z57.40000 F20000.00000
G0 X148.43100 Y105.56900 Z57.20000 F20000.00000
G0 X148.43100 Y105.56900 Z57.00000 F20000.00000
; Layers: 1907
G0 X148.43100 Y105.56900 Z57.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.43100 Y93.23900 Z57.00000 E0.40689 F2400.00000
G1 X160.76100 Y93.23900 Z57.00000 E0.40689 F2400.00000
G1 X160.76100 Y105.56900 Z57.00000 E0.40689 F2400.00000
G1 X148.43100 Y105.56900 Z57.00000 E0.40689 F2400.00000
G1 X148.43100 Y102.85955 Z57.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1908
G0 X148.43100 Y105.56900 Z57.40000 F20000.00000
G0 X148.43100 Y146.43100 Z57.40000 F20000.00000
G0 X148.43100 Y146.43100 Z57.20000 F20000.00000
G0 X148.43100 Y146.43100 Z57.00000 F20000.00000
; Layers: 1909
G0 X148.43100 Y146.43100 Z57.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X160.76100 Y146.43100 Z57.00000 E0.40689 F2400.00000
G1 X160.76100 Y158.76100 Z57.00000 E0.40689 F2400.00000
G1 X148.43100 Y158.76100 Z57.00000 E0.40689 F2400.00000
G1 X148.43100 Y146.43100 Z57.00000 E0.40689 F2400.00000
G1 X151.14045 Y146.43100 Z57.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1910
G0 X148.43100 Y146.43100 Z57.40000 F20000.00000
G0 X107.56900 Y146.43100 Z57.40000 F20000.00000
G0 X107.56900 Y146.43100 Z57.20000 F20000.00000
G0 X107.56900 Y146.43100 Z57.00000 F20000.00000
; Layers: 1911
G0 X107.56900 Y146.43100 Z57.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.56900 Y158.76100 Z57.00000 E0.40689 F2400.00000
G1 X95.23900 Y158.76100 Z57.00000 E0.40689 F2400.00000
G1 X95.23900 Y146.43100 Z57.00000 E0.40689 F2400.00000
G1 X107.56900 Y146.43100 Z57.00000 E0.40689 F2400.00000
G1 X107.56900 Y149.14045 Z57.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1912
G0 X107.56900 Y146.43100 Z57.40000 F20000.00000
G0 X107.32600 Y105.32600 Z57.40000 F20000.00000
G0 X107.32600 Y105.32600 Z57.20000 F20000.00000
; Layers: 1913
G0 X107.32600 Y105.32600 Z57.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.99600 Y105.32600 Z57.20000 E0.40689 F2400.00000
G1 X94.99600 Y92.99600 Z57.20000 E0.40689 F2400.00000
G1 X107.32600 Y92.99600 Z57.20000 E0.40689 F2400.00000
G1 X107.32600 Y105.32600 Z57.20000 E0.40689 F2400.00000
G1 X104.61655 Y105.32600 Z57.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1914
G0 X107.32600 Y105.32600 Z57.60000 F20000.00000
G0 X148.67400 Y105.32600 Z57.60000 F20000.00000
G0 X148.67400 Y105.32600 Z57.40000 F20000.00000
G0 X148.67400 Y105.32600 Z57.20000 F20000.00000
; Layers: 1915
G0 X148.67400 Y105.32600 Z57.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.67400 Y92.99600 Z57.20000 E0.40689 F2400.00000
G1 X161.00400 Y92.99600 Z57.20000 E0.40689 F2400.00000
G1 X161.00400 Y105.32600 Z57.20000 E0.40689 F2400.00000
G1 X148.67400 Y105.32600 Z57.20000 E0.40689 F2400.00000
G1 X148.67400 Y102.61655 Z57.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1916
G0 X148.67400 Y105.32600 Z57.60000 F20000.00000
G0 X148.67400 Y146.67400 Z57.60000 F20000.00000
G0 X148.67400 Y146.67400 Z57.40000 F20000.00000
G0 X148.67400 Y146.67400 Z57.20000 F20000.00000
; Layers: 1917
G0 X148.67400 Y146.67400 Z57.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.00400 Y146.67400 Z57.20000 E0.40689 F2400.00000
G1 X161.00400 Y159.00400 Z57.20000 E0.40689 F2400.00000
G1 X148.67400 Y159.00400 Z57.20000 E0.40689 F2400.00000
G1 X148.67400 Y146.67400 Z57.20000 E0.40689 F2400.00000
G1 X151.38344 Y146.67400 Z57.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1918
G0 X148.67400 Y146.67400 Z57.60000 F20000.00000
G0 X107.32600 Y146.67400 Z57.60000 F20000.00000
G0 X107.32600 Y146.67400 Z57.40000 F20000.00000
G0 X107.32600 Y146.67400 Z57.20000 F20000.00000
; Layers: 1919
G0 X107.32600 Y146.67400 Z57.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.32600 Y159.00400 Z57.20000 E0.40689 F2400.00000
G1 X94.99600 Y159.00400 Z57.20000 E0.40689 F2400.00000
G1 X94.99600 Y146.67400 Z57.20000 E0.40689 F2400.00000
G1 X107.32600 Y146.67400 Z57.20000 E0.40689 F2400.00000
G1 X107.32600 Y149.38344 Z57.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1920
G0 X107.32600 Y146.67400 Z57.60000 F20000.00000
G0 X107.08400 Y105.08400 Z57.60000 F20000.00000
G0 X107.08400 Y105.08400 Z57.40000 F20000.00000
; Layers: 1921
G0 X107.08400 Y105.08400 Z57.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.75300 Y105.08400 Z57.40000 E0.40692 F2400.00000
G1 X94.75300 Y92.75300 Z57.40000 E0.40692 F2400.00000
G1 X107.08400 Y92.75300 Z57.40000 E0.40692 F2400.00000
G1 X107.08400 Y105.08400 Z57.40000 E0.40692 F2400.00000
G1 X104.37455 Y105.08400 Z57.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1922
G0 X107.08400 Y105.08400 Z57.80000 F20000.00000
G0 X148.91600 Y105.08400 Z57.80000 F20000.00000
G0 X148.91600 Y105.08400 Z57.60000 F20000.00000
G0 X148.91600 Y105.08400 Z57.40000 F20000.00000
; Layers: 1923
G0 X148.91600 Y105.08400 Z57.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.91600 Y92.75300 Z57.40000 E0.40692 F2400.00000
G1 X161.24699 Y92.75300 Z57.40000 E0.40692 F2400.00000
G1 X161.24699 Y105.08400 Z57.40000 E0.40692 F2400.00000
G1 X148.91600 Y105.08400 Z57.40000 E0.40692 F2400.00000
G1 X148.91600 Y102.37455 Z57.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1924
G0 X148.91600 Y105.08400 Z57.80000 F20000.00000
G0 X148.91600 Y146.91600 Z57.80000 F20000.00000
G0 X148.91600 Y146.91600 Z57.60000 F20000.00000
G0 X148.91600 Y146.91600 Z57.40000 F20000.00000
; Layers: 1925
G0 X148.91600 Y146.91600 Z57.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.24699 Y146.91600 Z57.40000 E0.40692 F2400.00000
G1 X161.24699 Y159.24699 Z57.40000 E0.40692 F2400.00000
G1 X148.91600 Y159.24699 Z57.40000 E0.40692 F2400.00000
G1 X148.91600 Y146.91600 Z57.40000 E0.40692 F2400.00000
G1 X151.62545 Y146.91600 Z57.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1926
G0 X148.91600 Y146.91600 Z57.80000 F20000.00000
G0 X107.08400 Y146.91600 Z57.80000 F20000.00000
G0 X107.08400 Y146.91600 Z57.60000 F20000.00000
G0 X107.08400 Y146.91600 Z57.40000 F20000.00000
; Layers: 1927
G0 X107.08400 Y146.91600 Z57.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X107.08400 Y159.24699 Z57.40000 E0.40692 F2400.00000
G1 X94.75300 Y159.24699 Z57.40000 E0.40692 F2400.00000
G1 X94.75300 Y146.91600 Z57.40000 E0.40692 F2400.00000
G1 X107.08400 Y146.91600 Z57.40000 E0.40692 F2400.00000
G1 X107.08400 Y149.62545 Z57.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1928
G0 X107.08400 Y146.91600 Z57.80000 F20000.00000
G0 X106.84100 Y104.84100 Z57.80000 F20000.00000
G0 X106.84100 Y104.84100 Z57.60000 F20000.00000
; Layers: 1929
G0 X106.84100 Y104.84100 Z57.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.51000 Y104.84100 Z57.60000 E0.40692 F2400.00000
G1 X94.51000 Y92.51000 Z57.60000 E0.40692 F2400.00000
G1 X106.84100 Y92.51000 Z57.60000 E0.40692 F2400.00000
G1 X106.84100 Y104.84100 Z57.60000 E0.40692 F2400.00000
G1 X104.13156 Y104.84100 Z57.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1930
G0 X106.84100 Y104.84100 Z58.00000 F20000.00000
G0 X149.15900 Y104.84100 Z58.00000 F20000.00000
G0 X149.15900 Y104.84100 Z57.80000 F20000.00000
G0 X149.15900 Y104.84100 Z57.60000 F20000.00000
; Layers: 1931
G0 X149.15900 Y104.84100 Z57.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.15900 Y92.51000 Z57.60000 E0.40692 F2400.00000
G1 X161.49001 Y92.51000 Z57.60000 E0.40692 F2400.00000
G1 X161.49001 Y104.84100 Z57.60000 E0.40692 F2400.00000
G1 X149.15900 Y104.84100 Z57.60000 E0.40692 F2400.00000
G1 X149.15900 Y102.13156 Z57.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1932
G0 X149.15900 Y104.84100 Z58.00000 F20000.00000
G0 X149.15900 Y147.15900 Z58.00000 F20000.00000
G0 X149.15900 Y147.15900 Z57.80000 F20000.00000
G0 X149.15900 Y147.15900 Z57.60000 F20000.00000
; Layers: 1933
G0 X149.15900 Y147.15900 Z57.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.49001 Y147.15900 Z57.60000 E0.40692 F2400.00000
G1 X161.49001 Y159.49001 Z57.60000 E0.40692 F2400.00000
G1 X149.15900 Y159.49001 Z57.60000 E0.40692 F2400.00000
G1 X149.15900 Y147.15900 Z57.60000 E0.40692 F2400.00000
G1 X151.86844 Y147.15900 Z57.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1934
G0 X149.15900 Y147.15900 Z58.00000 F20000.00000
G0 X106.84100 Y147.15900 Z58.00000 F20000.00000
G0 X106.84100 Y147.15900 Z57.80000 F20000.00000
G0 X106.84100 Y147.15900 Z57.60000 F20000.00000
; Layers: 1935
G0 X106.84100 Y147.15900 Z57.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.84100 Y159.49001 Z57.60000 E0.40692 F2400.00000
G1 X94.51000 Y159.49001 Z57.60000 E0.40692 F2400.00000
G1 X94.51000 Y147.15900 Z57.60000 E0.40692 F2400.00000
G1 X106.84100 Y147.15900 Z57.60000 E0.40692 F2400.00000
G1 X106.84100 Y149.86844 Z57.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1936
G0 X106.84100 Y147.15900 Z58.00000 F20000.00000
G0 X106.59800 Y104.59800 Z58.00000 F20000.00000
G0 X106.59800 Y104.59800 Z57.80000 F20000.00000
; Layers: 1937
G0 X106.59800 Y104.59800 Z57.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.26800 Y104.59800 Z57.80000 E0.40689 F2400.00000
G1 X94.26800 Y92.26800 Z57.80000 E0.40689 F2400.00000
G1 X106.59800 Y92.26800 Z57.80000 E0.40689 F2400.00000
G1 X106.59800 Y104.59800 Z57.80000 E0.40689 F2400.00000
G1 X103.88855 Y104.59800 Z57.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1938
G0 X106.59800 Y104.59800 Z58.20000 F20000.00000
G0 X149.40199 Y104.59800 Z58.20000 F20000.00000
G0 X149.40199 Y104.59800 Z58.00000 F20000.00000
G0 X149.40199 Y104.59800 Z57.80000 F20000.00000
; Layers: 1939
G0 X149.40199 Y104.59800 Z57.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.40199 Y92.26800 Z57.80000 E0.40689 F2400.00000
G1 X161.73199 Y92.26800 Z57.80000 E0.40689 F2400.00000
G1 X161.73199 Y104.59800 Z57.80000 E0.40689 F2400.00000
G1 X149.40199 Y104.59800 Z57.80000 E0.40689 F2400.00000
G1 X149.40199 Y101.88855 Z57.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1940
G0 X149.40199 Y104.59800 Z58.20000 F20000.00000
G0 X149.40199 Y147.40199 Z58.20000 F20000.00000
G0 X149.40199 Y147.40199 Z58.00000 F20000.00000
G0 X149.40199 Y147.40199 Z57.80000 F20000.00000
; Layers: 1941
G0 X149.40199 Y147.40199 Z57.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.73199 Y147.40199 Z57.80000 E0.40689 F2400.00000
G1 X161.73199 Y159.73199 Z57.80000 E0.40689 F2400.00000
G1 X149.40199 Y159.73199 Z57.80000 E0.40689 F2400.00000
G1 X149.40199 Y147.40199 Z57.80000 E0.40689 F2400.00000
G1 X152.11144 Y147.40199 Z57.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1942
G0 X149.40199 Y147.40199 Z58.20000 F20000.00000
G0 X106.59800 Y147.40199 Z58.20000 F20000.00000
G0 X106.59800 Y147.40199 Z58.00000 F20000.00000
G0 X106.59800 Y147.40199 Z57.80000 F20000.00000
; Layers: 1943
G0 X106.59800 Y147.40199 Z57.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.59800 Y159.73199 Z57.80000 E0.40689 F2400.00000
G1 X94.26800 Y159.73199 Z57.80000 E0.40689 F2400.00000
G1 X94.26800 Y147.40199 Z57.80000 E0.40689 F2400.00000
G1 X106.59800 Y147.40199 Z57.80000 E0.40689 F2400.00000
G1 X106.59800 Y150.11144 Z57.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1944
G0 X106.59800 Y147.40199 Z58.20000 F20000.00000
G0 X106.35500 Y104.35500 Z58.20000 F20000.00000
G0 X106.35500 Y104.35500 Z58.00000 F20000.00000
; Layers: 1945
G0 X106.35500 Y104.35500 Z58.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.02500 Y104.35500 Z58.00000 E0.40689 F2400.00000
G1 X94.02500 Y92.02500 Z58.00000 E0.40689 F2400.00000
G1 X106.35500 Y92.02500 Z58.00000 E0.40689 F2400.00000
G1 X106.35500 Y104.35500 Z58.00000 E0.40689 F2400.00000
G1 X103.64556 Y104.35500 Z58.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1946
G0 X106.35500 Y104.35500 Z58.40000 F20000.00000
G0 X149.64500 Y104.35500 Z58.40000 F20000.00000
G0 X149.64500 Y104.35500 Z58.20000 F20000.00000
G0 X149.64500 Y104.35500 Z58.00000 F20000.00000
; Layers: 1947
G0 X149.64500 Y104.35500 Z58.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.64500 Y92.02500 Z58.00000 E0.40689 F2400.00000
G1 X161.97501 Y92.02500 Z58.00000 E0.40689 F2400.00000
G1 X161.97501 Y104.35500 Z58.00000 E0.40689 F2400.00000
G1 X149.64500 Y104.35500 Z58.00000 E0.40689 F2400.00000
G1 X149.64500 Y101.64556 Z58.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1948
G0 X149.64500 Y104.35500 Z58.40000 F20000.00000
G0 X149.64500 Y147.64500 Z58.40000 F20000.00000
G0 X149.64500 Y147.64500 Z58.20000 F20000.00000
G0 X149.64500 Y147.64500 Z58.00000 F20000.00000
; Layers: 1949
G0 X149.64500 Y147.64500 Z58.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X161.97501 Y147.64500 Z58.00000 E0.40689 F2400.00000
G1 X161.97501 Y159.97501 Z58.00000 E0.40689 F2400.00000
G1 X149.64500 Y159.97501 Z58.00000 E0.40689 F2400.00000
G1 X149.64500 Y147.64500 Z58.00000 E0.40689 F2400.00000
G1 X152.35445 Y147.64500 Z58.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1950
G0 X149.64500 Y147.64500 Z58.40000 F20000.00000
G0 X106.35500 Y147.64500 Z58.40000 F20000.00000
G0 X106.35500 Y147.64500 Z58.20000 F20000.00000
G0 X106.35500 Y147.64500 Z58.00000 F20000.00000
; Layers: 1951
G0 X106.35500 Y147.64500 Z58.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.35500 Y159.97501 Z58.00000 E0.40689 F2400.00000
G1 X94.02500 Y159.97501 Z58.00000 E0.40689 F2400.00000
G1 X94.02500 Y147.64500 Z58.00000 E0.40689 F2400.00000
G1 X106.35500 Y147.64500 Z58.00000 E0.40689 F2400.00000
G1 X106.35500 Y150.35445 Z58.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1952
G0 X106.35500 Y147.64500 Z58.40000 F20000.00000
G0 X106.11200 Y104.11200 Z58.40000 F20000.00000
G0 X106.11200 Y104.11200 Z58.20000 F20000.00000
; Layers: 1953
G0 X106.11200 Y104.11200 Z58.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.78200 Y104.11200 Z58.20000 E0.40689 F2400.00000
G1 X93.78200 Y91.78200 Z58.20000 E0.40689 F2400.00000
G1 X106.11200 Y91.78200 Z58.20000 E0.40689 F2400.00000
G1 X106.11200 Y104.11200 Z58.20000 E0.40689 F2400.00000
G1 X103.40255 Y104.11200 Z58.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1954
G0 X106.11200 Y104.11200 Z58.60000 F20000.00000
G0 X149.88800 Y104.11200 Z58.60000 F20000.00000
G0 X149.88800 Y104.11200 Z58.40000 F20000.00000
G0 X149.88800 Y104.11200 Z58.20000 F20000.00000
; Layers: 1955
G0 X149.88800 Y104.11200 Z58.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.88800 Y91.78200 Z58.20000 E0.40689 F2400.00000
G1 X162.21800 Y91.78200 Z58.20000 E0.40689 F2400.00000
G1 X162.21800 Y104.11200 Z58.20000 E0.40689 F2400.00000
G1 X149.88800 Y104.11200 Z58.20000 E0.40689 F2400.00000
G1 X149.88800 Y101.40255 Z58.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1956
G0 X149.88800 Y104.11200 Z58.60000 F20000.00000
G0 X149.88800 Y147.88800 Z58.60000 F20000.00000
G0 X149.88800 Y147.88800 Z58.40000 F20000.00000
G0 X149.88800 Y147.88800 Z58.20000 F20000.00000
; Layers: 1957
G0 X149.88800 Y147.88800 Z58.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.21800 Y147.88800 Z58.20000 E0.40689 F2400.00000
G1 X162.21800 Y160.21800 Z58.20000 E0.40689 F2400.00000
G1 X149.88800 Y160.21800 Z58.20000 E0.40689 F2400.00000
G1 X149.88800 Y147.88800 Z58.20000 E0.40689 F2400.00000
G1 X152.59745 Y147.88800 Z58.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1958
G0 X149.88800 Y147.88800 Z58.60000 F20000.00000
G0 X106.11200 Y147.88800 Z58.60000 F20000.00000
G0 X106.11200 Y147.88800 Z58.40000 F20000.00000
G0 X106.11200 Y147.88800 Z58.20000 F20000.00000
; Layers: 1959
G0 X106.11200 Y147.88800 Z58.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X106.11200 Y160.21800 Z58.20000 E0.40689 F2400.00000
G1 X93.78200 Y160.21800 Z58.20000 E0.40689 F2400.00000
G1 X93.78200 Y147.88800 Z58.20000 E0.40689 F2400.00000
G1 X106.11200 Y147.88800 Z58.20000 E0.40689 F2400.00000
G1 X106.11200 Y150.59745 Z58.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1960
G0 X106.11200 Y147.88800 Z58.60000 F20000.00000
G0 X105.86900 Y103.86900 Z58.60000 F20000.00000
G0 X105.86900 Y103.86900 Z58.40000 F20000.00000
; Layers: 1961
G0 X105.86900 Y103.86900 Z58.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.54000 Y103.86900 Z58.40000 E0.40686 F2400.00000
G1 X93.54000 Y91.54000 Z58.40000 E0.40686 F2400.00000
G1 X105.86900 Y91.54000 Z58.40000 E0.40686 F2400.00000
G1 X105.86900 Y103.86900 Z58.40000 E0.40686 F2400.00000
G1 X103.15956 Y103.86900 Z58.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1962
G0 X105.86900 Y103.86900 Z58.80000 F20000.00000
G0 X150.13100 Y103.86900 Z58.80000 F20000.00000
G0 X150.13100 Y103.86900 Z58.60000 F20000.00000
G0 X150.13100 Y103.86900 Z58.40000 F20000.00000
; Layers: 1963
G0 X150.13100 Y103.86900 Z58.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.13100 Y91.54000 Z58.40000 E0.40686 F2400.00000
G1 X162.46001 Y91.54000 Z58.40000 E0.40686 F2400.00000
G1 X162.46001 Y103.86900 Z58.40000 E0.40686 F2400.00000
G1 X150.13100 Y103.86900 Z58.40000 E0.40686 F2400.00000
G1 X150.13100 Y101.15956 Z58.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1964
G0 X150.13100 Y103.86900 Z58.80000 F20000.00000
G0 X150.13100 Y148.13100 Z58.80000 F20000.00000
G0 X150.13100 Y148.13100 Z58.60000 F20000.00000
G0 X150.13100 Y148.13100 Z58.40000 F20000.00000
; Layers: 1965
G0 X150.13100 Y148.13100 Z58.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.46001 Y148.13100 Z58.40000 E0.40686 F2400.00000
G1 X162.46001 Y160.46001 Z58.40000 E0.40686 F2400.00000
G1 X150.13100 Y160.46001 Z58.40000 E0.40686 F2400.00000
G1 X150.13100 Y148.13100 Z58.40000 E0.40686 F2400.00000
G1 X152.84044 Y148.13100 Z58.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1966
G0 X150.13100 Y148.13100 Z58.80000 F20000.00000
G0 X105.86900 Y148.13100 Z58.80000 F20000.00000
G0 X105.86900 Y148.13100 Z58.60000 F20000.00000
G0 X105.86900 Y148.13100 Z58.40000 F20000.00000
; Layers: 1967
G0 X105.86900 Y148.13100 Z58.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.86900 Y160.46001 Z58.40000 E0.40686 F2400.00000
G1 X93.54000 Y160.46001 Z58.40000 E0.40686 F2400.00000
G1 X93.54000 Y148.13100 Z58.40000 E0.40686 F2400.00000
G1 X105.86900 Y148.13100 Z58.40000 E0.40686 F2400.00000
G1 X105.86900 Y150.84044 Z58.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1968
G0 X105.86900 Y148.13100 Z58.80000 F20000.00000
G0 X105.62600 Y103.62600 Z58.80000 F20000.00000
G0 X105.62600 Y103.62600 Z58.60000 F20000.00000
; Layers: 1969
G0 X105.62600 Y103.62600 Z58.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.29700 Y103.62600 Z58.60000 E0.40686 F2400.00000
G1 X93.29700 Y91.29700 Z58.60000 E0.40686 F2400.00000
G1 X105.62600 Y91.29700 Z58.60000 E0.40686 F2400.00000
G1 X105.62600 Y103.62600 Z58.60000 E0.40686 F2400.00000
G1 X102.91655 Y103.62600 Z58.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1970
G0 X105.62600 Y103.62600 Z59.00000 F20000.00000
G0 X150.37399 Y103.62600 Z59.00000 F20000.00000
G0 X150.37399 Y103.62600 Z58.80000 F20000.00000
G0 X150.37399 Y103.62600 Z58.60000 F20000.00000
; Layers: 1971
G0 X150.37399 Y103.62600 Z58.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.37399 Y91.29700 Z58.60000 E0.40686 F2400.00000
G1 X162.70300 Y91.29700 Z58.60000 E0.40686 F2400.00000
G1 X162.70300 Y103.62600 Z58.60000 E0.40686 F2400.00000
G1 X150.37399 Y103.62600 Z58.60000 E0.40686 F2400.00000
G1 X150.37399 Y100.91655 Z58.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1972
G0 X150.37399 Y103.62600 Z59.00000 F20000.00000
G0 X150.37399 Y148.37399 Z59.00000 F20000.00000
G0 X150.37399 Y148.37399 Z58.80000 F20000.00000
G0 X150.37399 Y148.37399 Z58.60000 F20000.00000
; Layers: 1973
G0 X150.37399 Y148.37399 Z58.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.70300 Y148.37399 Z58.60000 E0.40686 F2400.00000
G1 X162.70300 Y160.70300 Z58.60000 E0.40686 F2400.00000
G1 X150.37399 Y160.70300 Z58.60000 E0.40686 F2400.00000
G1 X150.37399 Y148.37399 Z58.60000 E0.40686 F2400.00000
G1 X153.08344 Y148.37399 Z58.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1974
G0 X150.37399 Y148.37399 Z59.00000 F20000.00000
G0 X105.62600 Y148.37399 Z59.00000 F20000.00000
G0 X105.62600 Y148.37399 Z58.80000 F20000.00000
G0 X105.62600 Y148.37399 Z58.60000 F20000.00000
; Layers: 1975
G0 X105.62600 Y148.37399 Z58.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.62600 Y160.70300 Z58.60000 E0.40686 F2400.00000
G1 X93.29700 Y160.70300 Z58.60000 E0.40686 F2400.00000
G1 X93.29700 Y148.37399 Z58.60000 E0.40686 F2400.00000
G1 X105.62600 Y148.37399 Z58.60000 E0.40686 F2400.00000
G1 X105.62600 Y151.08344 Z58.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1976
G0 X105.62600 Y148.37399 Z59.00000 F20000.00000
G0 X105.38400 Y103.38400 Z59.00000 F20000.00000
G0 X105.38400 Y103.38400 Z58.80000 F20000.00000
; Layers: 1977
G0 X105.38400 Y103.38400 Z58.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.05400 Y103.38400 Z58.80000 E0.40689 F2400.00000
G1 X93.05400 Y91.05400 Z58.80000 E0.40689 F2400.00000
G1 X105.38400 Y91.05400 Z58.80000 E0.40689 F2400.00000
G1 X105.38400 Y103.38400 Z58.80000 E0.40689 F2400.00000
G1 X102.67456 Y103.38400 Z58.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1978
G0 X105.38400 Y103.38400 Z59.20000 F20000.00000
G0 X150.61600 Y103.38400 Z59.20000 F20000.00000
G0 X150.61600 Y103.38400 Z59.00000 F20000.00000
G0 X150.61600 Y103.38400 Z58.80000 F20000.00000
; Layers: 1979
G0 X150.61600 Y103.38400 Z58.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.61600 Y91.05400 Z58.80000 E0.40689 F2400.00000
G1 X162.94600 Y91.05400 Z58.80000 E0.40689 F2400.00000
G1 X162.94600 Y103.38400 Z58.80000 E0.40689 F2400.00000
G1 X150.61600 Y103.38400 Z58.80000 E0.40689 F2400.00000
G1 X150.61600 Y100.67456 Z58.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1980
G0 X150.61600 Y103.38400 Z59.20000 F20000.00000
G0 X150.61600 Y148.61600 Z59.20000 F20000.00000
G0 X150.61600 Y148.61600 Z59.00000 F20000.00000
G0 X150.61600 Y148.61600 Z58.80000 F20000.00000
; Layers: 1981
G0 X150.61600 Y148.61600 Z58.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X162.94600 Y148.61600 Z58.80000 E0.40689 F2400.00000
G1 X162.94600 Y160.94600 Z58.80000 E0.40689 F2400.00000
G1 X150.61600 Y160.94600 Z58.80000 E0.40689 F2400.00000
G1 X150.61600 Y148.61600 Z58.80000 E0.40689 F2400.00000
G1 X153.32544 Y148.61600 Z58.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1982
G0 X150.61600 Y148.61600 Z59.20000 F20000.00000
G0 X105.38400 Y148.61600 Z59.20000 F20000.00000
G0 X105.38400 Y148.61600 Z59.00000 F20000.00000
G0 X105.38400 Y148.61600 Z58.80000 F20000.00000
; Layers: 1983
G0 X105.38400 Y148.61600 Z58.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.38400 Y160.94600 Z58.80000 E0.40689 F2400.00000
G1 X93.05400 Y160.94600 Z58.80000 E0.40689 F2400.00000
G1 X93.05400 Y148.61600 Z58.80000 E0.40689 F2400.00000
G1 X105.38400 Y148.61600 Z58.80000 E0.40689 F2400.00000
G1 X105.38400 Y151.32544 Z58.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1984
G0 X105.38400 Y148.61600 Z59.20000 F20000.00000
G0 X105.14100 Y103.14100 Z59.20000 F20000.00000
G0 X105.14100 Y103.14100 Z59.00000 F20000.00000
; Layers: 1985
G0 X105.14100 Y103.14100 Z59.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.81200 Y103.14100 Z59.00000 E0.40686 F2400.00000
G1 X92.81200 Y90.81200 Z59.00000 E0.40686 F2400.00000
G1 X105.14100 Y90.81200 Z59.00000 E0.40686 F2400.00000
G1 X105.14100 Y103.14100 Z59.00000 E0.40686 F2400.00000
G1 X102.43155 Y103.14100 Z59.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1986
G0 X105.14100 Y103.14100 Z59.40000 F20000.00000
G0 X150.85899 Y103.14100 Z59.40000 F20000.00000
G0 X150.85899 Y103.14100 Z59.20000 F20000.00000
G0 X150.85899 Y103.14100 Z59.00000 F20000.00000
; Layers: 1987
G0 X150.85899 Y103.14100 Z59.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.85899 Y90.81200 Z59.00000 E0.40686 F2400.00000
G1 X163.18800 Y90.81200 Z59.00000 E0.40686 F2400.00000
G1 X163.18800 Y103.14100 Z59.00000 E0.40686 F2400.00000
G1 X150.85899 Y103.14100 Z59.00000 E0.40686 F2400.00000
G1 X150.85899 Y100.43155 Z59.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1988
G0 X150.85899 Y103.14100 Z59.40000 F20000.00000
G0 X150.85899 Y148.85899 Z59.40000 F20000.00000
G0 X150.85899 Y148.85899 Z59.20000 F20000.00000
G0 X150.85899 Y148.85899 Z59.00000 F20000.00000
; Layers: 1989
G0 X150.85899 Y148.85899 Z59.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.18800 Y148.85899 Z59.00000 E0.40686 F2400.00000
G1 X163.18800 Y161.18800 Z59.00000 E0.40686 F2400.00000
G1 X150.85899 Y161.18800 Z59.00000 E0.40686 F2400.00000
G1 X150.85899 Y148.85899 Z59.00000 E0.40686 F2400.00000
G1 X153.56844 Y148.85899 Z59.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1990
G0 X150.85899 Y148.85899 Z59.40000 F20000.00000
G0 X105.14100 Y148.85899 Z59.40000 F20000.00000
G0 X105.14100 Y148.85899 Z59.20000 F20000.00000
G0 X105.14100 Y148.85899 Z59.00000 F20000.00000
; Layers: 1991
G0 X105.14100 Y148.85899 Z59.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.14100 Y161.18800 Z59.00000 E0.40686 F2400.00000
G1 X92.81200 Y161.18800 Z59.00000 E0.40686 F2400.00000
G1 X92.81200 Y148.85899 Z59.00000 E0.40686 F2400.00000
G1 X105.14100 Y148.85899 Z59.00000 E0.40686 F2400.00000
G1 X105.14100 Y151.56844 Z59.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1992
G0 X105.14100 Y148.85899 Z59.40000 F20000.00000
G0 X104.89800 Y102.89800 Z59.40000 F20000.00000
G0 X104.89800 Y102.89800 Z59.20000 F20000.00000
; Layers: 1993
G0 X104.89800 Y102.89800 Z59.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.56900 Y102.89800 Z59.20000 E0.40686 F2400.00000
G1 X92.56900 Y90.56900 Z59.20000 E0.40686 F2400.00000
G1 X104.89800 Y90.56900 Z59.20000 E0.40686 F2400.00000
G1 X104.89800 Y102.89800 Z59.20000 E0.40686 F2400.00000
G1 X102.18856 Y102.89800 Z59.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1994
G0 X104.89800 Y102.89800 Z59.60000 F20000.00000
G0 X151.10201 Y102.89800 Z59.60000 F20000.00000
G0 X151.10201 Y102.89800 Z59.40000 F20000.00000
G0 X151.10201 Y102.89800 Z59.20000 F20000.00000
; Layers: 1995
G0 X151.10201 Y102.89800 Z59.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.10201 Y90.56900 Z59.20000 E0.40686 F2400.00000
G1 X163.43100 Y90.56900 Z59.20000 E0.40686 F2400.00000
G1 X163.43100 Y102.89800 Z59.20000 E0.40686 F2400.00000
G1 X151.10201 Y102.89800 Z59.20000 E0.40686 F2400.00000
G1 X151.10201 Y100.18856 Z59.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1996
G0 X151.10201 Y102.89800 Z59.60000 F20000.00000
G0 X151.10201 Y149.10201 Z59.60000 F20000.00000
G0 X151.10201 Y149.10201 Z59.40000 F20000.00000
G0 X151.10201 Y149.10201 Z59.20000 F20000.00000
; Layers: 1997
G0 X151.10201 Y149.10201 Z59.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.43100 Y149.10201 Z59.20000 E0.40686 F2400.00000
G1 X163.43100 Y161.43100 Z59.20000 E0.40686 F2400.00000
G1 X151.10201 Y161.43100 Z59.20000 E0.40686 F2400.00000
G1 X151.10201 Y149.10201 Z59.20000 E0.40686 F2400.00000
G1 X153.81145 Y149.10201 Z59.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1998
G0 X151.10201 Y149.10201 Z59.60000 F20000.00000
G0 X104.89800 Y149.10201 Z59.60000 F20000.00000
G0 X104.89800 Y149.10201 Z59.40000 F20000.00000
G0 X104.89800 Y149.10201 Z59.20000 F20000.00000
; Layers: 1999
G0 X104.89800 Y149.10201 Z59.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.89800 Y161.43100 Z59.20000 E0.40686 F2400.00000
G1 X92.56900 Y161.43100 Z59.20000 E0.40686 F2400.00000
G1 X92.56900 Y149.10201 Z59.20000 E0.40686 F2400.00000
G1 X104.89800 Y149.10201 Z59.20000 E0.40686 F2400.00000
G1 X104.89800 Y151.81145 Z59.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2000
G0 X104.89800 Y149.10201 Z59.60000 F20000.00000
G0 X104.65500 Y102.65500 Z59.60000 F20000.00000
G0 X104.65500 Y102.65500 Z59.40000 F20000.00000
; Layers: 2001
G0 X104.65500 Y102.65500 Z59.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.32600 Y102.65500 Z59.40000 E0.40686 F2400.00000
G1 X92.32600 Y90.32600 Z59.40000 E0.40686 F2400.00000
G1 X104.65500 Y90.32600 Z59.40000 E0.40686 F2400.00000
G1 X104.65500 Y102.65500 Z59.40000 E0.40686 F2400.00000
G1 X101.94555 Y102.65500 Z59.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2002
G0 X104.65500 Y102.65500 Z59.80000 F20000.00000
G0 X151.34500 Y102.65500 Z59.80000 F20000.00000
G0 X151.34500 Y102.65500 Z59.60000 F20000.00000
G0 X151.34500 Y102.65500 Z59.40000 F20000.00000
; Layers: 2003
G0 X151.34500 Y102.65500 Z59.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.34500 Y90.32600 Z59.40000 E0.40686 F2400.00000
G1 X163.67400 Y90.32600 Z59.40000 E0.40686 F2400.00000
G1 X163.67400 Y102.65500 Z59.40000 E0.40686 F2400.00000
G1 X151.34500 Y102.65500 Z59.40000 E0.40686 F2400.00000
G1 X151.34500 Y99.94555 Z59.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2004
G0 X151.34500 Y102.65500 Z59.80000 F20000.00000
G0 X151.34500 Y149.34500 Z59.80000 F20000.00000
G0 X151.34500 Y149.34500 Z59.60000 F20000.00000
G0 X151.34500 Y149.34500 Z59.40000 F20000.00000
; Layers: 2005
G0 X151.34500 Y149.34500 Z59.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.67400 Y149.34500 Z59.40000 E0.40686 F2400.00000
G1 X163.67400 Y161.67400 Z59.40000 E0.40686 F2400.00000
G1 X151.34500 Y161.67400 Z59.40000 E0.40686 F2400.00000
G1 X151.34500 Y149.34500 Z59.40000 E0.40686 F2400.00000
G1 X154.05445 Y149.34500 Z59.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2006
G0 X151.34500 Y149.34500 Z59.80000 F20000.00000
G0 X104.65500 Y149.34500 Z59.80000 F20000.00000
G0 X104.65500 Y149.34500 Z59.60000 F20000.00000
G0 X104.65500 Y149.34500 Z59.40000 F20000.00000
; Layers: 2007
G0 X104.65500 Y149.34500 Z59.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.65500 Y161.67400 Z59.40000 E0.40686 F2400.00000
G1 X92.32600 Y161.67400 Z59.40000 E0.40686 F2400.00000
G1 X92.32600 Y149.34500 Z59.40000 E0.40686 F2400.00000
G1 X104.65500 Y149.34500 Z59.40000 E0.40686 F2400.00000
G1 X104.65500 Y152.05445 Z59.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2008
G0 X104.65500 Y149.34500 Z59.80000 F20000.00000
G0 X104.41200 Y102.41200 Z59.80000 F20000.00000
G0 X104.41200 Y102.41200 Z59.60000 F20000.00000
; Layers: 2009
G0 X104.41200 Y102.41200 Z59.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.08400 Y102.41200 Z59.60000 E0.40682 F2400.00000
G1 X92.08400 Y90.08400 Z59.60000 E0.40682 F2400.00000
G1 X104.41200 Y90.08400 Z59.60000 E0.40682 F2400.00000
G1 X104.41200 Y102.41200 Z59.60000 E0.40682 F2400.00000
G1 X101.70256 Y102.41200 Z59.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2010
G0 X104.41200 Y102.41200 Z60.00000 F20000.00000
G0 X151.58800 Y102.41200 Z60.00000 F20000.00000
G0 X151.58800 Y102.41200 Z59.80000 F20000.00000
G0 X151.58800 Y102.41200 Z59.60000 F20000.00000
; Layers: 2011
G0 X151.58800 Y102.41200 Z59.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.58800 Y90.08400 Z59.60000 E0.40682 F2400.00000
G1 X163.91600 Y90.08400 Z59.60000 E0.40682 F2400.00000
G1 X163.91600 Y102.41200 Z59.60000 E0.40682 F2400.00000
G1 X151.58800 Y102.41200 Z59.60000 E0.40682 F2400.00000
G1 X151.58800 Y99.70256 Z59.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2012
G0 X151.58800 Y102.41200 Z60.00000 F20000.00000
G0 X151.58800 Y149.58800 Z60.00000 F20000.00000
G0 X151.58800 Y149.58800 Z59.80000 F20000.00000
G0 X151.58800 Y149.58800 Z59.60000 F20000.00000
; Layers: 2013
G0 X151.58800 Y149.58800 Z59.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X163.91600 Y149.58800 Z59.60000 E0.40682 F2400.00000
G1 X163.91600 Y161.91600 Z59.60000 E0.40682 F2400.00000
G1 X151.58800 Y161.91600 Z59.60000 E0.40682 F2400.00000
G1 X151.58800 Y149.58800 Z59.60000 E0.40682 F2400.00000
G1 X154.29744 Y149.58800 Z59.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2014
G0 X151.58800 Y149.58800 Z60.00000 F20000.00000
G0 X104.41200 Y149.58800 Z60.00000 F20000.00000
G0 X104.41200 Y149.58800 Z59.80000 F20000.00000
G0 X104.41200 Y149.58800 Z59.60000 F20000.00000
; Layers: 2015
G0 X104.41200 Y149.58800 Z59.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.41200 Y161.91600 Z59.60000 E0.40682 F2400.00000
G1 X92.08400 Y161.91600 Z59.60000 E0.40682 F2400.00000
G1 X92.08400 Y149.58800 Z59.60000 E0.40682 F2400.00000
G1 X104.41200 Y149.58800 Z59.60000 E0.40682 F2400.00000
G1 X104.41200 Y152.29744 Z59.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2016
G0 X104.41200 Y149.58800 Z60.00000 F20000.00000
G0 X104.16900 Y102.16900 Z60.00000 F20000.00000
G0 X104.16900 Y102.16900 Z59.80000 F20000.00000
; Layers: 2017
G0 X104.16900 Y102.16900 Z59.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.84100 Y102.16900 Z59.80000 E0.40682 F2400.00000
G1 X91.84100 Y89.84100 Z59.80000 E0.40682 F2400.00000
G1 X104.16900 Y89.84100 Z59.80000 E0.40682 F2400.00000
G1 X104.16900 Y102.16900 Z59.80000 E0.40682 F2400.00000
G1 X101.45955 Y102.16900 Z59.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2018
G0 X104.16900 Y102.16900 Z60.20000 F20000.00000
G0 X151.83099 Y102.16900 Z60.20000 F20000.00000
G0 X151.83099 Y102.16900 Z60.00000 F20000.00000
G0 X151.83099 Y102.16900 Z59.80000 F20000.00000
; Layers: 2019
G0 X151.83099 Y102.16900 Z59.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X151.83099 Y89.84100 Z59.80000 E0.40682 F2400.00000
G1 X164.15900 Y89.84100 Z59.80000 E0.40682 F2400.00000
G1 X164.15900 Y102.16900 Z59.80000 E0.40682 F2400.00000
G1 X151.83099 Y102.16900 Z59.80000 E0.40682 F2400.00000
G1 X151.83099 Y99.45955 Z59.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2020
G0 X151.83099 Y102.16900 Z60.20000 F20000.00000
G0 X151.83099 Y149.83099 Z60.20000 F20000.00000
G0 X151.83099 Y149.83099 Z60.00000 F20000.00000
G0 X151.83099 Y149.83099 Z59.80000 F20000.00000
; Layers: 2021
G0 X151.83099 Y149.83099 Z59.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.15900 Y149.83099 Z59.80000 E0.40682 F2400.00000
G1 X164.15900 Y162.15900 Z59.80000 E0.40682 F2400.00000
G1 X151.83099 Y162.15900 Z59.80000 E0.40682 F2400.00000
G1 X151.83099 Y149.83099 Z59.80000 E0.40682 F2400.00000
G1 X154.54044 Y149.83099 Z59.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2022
G0 X151.83099 Y149.83099 Z60.20000 F20000.00000
G0 X104.16900 Y149.83099 Z60.20000 F20000.00000
G0 X104.16900 Y149.83099 Z60.00000 F20000.00000
G0 X104.16900 Y149.83099 Z59.80000 F20000.00000
; Layers: 2023
G0 X104.16900 Y149.83099 Z59.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.16900 Y162.15900 Z59.80000 E0.40682 F2400.00000
G1 X91.84100 Y162.15900 Z59.80000 E0.40682 F2400.00000
G1 X91.84100 Y149.83099 Z59.80000 E0.40682 F2400.00000
G1 X104.16900 Y149.83099 Z59.80000 E0.40682 F2400.00000
G1 X104.16900 Y152.54044 Z59.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2024
G0 X104.16900 Y149.83099 Z60.20000 F20000.00000
G0 X103.92600 Y101.92600 Z60.20000 F20000.00000
G0 X103.92600 Y101.92600 Z60.00000 F20000.00000
; Layers: 2025
G0 X103.92600 Y101.92600 Z60.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.59800 Y101.92600 Z60.00000 E0.40682 F2400.00000
G1 X91.59800 Y89.59800 Z60.00000 E0.40682 F2400.00000
G1 X103.92600 Y89.59800 Z60.00000 E0.40682 F2400.00000
G1 X103.92600 Y101.92600 Z60.00000 E0.40682 F2400.00000
G1 X101.21656 Y101.92600 Z60.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2026
G0 X103.92600 Y101.92600 Z60.40000 F20000.00000
G0 X152.07401 Y101.92600 Z60.40000 F20000.00000
G0 X152.07401 Y101.92600 Z60.20000 F20000.00000
G0 X152.07401 Y101.92600 Z60.00000 F20000.00000
; Layers: 2027
G0 X152.07401 Y101.92600 Z60.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.07401 Y89.59800 Z60.00000 E0.40682 F2400.00000
G1 X164.40199 Y89.59800 Z60.00000 E0.40682 F2400.00000
G1 X164.40199 Y101.92600 Z60.00000 E0.40682 F2400.00000
G1 X152.07401 Y101.92600 Z60.00000 E0.40682 F2400.00000
G1 X152.07401 Y99.21656 Z60.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2028
G0 X152.07401 Y101.92600 Z60.40000 F20000.00000
G0 X152.07401 Y150.07401 Z60.40000 F20000.00000
G0 X152.07401 Y150.07401 Z60.20000 F20000.00000
G0 X152.07401 Y150.07401 Z60.00000 F20000.00000
; Layers: 2029
G0 X152.07401 Y150.07401 Z60.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.40199 Y150.07401 Z60.00000 E0.40682 F2400.00000
G1 X164.40199 Y162.40199 Z60.00000 E0.40682 F2400.00000
G1 X152.07401 Y162.40199 Z60.00000 E0.40682 F2400.00000
G1 X152.07401 Y150.07401 Z60.00000 E0.40682 F2400.00000
G1 X154.78345 Y150.07401 Z60.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2030
G0 X152.07401 Y150.07401 Z60.40000 F20000.00000
G0 X103.92600 Y150.07401 Z60.40000 F20000.00000
G0 X103.92600 Y150.07401 Z60.20000 F20000.00000
G0 X103.92600 Y150.07401 Z60.00000 F20000.00000
; Layers: 2031
G0 X103.92600 Y150.07401 Z60.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.92600 Y162.40199 Z60.00000 E0.40682 F2400.00000
G1 X91.59800 Y162.40199 Z60.00000 E0.40682 F2400.00000
G1 X91.59800 Y150.07401 Z60.00000 E0.40682 F2400.00000
G1 X103.92600 Y150.07401 Z60.00000 E0.40682 F2400.00000
G1 X103.92600 Y152.78345 Z60.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2032
G0 X103.92600 Y150.07401 Z60.40000 F20000.00000
G0 X103.68400 Y101.68400 Z60.40000 F20000.00000
G0 X103.68400 Y101.68400 Z60.20000 F20000.00000
; Layers: 2033
G0 X103.68400 Y101.68400 Z60.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.35500 Y101.68400 Z60.20000 E0.40686 F2400.00000
G1 X91.35500 Y89.35500 Z60.20000 E0.40686 F2400.00000
G1 X103.68400 Y89.35500 Z60.20000 E0.40686 F2400.00000
G1 X103.68400 Y101.68400 Z60.20000 E0.40686 F2400.00000
G1 X100.97455 Y101.68400 Z60.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2034
G0 X103.68400 Y101.68400 Z60.60000 F20000.00000
G0 X152.31599 Y101.68400 Z60.60000 F20000.00000
G0 X152.31599 Y101.68400 Z60.40000 F20000.00000
G0 X152.31599 Y101.68400 Z60.20000 F20000.00000
; Layers: 2035
G0 X152.31599 Y101.68400 Z60.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.31599 Y89.35500 Z60.20000 E0.40686 F2400.00000
G1 X164.64500 Y89.35500 Z60.20000 E0.40686 F2400.00000
G1 X164.64500 Y101.68400 Z60.20000 E0.40686 F2400.00000
G1 X152.31599 Y101.68400 Z60.20000 E0.40686 F2400.00000
G1 X152.31599 Y98.97455 Z60.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2036
G0 X152.31599 Y101.68400 Z60.60000 F20000.00000
G0 X152.31599 Y150.31599 Z60.60000 F20000.00000
G0 X152.31599 Y150.31599 Z60.40000 F20000.00000
G0 X152.31599 Y150.31599 Z60.20000 F20000.00000
; Layers: 2037
G0 X152.31599 Y150.31599 Z60.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.64500 Y150.31599 Z60.20000 E0.40686 F2400.00000
G1 X164.64500 Y162.64500 Z60.20000 E0.40686 F2400.00000
G1 X152.31599 Y162.64500 Z60.20000 E0.40686 F2400.00000
G1 X152.31599 Y150.31599 Z60.20000 E0.40686 F2400.00000
G1 X155.02544 Y150.31599 Z60.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2038
G0 X152.31599 Y150.31599 Z60.60000 F20000.00000
G0 X103.68400 Y150.31599 Z60.60000 F20000.00000
G0 X103.68400 Y150.31599 Z60.40000 F20000.00000
G0 X103.68400 Y150.31599 Z60.20000 F20000.00000
; Layers: 2039
G0 X103.68400 Y150.31599 Z60.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.68400 Y162.64500 Z60.20000 E0.40686 F2400.00000
G1 X91.35500 Y162.64500 Z60.20000 E0.40686 F2400.00000
G1 X91.35500 Y150.31599 Z60.20000 E0.40686 F2400.00000
G1 X103.68400 Y150.31599 Z60.20000 E0.40686 F2400.00000
G1 X103.68400 Y153.02544 Z60.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2040
G0 X103.68400 Y150.31599 Z60.60000 F20000.00000
G0 X103.44100 Y101.44100 Z60.60000 F20000.00000
G0 X103.44100 Y101.44100 Z60.40000 F20000.00000
; Layers: 2041
G0 X103.44100 Y101.44100 Z60.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.11300 Y101.44100 Z60.40000 E0.40682 F2400.00000
G1 X91.11300 Y89.11300 Z60.40000 E0.40682 F2400.00000
G1 X103.44100 Y89.11300 Z60.40000 E0.40682 F2400.00000
G1 X103.44100 Y101.44100 Z60.40000 E0.40682 F2400.00000
G1 X100.73155 Y101.44100 Z60.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2042
G0 X103.44100 Y101.44100 Z60.80000 F20000.00000
G0 X152.55901 Y101.44100 Z60.80000 F20000.00000
G0 X152.55901 Y101.44100 Z60.60000 F20000.00000
G0 X152.55901 Y101.44100 Z60.40000 F20000.00000
; Layers: 2043
G0 X152.55901 Y101.44100 Z60.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.55901 Y89.11300 Z60.40000 E0.40682 F2400.00000
G1 X164.88699 Y89.11300 Z60.40000 E0.40682 F2400.00000
G1 X164.88699 Y101.44100 Z60.40000 E0.40682 F2400.00000
G1 X152.55901 Y101.44100 Z60.40000 E0.40682 F2400.00000
G1 X152.55901 Y98.73155 Z60.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2044
G0 X152.55901 Y101.44100 Z60.80000 F20000.00000
G0 X152.55901 Y150.55901 Z60.80000 F20000.00000
G0 X152.55901 Y150.55901 Z60.60000 F20000.00000
G0 X152.55901 Y150.55901 Z60.40000 F20000.00000
; Layers: 2045
G0 X152.55901 Y150.55901 Z60.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X164.88699 Y150.55901 Z60.40000 E0.40682 F2400.00000
G1 X164.88699 Y162.88699 Z60.40000 E0.40682 F2400.00000
G1 X152.55901 Y162.88699 Z60.40000 E0.40682 F2400.00000
G1 X152.55901 Y150.55901 Z60.40000 E0.40682 F2400.00000
G1 X155.26845 Y150.55901 Z60.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2046
G0 X152.55901 Y150.55901 Z60.80000 F20000.00000
G0 X103.44100 Y150.55901 Z60.80000 F20000.00000
G0 X103.44100 Y150.55901 Z60.60000 F20000.00000
G0 X103.44100 Y150.55901 Z60.40000 F20000.00000
; Layers: 2047
G0 X103.44100 Y150.55901 Z60.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.44100 Y162.88699 Z60.40000 E0.40682 F2400.00000
G1 X91.11300 Y162.88699 Z60.40000 E0.40682 F2400.00000
G1 X91.11300 Y150.55901 Z60.40000 E0.40682 F2400.00000
G1 X103.44100 Y150.55901 Z60.40000 E0.40682 F2400.00000
G1 X103.44100 Y153.26845 Z60.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2048
G0 X103.44100 Y150.55901 Z60.80000 F20000.00000
G0 X103.19800 Y101.19800 Z60.80000 F20000.00000
G0 X103.19800 Y101.19800 Z60.60000 F20000.00000
; Layers: 2049
G0 X103.19800 Y101.19800 Z60.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.87000 Y101.19800 Z60.60000 E0.40682 F2400.00000
G1 X90.87000 Y88.87000 Z60.60000 E0.40682 F2400.00000
G1 X103.19800 Y88.87000 Z60.60000 E0.40682 F2400.00000
G1 X103.19800 Y101.19800 Z60.60000 E0.40682 F2400.00000
G1 X100.48855 Y101.19800 Z60.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2050
G0 X103.19800 Y101.19800 Z61.00000 F20000.00000
G0 X152.80200 Y101.19800 Z61.00000 F20000.00000
G0 X152.80200 Y101.19800 Z60.80000 F20000.00000
G0 X152.80200 Y101.19800 Z60.60000 F20000.00000
; Layers: 2051
G0 X152.80200 Y101.19800 Z60.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X152.80200 Y88.87000 Z60.60000 E0.40682 F2400.00000
G1 X165.13000 Y88.87000 Z60.60000 E0.40682 F2400.00000
G1 X165.13000 Y101.19800 Z60.60000 E0.40682 F2400.00000
G1 X152.80200 Y101.19800 Z60.60000 E0.40682 F2400.00000
G1 X152.80200 Y98.48855 Z60.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2052
G0 X152.80200 Y101.19800 Z61.00000 F20000.00000
G0 X152.80200 Y150.80200 Z61.00000 F20000.00000
G0 X152.80200 Y150.80200 Z60.80000 F20000.00000
G0 X152.80200 Y150.80200 Z60.60000 F20000.00000
; Layers: 2053
G0 X152.80200 Y150.80200 Z60.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.13000 Y150.80200 Z60.60000 E0.40682 F2400.00000
G1 X165.13000 Y163.13000 Z60.60000 E0.40682 F2400.00000
G1 X152.80200 Y163.13000 Z60.60000 E0.40682 F2400.00000
G1 X152.80200 Y150.80200 Z60.60000 E0.40682 F2400.00000
G1 X155.51145 Y150.80200 Z60.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2054
G0 X152.80200 Y150.80200 Z61.00000 F20000.00000
G0 X103.19800 Y150.80200 Z61.00000 F20000.00000
G0 X103.19800 Y150.80200 Z60.80000 F20000.00000
G0 X103.19800 Y150.80200 Z60.60000 F20000.00000
; Layers: 2055
G0 X103.19800 Y150.80200 Z60.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.19800 Y163.13000 Z60.60000 E0.40682 F2400.00000
G1 X90.87000 Y163.13000 Z60.60000 E0.40682 F2400.00000
G1 X90.87000 Y150.80200 Z60.60000 E0.40682 F2400.00000
G1 X103.19800 Y150.80200 Z60.60000 E0.40682 F2400.00000
G1 X103.19800 Y153.51145 Z60.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2056
G0 X103.19800 Y150.80200 Z61.00000 F20000.00000
G0 X102.95500 Y100.95500 Z61.00000 F20000.00000
G0 X102.95500 Y100.95500 Z60.80000 F20000.00000
; Layers: 2057
G0 X102.95500 Y100.95500 Z60.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.62700 Y100.95500 Z60.80000 E0.40682 F2400.00000
G1 X90.62700 Y88.62700 Z60.80000 E0.40682 F2400.00000
G1 X102.95500 Y88.62700 Z60.80000 E0.40682 F2400.00000
G1 X102.95500 Y100.95500 Z60.80000 E0.40682 F2400.00000
G1 X100.24555 Y100.95500 Z60.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2058
G0 X102.95500 Y100.95500 Z61.20000 F20000.00000
G0 X153.04500 Y100.95500 Z61.20000 F20000.00000
G0 X153.04500 Y100.95500 Z61.00000 F20000.00000
G0 X153.04500 Y100.95500 Z60.80000 F20000.00000
; Layers: 2059
G0 X153.04500 Y100.95500 Z60.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.04500 Y88.62700 Z60.80000 E0.40682 F2400.00000
G1 X165.37300 Y88.62700 Z60.80000 E0.40682 F2400.00000
G1 X165.37300 Y100.95500 Z60.80000 E0.40682 F2400.00000
G1 X153.04500 Y100.95500 Z60.80000 E0.40682 F2400.00000
G1 X153.04500 Y98.24555 Z60.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2060
G0 X153.04500 Y100.95500 Z61.20000 F20000.00000
G0 X153.04500 Y151.04500 Z61.20000 F20000.00000
G0 X153.04500 Y151.04500 Z61.00000 F20000.00000
G0 X153.04500 Y151.04500 Z60.80000 F20000.00000
; Layers: 2061
G0 X153.04500 Y151.04500 Z60.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.37300 Y151.04500 Z60.80000 E0.40682 F2400.00000
G1 X165.37300 Y163.37300 Z60.80000 E0.40682 F2400.00000
G1 X153.04500 Y163.37300 Z60.80000 E0.40682 F2400.00000
G1 X153.04500 Y151.04500 Z60.80000 E0.40682 F2400.00000
G1 X155.75445 Y151.04500 Z60.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2062
G0 X153.04500 Y151.04500 Z61.20000 F20000.00000
G0 X102.95500 Y151.04500 Z61.20000 F20000.00000
G0 X102.95500 Y151.04500 Z61.00000 F20000.00000
G0 X102.95500 Y151.04500 Z60.80000 F20000.00000
; Layers: 2063
G0 X102.95500 Y151.04500 Z60.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.95500 Y163.37300 Z60.80000 E0.40682 F2400.00000
G1 X90.62700 Y163.37300 Z60.80000 E0.40682 F2400.00000
G1 X90.62700 Y151.04500 Z60.80000 E0.40682 F2400.00000
G1 X102.95500 Y151.04500 Z60.80000 E0.40682 F2400.00000
G1 X102.95500 Y153.75445 Z60.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2064
G0 X102.95500 Y151.04500 Z61.20000 F20000.00000
G0 X102.71200 Y100.71200 Z61.20000 F20000.00000
G0 X102.71200 Y100.71200 Z61.00000 F20000.00000
; Layers: 2065
G0 X102.71200 Y100.71200 Z61.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.38500 Y100.71200 Z61.00000 E0.40679 F2400.00000
G1 X90.38500 Y88.38500 Z61.00000 E0.40679 F2400.00000
G1 X102.71200 Y88.38500 Z61.00000 E0.40679 F2400.00000
G1 X102.71200 Y100.71200 Z61.00000 E0.40679 F2400.00000
G1 X100.00255 Y100.71200 Z61.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2066
G0 X102.71200 Y100.71200 Z61.40000 F20000.00000
G0 X153.28799 Y100.71200 Z61.40000 F20000.00000
G0 X153.28799 Y100.71200 Z61.20000 F20000.00000
G0 X153.28799 Y100.71200 Z61.00000 F20000.00000
; Layers: 2067
G0 X153.28799 Y100.71200 Z61.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.28799 Y88.38500 Z61.00000 E0.40679 F2400.00000
G1 X165.61501 Y88.38500 Z61.00000 E0.40679 F2400.00000
G1 X165.61501 Y100.71200 Z61.00000 E0.40679 F2400.00000
G1 X153.28799 Y100.71200 Z61.00000 E0.40679 F2400.00000
G1 X153.28799 Y98.00255 Z61.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2068
G0 X153.28799 Y100.71200 Z61.40000 F20000.00000
G0 X153.28799 Y151.28799 Z61.40000 F20000.00000
G0 X153.28799 Y151.28799 Z61.20000 F20000.00000
G0 X153.28799 Y151.28799 Z61.00000 F20000.00000
; Layers: 2069
G0 X153.28799 Y151.28799 Z61.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.61501 Y151.28799 Z61.00000 E0.40679 F2400.00000
G1 X165.61501 Y163.61501 Z61.00000 E0.40679 F2400.00000
G1 X153.28799 Y163.61501 Z61.00000 E0.40679 F2400.00000
G1 X153.28799 Y151.28799 Z61.00000 E0.40679 F2400.00000
G1 X155.99744 Y151.28799 Z61.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2070
G0 X153.28799 Y151.28799 Z61.40000 F20000.00000
G0 X102.71200 Y151.28799 Z61.40000 F20000.00000
G0 X102.71200 Y151.28799 Z61.20000 F20000.00000
G0 X102.71200 Y151.28799 Z61.00000 F20000.00000
; Layers: 2071
G0 X102.71200 Y151.28799 Z61.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.71200 Y163.61501 Z61.00000 E0.40679 F2400.00000
G1 X90.38500 Y163.61501 Z61.00000 E0.40679 F2400.00000
G1 X90.38500 Y151.28799 Z61.00000 E0.40679 F2400.00000
G1 X102.71200 Y151.28799 Z61.00000 E0.40679 F2400.00000
G1 X102.71200 Y153.99744 Z61.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2072
G0 X102.71200 Y151.28799 Z61.40000 F20000.00000
G0 X102.46900 Y100.46900 Z61.40000 F20000.00000
G0 X102.46900 Y100.46900 Z61.20000 F20000.00000
; Layers: 2073
G0 X102.46900 Y100.46900 Z61.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.14200 Y100.46900 Z61.20000 E0.40679 F2400.00000
G1 X90.14200 Y88.14200 Z61.20000 E0.40679 F2400.00000
G1 X102.46900 Y88.14200 Z61.20000 E0.40679 F2400.00000
G1 X102.46900 Y100.46900 Z61.20000 E0.40679 F2400.00000
G1 X99.75955 Y100.46900 Z61.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2074
G0 X102.46900 Y100.46900 Z61.60000 F20000.00000
G0 X153.53101 Y100.46900 Z61.60000 F20000.00000
G0 X153.53101 Y100.46900 Z61.40000 F20000.00000
G0 X153.53101 Y100.46900 Z61.20000 F20000.00000
; Layers: 2075
G0 X153.53101 Y100.46900 Z61.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.53101 Y88.14200 Z61.20000 E0.40679 F2400.00000
G1 X165.85800 Y88.14200 Z61.20000 E0.40679 F2400.00000
G1 X165.85800 Y100.46900 Z61.20000 E0.40679 F2400.00000
G1 X153.53101 Y100.46900 Z61.20000 E0.40679 F2400.00000
G1 X153.53101 Y97.75955 Z61.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2076
G0 X153.53101 Y100.46900 Z61.60000 F20000.00000
G0 X153.53101 Y151.53101 Z61.60000 F20000.00000
G0 X153.53101 Y151.53101 Z61.40000 F20000.00000
G0 X153.53101 Y151.53101 Z61.20000 F20000.00000
; Layers: 2077
G0 X153.53101 Y151.53101 Z61.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X165.85800 Y151.53101 Z61.20000 E0.40679 F2400.00000
G1 X165.85800 Y163.85800 Z61.20000 E0.40679 F2400.00000
G1 X153.53101 Y163.85800 Z61.20000 E0.40679 F2400.00000
G1 X153.53101 Y151.53101 Z61.20000 E0.40679 F2400.00000
G1 X156.24045 Y151.53101 Z61.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2078
G0 X153.53101 Y151.53101 Z61.60000 F20000.00000
G0 X102.46900 Y151.53101 Z61.60000 F20000.00000
G0 X102.46900 Y151.53101 Z61.40000 F20000.00000
G0 X102.46900 Y151.53101 Z61.20000 F20000.00000
; Layers: 2079
G0 X102.46900 Y151.53101 Z61.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.46900 Y163.85800 Z61.20000 E0.40679 F2400.00000
G1 X90.14200 Y163.85800 Z61.20000 E0.40679 F2400.00000
G1 X90.14200 Y151.53101 Z61.20000 E0.40679 F2400.00000
G1 X102.46900 Y151.53101 Z61.20000 E0.40679 F2400.00000
G1 X102.46900 Y154.24045 Z61.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2080
G0 X102.46900 Y151.53101 Z61.60000 F20000.00000
G0 X102.22600 Y100.22600 Z61.60000 F20000.00000
G0 X102.22600 Y100.22600 Z61.40000 F20000.00000
; Layers: 2081
G0 X102.22600 Y100.22600 Z61.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.89900 Y100.22600 Z61.40000 E0.40679 F2400.00000
G1 X89.89900 Y87.89900 Z61.40000 E0.40679 F2400.00000
G1 X102.22600 Y87.89900 Z61.40000 E0.40679 F2400.00000
G1 X102.22600 Y100.22600 Z61.40000 E0.40679 F2400.00000
G1 X99.51655 Y100.22600 Z61.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2082
G0 X102.22600 Y100.22600 Z61.80000 F20000.00000
G0 X153.77400 Y100.22600 Z61.80000 F20000.00000
G0 X153.77400 Y100.22600 Z61.60000 F20000.00000
G0 X153.77400 Y100.22600 Z61.40000 F20000.00000
; Layers: 2083
G0 X153.77400 Y100.22600 Z61.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X153.77400 Y87.89900 Z61.40000 E0.40679 F2400.00000
G1 X166.10100 Y87.89900 Z61.40000 E0.40679 F2400.00000
G1 X166.10100 Y100.22600 Z61.40000 E0.40679 F2400.00000
G1 X153.77400 Y100.22600 Z61.40000 E0.40679 F2400.00000
G1 X153.77400 Y97.51655 Z61.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2084
G0 X153.77400 Y100.22600 Z61.80000 F20000.00000
G0 X153.77400 Y151.77400 Z61.80000 F20000.00000
G0 X153.77400 Y151.77400 Z61.60000 F20000.00000
G0 X153.77400 Y151.77400 Z61.40000 F20000.00000
; Layers: 2085
G0 X153.77400 Y151.77400 Z61.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.10100 Y151.77400 Z61.40000 E0.40679 F2400.00000
G1 X166.10100 Y164.10100 Z61.40000 E0.40679 F2400.00000
G1 X153.77400 Y164.10100 Z61.40000 E0.40679 F2400.00000
G1 X153.77400 Y151.77400 Z61.40000 E0.40679 F2400.00000
G1 X156.48345 Y151.77400 Z61.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2086
G0 X153.77400 Y151.77400 Z61.80000 F20000.00000
G0 X102.22600 Y151.77400 Z61.80000 F20000.00000
G0 X102.22600 Y151.77400 Z61.60000 F20000.00000
G0 X102.22600 Y151.77400 Z61.40000 F20000.00000
; Layers: 2087
G0 X102.22600 Y151.77400 Z61.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.22600 Y164.10100 Z61.40000 E0.40679 F2400.00000
G1 X89.89900 Y164.10100 Z61.40000 E0.40679 F2400.00000
G1 X89.89900 Y151.77400 Z61.40000 E0.40679 F2400.00000
G1 X102.22600 Y151.77400 Z61.40000 E0.40679 F2400.00000
G1 X102.22600 Y154.48345 Z61.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2088
G0 X102.22600 Y151.77400 Z61.80000 F20000.00000
G0 X101.98400 Y99.98400 Z61.80000 F20000.00000
G0 X101.98400 Y99.98400 Z61.60000 F20000.00000
; Layers: 2089
G0 X101.98400 Y99.98400 Z61.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.65700 Y99.98400 Z61.60000 E0.40679 F2400.00000
G1 X89.65700 Y87.65700 Z61.60000 E0.40679 F2400.00000
G1 X101.98400 Y87.65700 Z61.60000 E0.40679 F2400.00000
G1 X101.98400 Y99.98400 Z61.60000 E0.40679 F2400.00000
G1 X99.27455 Y99.98400 Z61.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2090
G0 X101.98400 Y99.98400 Z62.00000 F20000.00000
G0 X154.01601 Y99.98400 Z62.00000 F20000.00000
G0 X154.01601 Y99.98400 Z61.80000 F20000.00000
G0 X154.01601 Y99.98400 Z61.60000 F20000.00000
; Layers: 2091
G0 X154.01601 Y99.98400 Z61.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.01601 Y87.65700 Z61.60000 E0.40679 F2400.00000
G1 X166.34300 Y87.65700 Z61.60000 E0.40679 F2400.00000
G1 X166.34300 Y99.98400 Z61.60000 E0.40679 F2400.00000
G1 X154.01601 Y99.98400 Z61.60000 E0.40679 F2400.00000
G1 X154.01601 Y97.27455 Z61.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2092
G0 X154.01601 Y99.98400 Z62.00000 F20000.00000
G0 X154.01601 Y152.01601 Z62.00000 F20000.00000
G0 X154.01601 Y152.01601 Z61.80000 F20000.00000
G0 X154.01601 Y152.01601 Z61.60000 F20000.00000
; Layers: 2093
G0 X154.01601 Y152.01601 Z61.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.34300 Y152.01601 Z61.60000 E0.40679 F2400.00000
G1 X166.34300 Y164.34300 Z61.60000 E0.40679 F2400.00000
G1 X154.01601 Y164.34300 Z61.60000 E0.40679 F2400.00000
G1 X154.01601 Y152.01601 Z61.60000 E0.40679 F2400.00000
G1 X156.72545 Y152.01601 Z61.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2094
G0 X154.01601 Y152.01601 Z62.00000 F20000.00000
G0 X101.98400 Y152.01601 Z62.00000 F20000.00000
G0 X101.98400 Y152.01601 Z61.80000 F20000.00000
G0 X101.98400 Y152.01601 Z61.60000 F20000.00000
; Layers: 2095
G0 X101.98400 Y152.01601 Z61.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.98400 Y164.34300 Z61.60000 E0.40679 F2400.00000
G1 X89.65700 Y164.34300 Z61.60000 E0.40679 F2400.00000
G1 X89.65700 Y152.01601 Z61.60000 E0.40679 F2400.00000
G1 X101.98400 Y152.01601 Z61.60000 E0.40679 F2400.00000
G1 X101.98400 Y154.72545 Z61.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2096
G0 X101.98400 Y152.01601 Z62.00000 F20000.00000
G0 X101.74100 Y99.74100 Z62.00000 F20000.00000
G0 X101.74100 Y99.74100 Z61.80000 F20000.00000
; Layers: 2097
G0 X101.74100 Y99.74100 Z61.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.41400 Y99.74100 Z61.80000 E0.40679 F2400.00000
G1 X89.41400 Y87.41400 Z61.80000 E0.40679 F2400.00000
G1 X101.74100 Y87.41400 Z61.80000 E0.40679 F2400.00000
G1 X101.74100 Y99.74100 Z61.80000 E0.40679 F2400.00000
G1 X99.03155 Y99.74100 Z61.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2098
G0 X101.74100 Y99.74100 Z62.20000 F20000.00000
G0 X154.25900 Y99.74100 Z62.20000 F20000.00000
G0 X154.25900 Y99.74100 Z62.00000 F20000.00000
G0 X154.25900 Y99.74100 Z61.80000 F20000.00000
; Layers: 2099
G0 X154.25900 Y99.74100 Z61.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.25900 Y87.41400 Z61.80000 E0.40679 F2400.00000
G1 X166.58600 Y87.41400 Z61.80000 E0.40679 F2400.00000
G1 X166.58600 Y99.74100 Z61.80000 E0.40679 F2400.00000
G1 X154.25900 Y99.74100 Z61.80000 E0.40679 F2400.00000
G1 X154.25900 Y97.03155 Z61.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2100
G0 X154.25900 Y99.74100 Z62.20000 F20000.00000
G0 X154.25900 Y152.25900 Z62.20000 F20000.00000
G0 X154.25900 Y152.25900 Z62.00000 F20000.00000
G0 X154.25900 Y152.25900 Z61.80000 F20000.00000
; Layers: 2101
G0 X154.25900 Y152.25900 Z61.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.58600 Y152.25900 Z61.80000 E0.40679 F2400.00000
G1 X166.58600 Y164.58600 Z61.80000 E0.40679 F2400.00000
G1 X154.25900 Y164.58600 Z61.80000 E0.40679 F2400.00000
G1 X154.25900 Y152.25900 Z61.80000 E0.40679 F2400.00000
G1 X156.96845 Y152.25900 Z61.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2102
G0 X154.25900 Y152.25900 Z62.20000 F20000.00000
G0 X101.74100 Y152.25900 Z62.20000 F20000.00000
G0 X101.74100 Y152.25900 Z62.00000 F20000.00000
G0 X101.74100 Y152.25900 Z61.80000 F20000.00000
; Layers: 2103
G0 X101.74100 Y152.25900 Z61.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.74100 Y164.58600 Z61.80000 E0.40679 F2400.00000
G1 X89.41400 Y164.58600 Z61.80000 E0.40679 F2400.00000
G1 X89.41400 Y152.25900 Z61.80000 E0.40679 F2400.00000
G1 X101.74100 Y152.25900 Z61.80000 E0.40679 F2400.00000
G1 X101.74100 Y154.96845 Z61.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2104
G0 X101.74100 Y152.25900 Z62.20000 F20000.00000
G0 X101.49800 Y99.49800 Z62.20000 F20000.00000
G0 X101.49800 Y99.49800 Z62.00000 F20000.00000
; Layers: 2105
G0 X101.49800 Y99.49800 Z62.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X89.17100 Y99.49800 Z62.00000 E0.40679 F2400.00000
G1 X89.17100 Y87.17100 Z62.00000 E0.40679 F2400.00000
G1 X101.49800 Y87.17100 Z62.00000 E0.40679 F2400.00000
G1 X101.49800 Y99.49800 Z62.00000 E0.40679 F2400.00000
G1 X98.78855 Y99.49800 Z62.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2106
G0 X101.49800 Y99.49800 Z62.40000 F20000.00000
G0 X154.50200 Y99.49800 Z62.40000 F20000.00000
G0 X154.50200 Y99.49800 Z62.20000 F20000.00000
G0 X154.50200 Y99.49800 Z62.00000 F20000.00000
; Layers: 2107
G0 X154.50200 Y99.49800 Z62.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.50200 Y87.17100 Z62.00000 E0.40679 F2400.00000
G1 X166.82899 Y87.17100 Z62.00000 E0.40679 F2400.00000
G1 X166.82899 Y99.49800 Z62.00000 E0.40679 F2400.00000
G1 X154.50200 Y99.49800 Z62.00000 E0.40679 F2400.00000
G1 X154.50200 Y96.78855 Z62.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2108
G0 X154.50200 Y99.49800 Z62.40000 F20000.00000
G0 X154.50200 Y152.50200 Z62.40000 F20000.00000
G0 X154.50200 Y152.50200 Z62.20000 F20000.00000
G0 X154.50200 Y152.50200 Z62.00000 F20000.00000
; Layers: 2109
G0 X154.50200 Y152.50200 Z62.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X166.82899 Y152.50200 Z62.00000 E0.40679 F2400.00000
G1 X166.82899 Y164.82899 Z62.00000 E0.40679 F2400.00000
G1 X154.50200 Y164.82899 Z62.00000 E0.40679 F2400.00000
G1 X154.50200 Y152.50200 Z62.00000 E0.40679 F2400.00000
G1 X157.21145 Y152.50200 Z62.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2110
G0 X154.50200 Y152.50200 Z62.40000 F20000.00000
G0 X101.49800 Y152.50200 Z62.40000 F20000.00000
G0 X101.49800 Y152.50200 Z62.20000 F20000.00000
G0 X101.49800 Y152.50200 Z62.00000 F20000.00000
; Layers: 2111
G0 X101.49800 Y152.50200 Z62.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.49800 Y164.82899 Z62.00000 E0.40679 F2400.00000
G1 X89.17100 Y164.82899 Z62.00000 E0.40679 F2400.00000
G1 X89.17100 Y152.50200 Z62.00000 E0.40679 F2400.00000
G1 X101.49800 Y152.50200 Z62.00000 E0.40679 F2400.00000
G1 X101.49800 Y155.21145 Z62.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2112
G0 X101.49800 Y152.50200 Z62.40000 F20000.00000
G0 X101.25500 Y99.25500 Z62.40000 F20000.00000
G0 X101.25500 Y99.25500 Z62.20000 F20000.00000
; Layers: 2113
G0 X101.25500 Y99.25500 Z62.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.92900 Y99.25500 Z62.20000 E0.40676 F2400.00000
G1 X88.92900 Y86.92900 Z62.20000 E0.40676 F2400.00000
G1 X101.25500 Y86.92900 Z62.20000 E0.40676 F2400.00000
G1 X101.25500 Y99.25500 Z62.20000 E0.40676 F2400.00000
G1 X98.54555 Y99.25500 Z62.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2114
G0 X101.25500 Y99.25500 Z62.60000 F20000.00000
G0 X154.74500 Y99.25500 Z62.60000 F20000.00000
G0 X154.74500 Y99.25500 Z62.40000 F20000.00000
G0 X154.74500 Y99.25500 Z62.20000 F20000.00000
; Layers: 2115
G0 X154.74500 Y99.25500 Z62.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.74500 Y86.92900 Z62.20000 E0.40676 F2400.00000
G1 X167.07100 Y86.92900 Z62.20000 E0.40676 F2400.00000
G1 X167.07100 Y99.25500 Z62.20000 E0.40676 F2400.00000
G1 X154.74500 Y99.25500 Z62.20000 E0.40676 F2400.00000
G1 X154.74500 Y96.54555 Z62.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2116
G0 X154.74500 Y99.25500 Z62.60000 F20000.00000
G0 X154.74500 Y152.74500 Z62.60000 F20000.00000
G0 X154.74500 Y152.74500 Z62.40000 F20000.00000
G0 X154.74500 Y152.74500 Z62.20000 F20000.00000
; Layers: 2117
G0 X154.74500 Y152.74500 Z62.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.07100 Y152.74500 Z62.20000 E0.40676 F2400.00000
G1 X167.07100 Y165.07100 Z62.20000 E0.40676 F2400.00000
G1 X154.74500 Y165.07100 Z62.20000 E0.40676 F2400.00000
G1 X154.74500 Y152.74500 Z62.20000 E0.40676 F2400.00000
G1 X157.45444 Y152.74500 Z62.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2118
G0 X154.74500 Y152.74500 Z62.60000 F20000.00000
G0 X101.25500 Y152.74500 Z62.60000 F20000.00000
G0 X101.25500 Y152.74500 Z62.40000 F20000.00000
G0 X101.25500 Y152.74500 Z62.20000 F20000.00000
; Layers: 2119
G0 X101.25500 Y152.74500 Z62.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.25500 Y165.07100 Z62.20000 E0.40676 F2400.00000
G1 X88.92900 Y165.07100 Z62.20000 E0.40676 F2400.00000
G1 X88.92900 Y152.74500 Z62.20000 E0.40676 F2400.00000
G1 X101.25500 Y152.74500 Z62.20000 E0.40676 F2400.00000
G1 X101.25500 Y155.45444 Z62.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2120
G0 X101.25500 Y152.74500 Z62.60000 F20000.00000
G0 X101.01200 Y99.01200 Z62.60000 F20000.00000
G0 X101.01200 Y99.01200 Z62.40000 F20000.00000
; Layers: 2121
G0 X101.01200 Y99.01200 Z62.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.68600 Y99.01200 Z62.40000 E0.40676 F2400.00000
G1 X88.68600 Y86.68600 Z62.40000 E0.40676 F2400.00000
G1 X101.01200 Y86.68600 Z62.40000 E0.40676 F2400.00000
G1 X101.01200 Y99.01200 Z62.40000 E0.40676 F2400.00000
G1 X98.30255 Y99.01200 Z62.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2122
G0 X101.01200 Y99.01200 Z62.80000 F20000.00000
G0 X154.98801 Y99.01200 Z62.80000 F20000.00000
G0 X154.98801 Y99.01200 Z62.60000 F20000.00000
G0 X154.98801 Y99.01200 Z62.40000 F20000.00000
; Layers: 2123
G0 X154.98801 Y99.01200 Z62.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X154.98801 Y86.68600 Z62.40000 E0.40676 F2400.00000
G1 X167.31400 Y86.68600 Z62.40000 E0.40676 F2400.00000
G1 X167.31400 Y99.01200 Z62.40000 E0.40676 F2400.00000
G1 X154.98801 Y99.01200 Z62.40000 E0.40676 F2400.00000
G1 X154.98801 Y96.30255 Z62.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2124
G0 X154.98801 Y99.01200 Z62.80000 F20000.00000
G0 X154.98801 Y152.98801 Z62.80000 F20000.00000
G0 X154.98801 Y152.98801 Z62.60000 F20000.00000
G0 X154.98801 Y152.98801 Z62.40000 F20000.00000
; Layers: 2125
G0 X154.98801 Y152.98801 Z62.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.31400 Y152.98801 Z62.40000 E0.40676 F2400.00000
G1 X167.31400 Y165.31400 Z62.40000 E0.40676 F2400.00000
G1 X154.98801 Y165.31400 Z62.40000 E0.40676 F2400.00000
G1 X154.98801 Y152.98801 Z62.40000 E0.40676 F2400.00000
G1 X157.69745 Y152.98801 Z62.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2126
G0 X154.98801 Y152.98801 Z62.80000 F20000.00000
G0 X101.01200 Y152.98801 Z62.80000 F20000.00000
G0 X101.01200 Y152.98801 Z62.60000 F20000.00000
G0 X101.01200 Y152.98801 Z62.40000 F20000.00000
; Layers: 2127
G0 X101.01200 Y152.98801 Z62.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.01200 Y165.31400 Z62.40000 E0.40676 F2400.00000
G1 X88.68600 Y165.31400 Z62.40000 E0.40676 F2400.00000
G1 X88.68600 Y152.98801 Z62.40000 E0.40676 F2400.00000
G1 X101.01200 Y152.98801 Z62.40000 E0.40676 F2400.00000
G1 X101.01200 Y155.69745 Z62.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2128
G0 X101.01200 Y152.98801 Z62.80000 F20000.00000
G0 X100.76900 Y98.76900 Z62.80000 F20000.00000
G0 X100.76900 Y98.76900 Z62.60000 F20000.00000
; Layers: 2129
G0 X100.76900 Y98.76900 Z62.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.44300 Y98.76900 Z62.60000 E0.40676 F2400.00000
G1 X88.44300 Y86.44300 Z62.60000 E0.40676 F2400.00000
G1 X100.76900 Y86.44300 Z62.60000 E0.40676 F2400.00000
G1 X100.76900 Y98.76900 Z62.60000 E0.40676 F2400.00000
G1 X98.05955 Y98.76900 Z62.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2130
G0 X100.76900 Y98.76900 Z63.00000 F20000.00000
G0 X155.23100 Y98.76900 Z63.00000 F20000.00000
G0 X155.23100 Y98.76900 Z62.80000 F20000.00000
G0 X155.23100 Y98.76900 Z62.60000 F20000.00000
; Layers: 2131
G0 X155.23100 Y98.76900 Z62.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.23100 Y86.44300 Z62.60000 E0.40676 F2400.00000
G1 X167.55701 Y86.44300 Z62.60000 E0.40676 F2400.00000
G1 X167.55701 Y98.76900 Z62.60000 E0.40676 F2400.00000
G1 X155.23100 Y98.76900 Z62.60000 E0.40676 F2400.00000
G1 X155.23100 Y96.05955 Z62.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2132
G0 X155.23100 Y98.76900 Z63.00000 F20000.00000
G0 X155.23100 Y153.23100 Z63.00000 F20000.00000
G0 X155.23100 Y153.23100 Z62.80000 F20000.00000
G0 X155.23100 Y153.23100 Z62.60000 F20000.00000
; Layers: 2133
G0 X155.23100 Y153.23100 Z62.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.55701 Y153.23100 Z62.60000 E0.40676 F2400.00000
G1 X167.55701 Y165.55701 Z62.60000 E0.40676 F2400.00000
G1 X155.23100 Y165.55701 Z62.60000 E0.40676 F2400.00000
G1 X155.23100 Y153.23100 Z62.60000 E0.40676 F2400.00000
G1 X157.94045 Y153.23100 Z62.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2134
G0 X155.23100 Y153.23100 Z63.00000 F20000.00000
G0 X100.76900 Y153.23100 Z63.00000 F20000.00000
G0 X100.76900 Y153.23100 Z62.80000 F20000.00000
G0 X100.76900 Y153.23100 Z62.60000 F20000.00000
; Layers: 2135
G0 X100.76900 Y153.23100 Z62.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.76900 Y165.55701 Z62.60000 E0.40676 F2400.00000
G1 X88.44300 Y165.55701 Z62.60000 E0.40676 F2400.00000
G1 X88.44300 Y153.23100 Z62.60000 E0.40676 F2400.00000
G1 X100.76900 Y153.23100 Z62.60000 E0.40676 F2400.00000
G1 X100.76900 Y155.94045 Z62.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2136
G0 X100.76900 Y153.23100 Z63.00000 F20000.00000
G0 X100.52600 Y98.52600 Z63.00000 F20000.00000
G0 X100.52600 Y98.52600 Z62.80000 F20000.00000
; Layers: 2137
G0 X100.52600 Y98.52600 Z62.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X88.20000 Y98.52600 Z62.80000 E0.40676 F2400.00000
G1 X88.20000 Y86.20000 Z62.80000 E0.40676 F2400.00000
G1 X100.52600 Y86.20000 Z62.80000 E0.40676 F2400.00000
G1 X100.52600 Y98.52600 Z62.80000 E0.40676 F2400.00000
G1 X97.81655 Y98.52600 Z62.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2138
G0 X100.52600 Y98.52600 Z63.20000 F20000.00000
G0 X155.47400 Y98.52600 Z63.20000 F20000.00000
G0 X155.47400 Y98.52600 Z63.00000 F20000.00000
G0 X155.47400 Y98.52600 Z62.80000 F20000.00000
; Layers: 2139
G0 X155.47400 Y98.52600 Z62.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.47400 Y86.20000 Z62.80000 E0.40676 F2400.00000
G1 X167.80000 Y86.20000 Z62.80000 E0.40676 F2400.00000
G1 X167.80000 Y98.52600 Z62.80000 E0.40676 F2400.00000
G1 X155.47400 Y98.52600 Z62.80000 E0.40676 F2400.00000
G1 X155.47400 Y95.81655 Z62.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2140
G0 X155.47400 Y98.52600 Z63.20000 F20000.00000
G0 X155.47400 Y153.47400 Z63.20000 F20000.00000
G0 X155.47400 Y153.47400 Z63.00000 F20000.00000
G0 X155.47400 Y153.47400 Z62.80000 F20000.00000
; Layers: 2141
G0 X155.47400 Y153.47400 Z62.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X167.80000 Y153.47400 Z62.80000 E0.40676 F2400.00000
G1 X167.80000 Y165.80000 Z62.80000 E0.40676 F2400.00000
G1 X155.47400 Y165.80000 Z62.80000 E0.40676 F2400.00000
G1 X155.47400 Y153.47400 Z62.80000 E0.40676 F2400.00000
G1 X158.18345 Y153.47400 Z62.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2142
G0 X155.47400 Y153.47400 Z63.20000 F20000.00000
G0 X100.52600 Y153.47400 Z63.20000 F20000.00000
G0 X100.52600 Y153.47400 Z63.00000 F20000.00000
G0 X100.52600 Y153.47400 Z62.80000 F20000.00000
; Layers: 2143
G0 X100.52600 Y153.47400 Z62.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.52600 Y165.80000 Z62.80000 E0.40676 F2400.00000
G1 X88.20000 Y165.80000 Z62.80000 E0.40676 F2400.00000
G1 X88.20000 Y153.47400 Z62.80000 E0.40676 F2400.00000
G1 X100.52600 Y153.47400 Z62.80000 E0.40676 F2400.00000
G1 X100.52600 Y156.18345 Z62.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2144
G0 X100.52600 Y153.47400 Z63.20000 F20000.00000
G0 X100.28400 Y98.28400 Z63.20000 F20000.00000
G0 X100.28400 Y98.28400 Z63.00000 F20000.00000
; Layers: 2145
G0 X100.28400 Y98.28400 Z63.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.95800 Y98.28400 Z63.00000 E0.40676 F2400.00000
G1 X87.95800 Y85.95800 Z63.00000 E0.40676 F2400.00000
G1 X100.28400 Y85.95800 Z63.00000 E0.40676 F2400.00000
G1 X100.28400 Y98.28400 Z63.00000 E0.40676 F2400.00000
G1 X97.57455 Y98.28400 Z63.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2146
G0 X100.28400 Y98.28400 Z63.40000 F20000.00000
G0 X155.71600 Y98.28400 Z63.40000 F20000.00000
G0 X155.71600 Y98.28400 Z63.20000 F20000.00000
G0 X155.71600 Y98.28400 Z63.00000 F20000.00000
; Layers: 2147
G0 X155.71600 Y98.28400 Z63.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.71600 Y85.95800 Z63.00000 E0.40676 F2400.00000
G1 X168.04201 Y85.95800 Z63.00000 E0.40676 F2400.00000
G1 X168.04201 Y98.28400 Z63.00000 E0.40676 F2400.00000
G1 X155.71600 Y98.28400 Z63.00000 E0.40676 F2400.00000
G1 X155.71600 Y95.57455 Z63.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2148
G0 X155.71600 Y98.28400 Z63.40000 F20000.00000
G0 X155.71600 Y153.71600 Z63.40000 F20000.00000
G0 X155.71600 Y153.71600 Z63.20000 F20000.00000
G0 X155.71600 Y153.71600 Z63.00000 F20000.00000
; Layers: 2149
G0 X155.71600 Y153.71600 Z63.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.04201 Y153.71600 Z63.00000 E0.40676 F2400.00000
G1 X168.04201 Y166.04201 Z63.00000 E0.40676 F2400.00000
G1 X155.71600 Y166.04201 Z63.00000 E0.40676 F2400.00000
G1 X155.71600 Y153.71600 Z63.00000 E0.40676 F2400.00000
G1 X158.42545 Y153.71600 Z63.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2150
G0 X155.71600 Y153.71600 Z63.40000 F20000.00000
G0 X100.28400 Y153.71600 Z63.40000 F20000.00000
G0 X100.28400 Y153.71600 Z63.20000 F20000.00000
G0 X100.28400 Y153.71600 Z63.00000 F20000.00000
; Layers: 2151
G0 X100.28400 Y153.71600 Z63.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.28400 Y166.04201 Z63.00000 E0.40676 F2400.00000
G1 X87.95800 Y166.04201 Z63.00000 E0.40676 F2400.00000
G1 X87.95800 Y153.71600 Z63.00000 E0.40676 F2400.00000
G1 X100.28400 Y153.71600 Z63.00000 E0.40676 F2400.00000
G1 X100.04100 Y153.95900 Z63.00000 E0.01056 F2400.00000
; Layers: 2152
G0 X100.04100 Y153.95900 Z63.20000 F2400.00000
G1 X100.04100 Y166.28500 Z63.20000 E0.40676 F2400.00000
G1 X87.71500 Y166.28500 Z63.20000 E0.40676 F2400.00000
G1 X87.71500 Y153.95900 Z63.20000 E0.40676 F2400.00000
G1 X100.04100 Y153.95900 Z63.20000 E0.40676 F2400.00000
G1 X100.04100 Y156.66845 Z63.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2153
G0 X100.04100 Y153.95900 Z63.60000 F20000.00000
G0 X155.95900 Y153.95900 Z63.60000 F20000.00000
G0 X155.95900 Y153.95900 Z63.40000 F20000.00000
G0 X155.95900 Y153.95900 Z63.20000 F20000.00000
; Layers: 2154
G0 X155.95900 Y153.95900 Z63.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.28500 Y153.95900 Z63.20000 E0.40676 F2400.00000
G1 X168.28500 Y166.28500 Z63.20000 E0.40676 F2400.00000
G1 X155.95900 Y166.28500 Z63.20000 E0.40676 F2400.00000
G1 X155.95900 Y153.95900 Z63.20000 E0.40676 F2400.00000
G1 X158.66845 Y153.95900 Z63.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2155
G0 X155.95900 Y153.95900 Z63.60000 F20000.00000
G0 X155.95900 Y98.04100 Z63.60000 F20000.00000
G0 X155.95900 Y98.04100 Z63.40000 F20000.00000
G0 X155.95900 Y98.04100 Z63.20000 F20000.00000
; Layers: 2156
G0 X155.95900 Y98.04100 Z63.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X155.95900 Y85.71500 Z63.20000 E0.40676 F2400.00000
G1 X168.28500 Y85.71500 Z63.20000 E0.40676 F2400.00000
G1 X168.28500 Y98.04100 Z63.20000 E0.40676 F2400.00000
G1 X155.95900 Y98.04100 Z63.20000 E0.40676 F2400.00000
G1 X155.95900 Y95.33155 Z63.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2157
G0 X155.95900 Y98.04100 Z63.60000 F20000.00000
G0 X100.04100 Y98.04100 Z63.60000 F20000.00000
G0 X100.04100 Y98.04100 Z63.40000 F20000.00000
G0 X100.04100 Y98.04100 Z63.20000 F20000.00000
; Layers: 2158
G0 X100.04100 Y98.04100 Z63.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.71500 Y98.04100 Z63.20000 E0.40676 F2400.00000
G1 X87.71500 Y85.71500 Z63.20000 E0.40676 F2400.00000
G1 X100.04100 Y85.71500 Z63.20000 E0.40676 F2400.00000
G1 X100.04100 Y98.04100 Z63.20000 E0.40676 F2400.00000
G1 X97.33155 Y98.04100 Z63.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2159
G0 X100.04100 Y98.04100 Z63.60000 F20000.00000
G0 X99.79800 Y154.20200 Z63.60000 F20000.00000
G0 X99.79800 Y154.20200 Z63.40000 F20000.00000
; Layers: 2160
G0 X99.79800 Y154.20200 Z63.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.79800 Y166.52800 Z63.40000 E0.40676 F2400.00000
G1 X87.47200 Y166.52800 Z63.40000 E0.40676 F2400.00000
G1 X87.47200 Y154.20200 Z63.40000 E0.40676 F2400.00000
G1 X99.79800 Y154.20200 Z63.40000 E0.40676 F2400.00000
G1 X99.79800 Y156.91144 Z63.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2161
G0 X99.79800 Y154.20200 Z63.80000 F20000.00000
G0 X156.20200 Y154.20200 Z63.80000 F20000.00000
G0 X156.20200 Y154.20200 Z63.60000 F20000.00000
G0 X156.20200 Y154.20200 Z63.40000 F20000.00000
; Layers: 2162
G0 X156.20200 Y154.20200 Z63.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.52800 Y154.20200 Z63.40000 E0.40676 F2400.00000
G1 X168.52800 Y166.52800 Z63.40000 E0.40676 F2400.00000
G1 X156.20200 Y166.52800 Z63.40000 E0.40676 F2400.00000
G1 X156.20200 Y154.20200 Z63.40000 E0.40676 F2400.00000
G1 X158.91144 Y154.20200 Z63.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2163
G0 X156.20200 Y154.20200 Z63.80000 F20000.00000
G0 X156.20200 Y97.79800 Z63.80000 F20000.00000
G0 X156.20200 Y97.79800 Z63.60000 F20000.00000
G0 X156.20200 Y97.79800 Z63.40000 F20000.00000
; Layers: 2164
G0 X156.20200 Y97.79800 Z63.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.20200 Y85.47200 Z63.40000 E0.40676 F2400.00000
G1 X168.52800 Y85.47200 Z63.40000 E0.40676 F2400.00000
G1 X168.52800 Y97.79800 Z63.40000 E0.40676 F2400.00000
G1 X156.20200 Y97.79800 Z63.40000 E0.40676 F2400.00000
G1 X156.20200 Y95.08855 Z63.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2165
G0 X156.20200 Y97.79800 Z63.80000 F20000.00000
G0 X99.79800 Y97.79800 Z63.80000 F20000.00000
G0 X99.79800 Y97.79800 Z63.60000 F20000.00000
G0 X99.79800 Y97.79800 Z63.40000 F20000.00000
; Layers: 2166
G0 X99.79800 Y97.79800 Z63.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.47200 Y97.79800 Z63.40000 E0.40676 F2400.00000
G1 X87.47200 Y85.47200 Z63.40000 E0.40676 F2400.00000
G1 X99.79800 Y85.47200 Z63.40000 E0.40676 F2400.00000
G1 X99.79800 Y97.79800 Z63.40000 E0.40676 F2400.00000
G1 X97.08855 Y97.79800 Z63.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2167
G0 X99.79800 Y97.79800 Z63.80000 F20000.00000
G0 X99.55500 Y154.44501 Z63.80000 F20000.00000
G0 X99.55500 Y154.44501 Z63.60000 F20000.00000
; Layers: 2168
G0 X99.55500 Y154.44501 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.55500 Y166.77000 Z63.60000 E0.40672 F2400.00000
G1 X87.23000 Y166.77000 Z63.60000 E0.40672 F2400.00000
G1 X87.23000 Y154.44501 Z63.60000 E0.40672 F2400.00000
G1 X99.55500 Y154.44501 Z63.60000 E0.40672 F2400.00000
G1 X99.55500 Y157.15445 Z63.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2169
G0 X99.55500 Y154.44501 Z64.00000 F20000.00000
G0 X156.44501 Y154.44501 Z64.00000 F20000.00000
G0 X156.44501 Y154.44501 Z63.80000 F20000.00000
G0 X156.44501 Y154.44501 Z63.60000 F20000.00000
; Layers: 2170
G0 X156.44501 Y154.44501 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X168.77000 Y154.44501 Z63.60000 E0.40672 F2400.00000
G1 X168.77000 Y166.77000 Z63.60000 E0.40672 F2400.00000
G1 X156.44501 Y166.77000 Z63.60000 E0.40672 F2400.00000
G1 X156.44501 Y154.44501 Z63.60000 E0.40672 F2400.00000
G1 X159.15445 Y154.44501 Z63.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2171
G0 X156.44501 Y154.44501 Z64.00000 F20000.00000
G0 X156.44501 Y97.55500 Z64.00000 F20000.00000
G0 X156.44501 Y97.55500 Z63.80000 F20000.00000
G0 X156.44501 Y97.55500 Z63.60000 F20000.00000
; Layers: 2172
G0 X156.44501 Y97.55500 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.44501 Y85.23000 Z63.60000 E0.40672 F2400.00000
G1 X168.77000 Y85.23000 Z63.60000 E0.40672 F2400.00000
G1 X168.77000 Y97.55500 Z63.60000 E0.40672 F2400.00000
G1 X156.44501 Y97.55500 Z63.60000 E0.40672 F2400.00000
G1 X156.44501 Y94.84555 Z63.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2173
G0 X156.44501 Y97.55500 Z64.00000 F20000.00000
G0 X99.55500 Y97.55500 Z64.00000 F20000.00000
G0 X99.55500 Y97.55500 Z63.80000 F20000.00000
G0 X99.55500 Y97.55500 Z63.60000 F20000.00000
; Layers: 2174
G0 X99.55500 Y97.55500 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X87.23000 Y97.55500 Z63.60000 E0.40672 F2400.00000
G1 X87.23000 Y85.23000 Z63.60000 E0.40672 F2400.00000
G1 X99.55500 Y85.23000 Z63.60000 E0.40672 F2400.00000
G1 X99.55500 Y97.55500 Z63.60000 E0.40672 F2400.00000
G1 X96.84555 Y97.55500 Z63.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2175
G0 X99.55500 Y97.55500 Z64.00000 F20000.00000
G0 X99.31200 Y154.68800 Z64.00000 F20000.00000
G0 X99.31200 Y154.68800 Z63.80000 F20000.00000
; Layers: 2176
G0 X99.31200 Y154.68800 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.31200 Y167.01300 Z63.80000 E0.40672 F2400.00000
G1 X86.98700 Y167.01300 Z63.80000 E0.40672 F2400.00000
G1 X86.98700 Y154.68800 Z63.80000 E0.40672 F2400.00000
G1 X99.31200 Y154.68800 Z63.80000 E0.40672 F2400.00000
G1 X99.31200 Y157.39745 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2177
G0 X99.31200 Y154.68800 Z64.20000 F20000.00000
G0 X156.68800 Y154.68800 Z64.20000 F20000.00000
G0 X156.68800 Y154.68800 Z64.00000 F20000.00000
G0 X156.68800 Y154.68800 Z63.80000 F20000.00000
; Layers: 2178
G0 X156.68800 Y154.68800 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.01300 Y154.68800 Z63.80000 E0.40672 F2400.00000
G1 X169.01300 Y167.01300 Z63.80000 E0.40672 F2400.00000
G1 X156.68800 Y167.01300 Z63.80000 E0.40672 F2400.00000
G1 X156.68800 Y154.68800 Z63.80000 E0.40672 F2400.00000
G1 X159.39745 Y154.68800 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2179
G0 X156.68800 Y154.68800 Z64.20000 F20000.00000
G0 X156.68800 Y97.31200 Z64.20000 F20000.00000
G0 X156.68800 Y97.31200 Z64.00000 F20000.00000
G0 X156.68800 Y97.31200 Z63.80000 F20000.00000
; Layers: 2180
G0 X156.68800 Y97.31200 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.68800 Y84.98700 Z63.80000 E0.40672 F2400.00000
G1 X169.01300 Y84.98700 Z63.80000 E0.40672 F2400.00000
G1 X169.01300 Y97.31200 Z63.80000 E0.40672 F2400.00000
G1 X156.68800 Y97.31200 Z63.80000 E0.40672 F2400.00000
G1 X156.68800 Y94.60255 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2181
G0 X156.68800 Y97.31200 Z64.20000 F20000.00000
G0 X99.31200 Y97.31200 Z64.20000 F20000.00000
G0 X99.31200 Y97.31200 Z64.00000 F20000.00000
G0 X99.31200 Y97.31200 Z63.80000 F20000.00000
; Layers: 2182
G0 X99.31200 Y97.31200 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.98700 Y97.31200 Z63.80000 E0.40672 F2400.00000
G1 X86.98700 Y84.98700 Z63.80000 E0.40672 F2400.00000
G1 X99.31200 Y84.98700 Z63.80000 E0.40672 F2400.00000
G1 X99.31200 Y97.31200 Z63.80000 E0.40672 F2400.00000
G1 X96.60255 Y97.31200 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2183
G0 X99.31200 Y97.31200 Z64.20000 F20000.00000
G0 X99.06900 Y154.93100 Z64.20000 F20000.00000
G0 X99.06900 Y154.93100 Z64.00000 F20000.00000
; Layers: 2184
G0 X99.06900 Y154.93100 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.06900 Y167.25600 Z64.00000 E0.40672 F2400.00000
G1 X86.74400 Y167.25600 Z64.00000 E0.40672 F2400.00000
G1 X86.74400 Y154.93100 Z64.00000 E0.40672 F2400.00000
G1 X99.06900 Y154.93100 Z64.00000 E0.40672 F2400.00000
G1 X99.06900 Y157.64045 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2185
G0 X99.06900 Y154.93100 Z64.40000 F20000.00000
G0 X156.93100 Y154.93100 Z64.40000 F20000.00000
G0 X156.93100 Y154.93100 Z64.20000 F20000.00000
G0 X156.93100 Y154.93100 Z64.00000 F20000.00000
; Layers: 2186
G0 X156.93100 Y154.93100 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.25600 Y154.93100 Z64.00000 E0.40672 F2400.00000
G1 X169.25600 Y167.25600 Z64.00000 E0.40672 F2400.00000
G1 X156.93100 Y167.25600 Z64.00000 E0.40672 F2400.00000
G1 X156.93100 Y154.93100 Z64.00000 E0.40672 F2400.00000
G1 X159.64045 Y154.93100 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2187
G0 X156.93100 Y154.93100 Z64.40000 F20000.00000
G0 X156.93100 Y97.06900 Z64.40000 F20000.00000
G0 X156.93100 Y97.06900 Z64.20000 F20000.00000
G0 X156.93100 Y97.06900 Z64.00000 F20000.00000
; Layers: 2188
G0 X156.93100 Y97.06900 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X156.93100 Y84.74400 Z64.00000 E0.40672 F2400.00000
G1 X169.25600 Y84.74400 Z64.00000 E0.40672 F2400.00000
G1 X169.25600 Y97.06900 Z64.00000 E0.40672 F2400.00000
G1 X156.93100 Y97.06900 Z64.00000 E0.40672 F2400.00000
G1 X156.93100 Y94.35955 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2189
G0 X156.93100 Y97.06900 Z64.40000 F20000.00000
G0 X99.06900 Y97.06900 Z64.40000 F20000.00000
G0 X99.06900 Y97.06900 Z64.20000 F20000.00000
G0 X99.06900 Y97.06900 Z64.00000 F20000.00000
; Layers: 2190
G0 X99.06900 Y97.06900 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.74400 Y97.06900 Z64.00000 E0.40672 F2400.00000
G1 X86.74400 Y84.74400 Z64.00000 E0.40672 F2400.00000
G1 X99.06900 Y84.74400 Z64.00000 E0.40672 F2400.00000
G1 X99.06900 Y97.06900 Z64.00000 E0.40672 F2400.00000
G1 X96.35955 Y97.06900 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2191
G0 X99.06900 Y97.06900 Z64.40000 F20000.00000
G0 X98.82600 Y155.17400 Z64.40000 F20000.00000
G0 X98.82600 Y155.17400 Z64.20000 F20000.00000
; Layers: 2192
G0 X98.82600 Y155.17400 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.82600 Y167.49800 Z64.20000 E0.40669 F2400.00000
G1 X86.50200 Y167.49800 Z64.20000 E0.40669 F2400.00000
G1 X86.50200 Y155.17400 Z64.20000 E0.40669 F2400.00000
G1 X98.82600 Y155.17400 Z64.20000 E0.40669 F2400.00000
G1 X98.82600 Y157.88344 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2193
G0 X98.82600 Y155.17400 Z64.60000 F20000.00000
G0 X157.17400 Y155.17400 Z64.60000 F20000.00000
G0 X157.17400 Y155.17400 Z64.40000 F20000.00000
G0 X157.17400 Y155.17400 Z64.20000 F20000.00000
; Layers: 2194
G0 X157.17400 Y155.17400 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.49800 Y155.17400 Z64.20000 E0.40669 F2400.00000
G1 X169.49800 Y167.49800 Z64.20000 E0.40669 F2400.00000
G1 X157.17400 Y167.49800 Z64.20000 E0.40669 F2400.00000
G1 X157.17400 Y155.17400 Z64.20000 E0.40669 F2400.00000
G1 X159.88344 Y155.17400 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2195
G0 X157.17400 Y155.17400 Z64.60000 F20000.00000
G0 X157.17400 Y96.82600 Z64.60000 F20000.00000
G0 X157.17400 Y96.82600 Z64.40000 F20000.00000
G0 X157.17400 Y96.82600 Z64.20000 F20000.00000
; Layers: 2196
G0 X157.17400 Y96.82600 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.17400 Y84.50200 Z64.20000 E0.40669 F2400.00000
G1 X169.49800 Y84.50200 Z64.20000 E0.40669 F2400.00000
G1 X169.49800 Y96.82600 Z64.20000 E0.40669 F2400.00000
G1 X157.17400 Y96.82600 Z64.20000 E0.40669 F2400.00000
G1 X157.17400 Y94.11655 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2197
G0 X157.17400 Y96.82600 Z64.60000 F20000.00000
G0 X98.82600 Y96.82600 Z64.60000 F20000.00000
G0 X98.82600 Y96.82600 Z64.40000 F20000.00000
G0 X98.82600 Y96.82600 Z64.20000 F20000.00000
; Layers: 2198
G0 X98.82600 Y96.82600 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.50200 Y96.82600 Z64.20000 E0.40669 F2400.00000
G1 X86.50200 Y84.50200 Z64.20000 E0.40669 F2400.00000
G1 X98.82600 Y84.50200 Z64.20000 E0.40669 F2400.00000
G1 X98.82600 Y96.82600 Z64.20000 E0.40669 F2400.00000
G1 X96.11655 Y96.82600 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2199
G0 X98.82600 Y96.82600 Z64.60000 F20000.00000
G0 X98.58400 Y155.41600 Z64.60000 F20000.00000
G0 X98.58400 Y155.41600 Z64.40000 F20000.00000
; Layers: 2200
G0 X98.58400 Y155.41600 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.58400 Y167.74100 Z64.40000 E0.40672 F2400.00000
G1 X86.25900 Y167.74100 Z64.40000 E0.40672 F2400.00000
G1 X86.25900 Y155.41600 Z64.40000 E0.40672 F2400.00000
G1 X98.58400 Y155.41600 Z64.40000 E0.40672 F2400.00000
G1 X98.58400 Y158.12545 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2201
G0 X98.58400 Y155.41600 Z64.80000 F20000.00000
G0 X157.41600 Y155.41600 Z64.80000 F20000.00000
G0 X157.41600 Y155.41600 Z64.60000 F20000.00000
G0 X157.41600 Y155.41600 Z64.40000 F20000.00000
; Layers: 2202
G0 X157.41600 Y155.41600 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.74100 Y155.41600 Z64.40000 E0.40672 F2400.00000
G1 X169.74100 Y167.74100 Z64.40000 E0.40672 F2400.00000
G1 X157.41600 Y167.74100 Z64.40000 E0.40672 F2400.00000
G1 X157.41600 Y155.41600 Z64.40000 E0.40672 F2400.00000
G1 X160.12545 Y155.41600 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2203
G0 X157.41600 Y155.41600 Z64.80000 F20000.00000
G0 X157.41600 Y96.58400 Z64.80000 F20000.00000
G0 X157.41600 Y96.58400 Z64.60000 F20000.00000
G0 X157.41600 Y96.58400 Z64.40000 F20000.00000
; Layers: 2204
G0 X157.41600 Y96.58400 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.41600 Y84.25900 Z64.40000 E0.40672 F2400.00000
G1 X169.74100 Y84.25900 Z64.40000 E0.40672 F2400.00000
G1 X169.74100 Y96.58400 Z64.40000 E0.40672 F2400.00000
G1 X157.41600 Y96.58400 Z64.40000 E0.40672 F2400.00000
G1 X157.41600 Y93.87455 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2205
G0 X157.41600 Y96.58400 Z64.80000 F20000.00000
G0 X98.58400 Y96.58400 Z64.80000 F20000.00000
G0 X98.58400 Y96.58400 Z64.60000 F20000.00000
G0 X98.58400 Y96.58400 Z64.40000 F20000.00000
; Layers: 2206
G0 X98.58400 Y96.58400 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.25900 Y96.58400 Z64.40000 E0.40672 F2400.00000
G1 X86.25900 Y84.25900 Z64.40000 E0.40672 F2400.00000
G1 X98.58400 Y84.25900 Z64.40000 E0.40672 F2400.00000
G1 X98.58400 Y96.58400 Z64.40000 E0.40672 F2400.00000
G1 X95.87455 Y96.58400 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2207
G0 X98.58400 Y96.58400 Z64.80000 F20000.00000
G0 X98.34100 Y155.65900 Z64.80000 F20000.00000
G0 X98.34100 Y155.65900 Z64.60000 F20000.00000
; Layers: 2208
G0 X98.34100 Y155.65900 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.34100 Y167.98399 Z64.60000 E0.40672 F2400.00000
G1 X86.01600 Y167.98399 Z64.60000 E0.40673 F2400.00000
G1 X86.01600 Y155.65900 Z64.60000 E0.40672 F2400.00000
G1 X98.34100 Y155.65900 Z64.60000 E0.40673 F2400.00000
G1 X98.34100 Y158.36844 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2209
G0 X98.34100 Y155.65900 Z65.00000 F20000.00000
G0 X157.65900 Y155.65900 Z65.00000 F20000.00000
G0 X157.65900 Y155.65900 Z64.80000 F20000.00000
G0 X157.65900 Y155.65900 Z64.60000 F20000.00000
; Layers: 2210
G0 X157.65900 Y155.65900 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X169.98399 Y155.65900 Z64.60000 E0.40672 F2400.00000
G1 X169.98399 Y167.98399 Z64.60000 E0.40672 F2400.00000
G1 X157.65900 Y167.98399 Z64.60000 E0.40672 F2400.00000
G1 X157.65900 Y155.65900 Z64.60000 E0.40672 F2400.00000
G1 X160.36844 Y155.65900 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2211
G0 X157.65900 Y155.65900 Z65.00000 F20000.00000
G0 X157.65900 Y96.34100 Z65.00000 F20000.00000
G0 X157.65900 Y96.34100 Z64.80000 F20000.00000
G0 X157.65900 Y96.34100 Z64.60000 F20000.00000
; Layers: 2212
G0 X157.65900 Y96.34100 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.65900 Y84.01600 Z64.60000 E0.40673 F2400.00000
G1 X169.98399 Y84.01600 Z64.60000 E0.40672 F2400.00000
G1 X169.98399 Y96.34100 Z64.60000 E0.40673 F2400.00000
G1 X157.65900 Y96.34100 Z64.60000 E0.40672 F2400.00000
G1 X157.65900 Y93.63156 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2213
G0 X157.65900 Y96.34100 Z65.00000 F20000.00000
G0 X98.34100 Y96.34100 Z65.00000 F20000.00000
G0 X98.34100 Y96.34100 Z64.80000 F20000.00000
G0 X98.34100 Y96.34100 Z64.60000 F20000.00000
; Layers: 2214
G0 X98.34100 Y96.34100 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X86.01600 Y96.34100 Z64.60000 E0.40673 F2400.00000
G1 X86.01600 Y84.01600 Z64.60000 E0.40673 F2400.00000
G1 X98.34100 Y84.01600 Z64.60000 E0.40673 F2400.00000
G1 X98.34100 Y96.34100 Z64.60000 E0.40673 F2400.00000
G1 X95.63156 Y96.34100 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2215
G0 X98.34100 Y96.34100 Z65.00000 F20000.00000
G0 X98.09800 Y155.90199 Z65.00000 F20000.00000
G0 X98.09800 Y155.90199 Z64.80000 F20000.00000
; Layers: 2216
G0 X98.09800 Y155.90199 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.09800 Y168.22600 Z64.80000 E0.40669 F2400.00000
G1 X85.77400 Y168.22600 Z64.80000 E0.40669 F2400.00000
G1 X85.77400 Y155.90199 Z64.80000 E0.40669 F2400.00000
G1 X98.09800 Y155.90199 Z64.80000 E0.40669 F2400.00000
G1 X98.09800 Y158.61144 Z64.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2217
G0 X98.09800 Y155.90199 Z65.20000 F20000.00000
G0 X157.90199 Y155.90199 Z65.20000 F20000.00000
G0 X157.90199 Y155.90199 Z65.00000 F20000.00000
G0 X157.90199 Y155.90199 Z64.80000 F20000.00000
; Layers: 2218
G0 X157.90199 Y155.90199 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.22600 Y155.90199 Z64.80000 E0.40669 F2400.00000
G1 X170.22600 Y168.22600 Z64.80000 E0.40669 F2400.00000
G1 X157.90199 Y168.22600 Z64.80000 E0.40669 F2400.00000
G1 X157.90199 Y155.90199 Z64.80000 E0.40669 F2400.00000
G1 X160.61144 Y155.90199 Z64.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2219
G0 X157.90199 Y155.90199 Z65.20000 F20000.00000
G0 X157.90199 Y96.09800 Z65.20000 F20000.00000
G0 X157.90199 Y96.09800 Z65.00000 F20000.00000
G0 X157.90199 Y96.09800 Z64.80000 F20000.00000
; Layers: 2220
G0 X157.90199 Y96.09800 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.90199 Y83.77400 Z64.80000 E0.40669 F2400.00000
G1 X170.22600 Y83.77400 Z64.80000 E0.40669 F2400.00000
G1 X170.22600 Y96.09800 Z64.80000 E0.40669 F2400.00000
G1 X157.90199 Y96.09800 Z64.80000 E0.40669 F2400.00000
G1 X157.90199 Y93.38855 Z64.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2221
G0 X157.90199 Y96.09800 Z65.20000 F20000.00000
G0 X98.09800 Y96.09800 Z65.20000 F20000.00000
G0 X98.09800 Y96.09800 Z65.00000 F20000.00000
G0 X98.09800 Y96.09800 Z64.80000 F20000.00000
; Layers: 2222
G0 X98.09800 Y96.09800 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.77400 Y96.09800 Z64.80000 E0.40669 F2400.00000
G1 X85.77400 Y83.77400 Z64.80000 E0.40669 F2400.00000
G1 X98.09800 Y83.77400 Z64.80000 E0.40669 F2400.00000
G1 X98.09800 Y96.09800 Z64.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z64.80000 E0.00293 F2400.00000
; Layers: 2223
G0 X98.03400 Y96.03400 Z65.00000 F2400.00000
G1 X85.71000 Y96.03400 Z65.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z65.00000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z65.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z65.00000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2224
G0 X98.03400 Y96.03400 Z65.40000 F20000.00000
G0 X157.96600 Y96.03400 Z65.40000 F20000.00000
G0 X157.96600 Y96.03400 Z65.20000 F20000.00000
G0 X157.96600 Y96.03400 Z65.00000 F20000.00000
; Layers: 2225
G0 X157.96600 Y96.03400 Z65.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z65.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z65.00000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z65.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z65.00000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2226
G0 X157.96600 Y96.03400 Z65.40000 F20000.00000
G0 X157.96600 Y155.96600 Z65.40000 F20000.00000
G0 X157.96600 Y155.96600 Z65.20000 F20000.00000
G0 X157.96600 Y155.96600 Z65.00000 F20000.00000
; Layers: 2227
G0 X157.96600 Y155.96600 Z65.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z65.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z65.00000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z65.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z65.00000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2228
G0 X157.96600 Y155.96600 Z65.40000 F20000.00000
G0 X98.03400 Y155.96600 Z65.40000 F20000.00000
G0 X98.03400 Y155.96600 Z65.20000 F20000.00000
G0 X98.03400 Y155.96600 Z65.00000 F20000.00000
; Layers: 2229
G0 X98.03400 Y155.96600 Z65.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z65.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z65.00000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z65.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z65.00000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2230
G0 X98.03400 Y155.96600 Z65.40000 F20000.00000
G0 X98.03400 Y96.03400 Z65.40000 F20000.00000
G0 X98.03400 Y96.03400 Z65.20000 F20000.00000
; Layers: 2231
G0 X98.03400 Y96.03400 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z65.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z65.20000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z65.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z65.20000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2232
G0 X98.03400 Y96.03400 Z65.60000 F20000.00000
G0 X157.96600 Y96.03400 Z65.60000 F20000.00000
G0 X157.96600 Y96.03400 Z65.40000 F20000.00000
G0 X157.96600 Y96.03400 Z65.20000 F20000.00000
; Layers: 2233
G0 X157.96600 Y96.03400 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z65.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z65.20000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z65.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z65.20000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2234
G0 X157.96600 Y96.03400 Z65.60000 F20000.00000
G0 X157.96600 Y155.96600 Z65.60000 F20000.00000
G0 X157.96600 Y155.96600 Z65.40000 F20000.00000
G0 X157.96600 Y155.96600 Z65.20000 F20000.00000
; Layers: 2235
G0 X157.96600 Y155.96600 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z65.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z65.20000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z65.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z65.20000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2236
G0 X157.96600 Y155.96600 Z65.60000 F20000.00000
G0 X98.03400 Y155.96600 Z65.60000 F20000.00000
G0 X98.03400 Y155.96600 Z65.40000 F20000.00000
G0 X98.03400 Y155.96600 Z65.20000 F20000.00000
; Layers: 2237
G0 X98.03400 Y155.96600 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z65.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z65.20000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z65.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z65.20000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2238
G0 X98.03400 Y155.96600 Z65.60000 F20000.00000
G0 X98.03400 Y96.03400 Z65.60000 F20000.00000
G0 X98.03400 Y96.03400 Z65.40000 F20000.00000
; Layers: 2239
G0 X98.03400 Y96.03400 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z65.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z65.40000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z65.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z65.40000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2240
G0 X98.03400 Y96.03400 Z65.80000 F20000.00000
G0 X157.96600 Y96.03400 Z65.80000 F20000.00000
G0 X157.96600 Y96.03400 Z65.60000 F20000.00000
G0 X157.96600 Y96.03400 Z65.40000 F20000.00000
; Layers: 2241
G0 X157.96600 Y96.03400 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z65.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z65.40000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z65.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z65.40000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2242
G0 X157.96600 Y96.03400 Z65.80000 F20000.00000
G0 X157.96600 Y155.96600 Z65.80000 F20000.00000
G0 X157.96600 Y155.96600 Z65.60000 F20000.00000
G0 X157.96600 Y155.96600 Z65.40000 F20000.00000
; Layers: 2243
G0 X157.96600 Y155.96600 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z65.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z65.40000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z65.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z65.40000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2244
G0 X157.96600 Y155.96600 Z65.80000 F20000.00000
G0 X98.03400 Y155.96600 Z65.80000 F20000.00000
G0 X98.03400 Y155.96600 Z65.60000 F20000.00000
G0 X98.03400 Y155.96600 Z65.40000 F20000.00000
; Layers: 2245
G0 X98.03400 Y155.96600 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z65.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z65.40000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z65.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z65.40000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2246
G0 X98.03400 Y155.96600 Z65.80000 F20000.00000
G0 X98.03400 Y96.03400 Z65.80000 F20000.00000
G0 X98.03400 Y96.03400 Z65.60000 F20000.00000
; Layers: 2247
G0 X98.03400 Y96.03400 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z65.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z65.60000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z65.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z65.60000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2248
G0 X98.03400 Y96.03400 Z66.00000 F20000.00000
G0 X157.96600 Y96.03400 Z66.00000 F20000.00000
G0 X157.96600 Y96.03400 Z65.80000 F20000.00000
G0 X157.96600 Y96.03400 Z65.60000 F20000.00000
; Layers: 2249
G0 X157.96600 Y96.03400 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z65.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z65.60000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z65.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z65.60000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2250
G0 X157.96600 Y96.03400 Z66.00000 F20000.00000
G0 X157.96600 Y155.96600 Z66.00000 F20000.00000
G0 X157.96600 Y155.96600 Z65.80000 F20000.00000
G0 X157.96600 Y155.96600 Z65.60000 F20000.00000
; Layers: 2251
G0 X157.96600 Y155.96600 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z65.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z65.60000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z65.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z65.60000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2252
G0 X157.96600 Y155.96600 Z66.00000 F20000.00000
G0 X98.03400 Y155.96600 Z66.00000 F20000.00000
G0 X98.03400 Y155.96600 Z65.80000 F20000.00000
G0 X98.03400 Y155.96600 Z65.60000 F20000.00000
; Layers: 2253
G0 X98.03400 Y155.96600 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z65.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z65.60000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z65.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z65.60000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2254
G0 X98.03400 Y155.96600 Z66.00000 F20000.00000
G0 X98.03400 Y96.03400 Z66.00000 F20000.00000
G0 X98.03400 Y96.03400 Z65.80000 F20000.00000
; Layers: 2255
G0 X98.03400 Y96.03400 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z65.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z65.80000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z65.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z65.80000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2256
G0 X98.03400 Y96.03400 Z66.20000 F20000.00000
G0 X157.96600 Y96.03400 Z66.20000 F20000.00000
G0 X157.96600 Y96.03400 Z66.00000 F20000.00000
G0 X157.96600 Y96.03400 Z65.80000 F20000.00000
; Layers: 2257
G0 X157.96600 Y96.03400 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z65.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z65.80000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z65.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z65.80000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2258
G0 X157.96600 Y96.03400 Z66.20000 F20000.00000
G0 X157.96600 Y155.96600 Z66.20000 F20000.00000
G0 X157.96600 Y155.96600 Z66.00000 F20000.00000
G0 X157.96600 Y155.96600 Z65.80000 F20000.00000
; Layers: 2259
G0 X157.96600 Y155.96600 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z65.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z65.80000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z65.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z65.80000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2260
G0 X157.96600 Y155.96600 Z66.20000 F20000.00000
G0 X98.03400 Y155.96600 Z66.20000 F20000.00000
G0 X98.03400 Y155.96600 Z66.00000 F20000.00000
G0 X98.03400 Y155.96600 Z65.80000 F20000.00000
; Layers: 2261
G0 X98.03400 Y155.96600 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z65.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z65.80000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z65.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z65.80000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2262
G0 X98.03400 Y155.96600 Z66.20000 F20000.00000
G0 X98.03400 Y96.03400 Z66.20000 F20000.00000
G0 X98.03400 Y96.03400 Z66.00000 F20000.00000
; Layers: 2263
G0 X98.03400 Y96.03400 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z66.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z66.00000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z66.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z66.00000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2264
G0 X98.03400 Y96.03400 Z66.40000 F20000.00000
G0 X157.96600 Y96.03400 Z66.40000 F20000.00000
G0 X157.96600 Y96.03400 Z66.20000 F20000.00000
G0 X157.96600 Y96.03400 Z66.00000 F20000.00000
; Layers: 2265
G0 X157.96600 Y96.03400 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z66.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z66.00000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z66.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z66.00000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2266
G0 X157.96600 Y96.03400 Z66.40000 F20000.00000
G0 X157.96600 Y155.96600 Z66.40000 F20000.00000
G0 X157.96600 Y155.96600 Z66.20000 F20000.00000
G0 X157.96600 Y155.96600 Z66.00000 F20000.00000
; Layers: 2267
G0 X157.96600 Y155.96600 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z66.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z66.00000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z66.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z66.00000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2268
G0 X157.96600 Y155.96600 Z66.40000 F20000.00000
G0 X98.03400 Y155.96600 Z66.40000 F20000.00000
G0 X98.03400 Y155.96600 Z66.20000 F20000.00000
G0 X98.03400 Y155.96600 Z66.00000 F20000.00000
; Layers: 2269
G0 X98.03400 Y155.96600 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z66.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z66.00000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z66.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z66.00000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2270
G0 X98.03400 Y155.96600 Z66.40000 F20000.00000
G0 X98.03400 Y96.03400 Z66.40000 F20000.00000
G0 X98.03400 Y96.03400 Z66.20000 F20000.00000
; Layers: 2271
G0 X98.03400 Y96.03400 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z66.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z66.20000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z66.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z66.20000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2272
G0 X98.03400 Y96.03400 Z66.60000 F20000.00000
G0 X157.96600 Y96.03400 Z66.60000 F20000.00000
G0 X157.96600 Y96.03400 Z66.40000 F20000.00000
G0 X157.96600 Y96.03400 Z66.20000 F20000.00000
; Layers: 2273
G0 X157.96600 Y96.03400 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z66.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z66.20000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z66.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z66.20000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2274
G0 X157.96600 Y96.03400 Z66.60000 F20000.00000
G0 X157.96600 Y155.96600 Z66.60000 F20000.00000
G0 X157.96600 Y155.96600 Z66.40000 F20000.00000
G0 X157.96600 Y155.96600 Z66.20000 F20000.00000
; Layers: 2275
G0 X157.96600 Y155.96600 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z66.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z66.20000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z66.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z66.20000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2276
G0 X157.96600 Y155.96600 Z66.60000 F20000.00000
G0 X98.03400 Y155.96600 Z66.60000 F20000.00000
G0 X98.03400 Y155.96600 Z66.40000 F20000.00000
G0 X98.03400 Y155.96600 Z66.20000 F20000.00000
; Layers: 2277
G0 X98.03400 Y155.96600 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z66.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z66.20000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z66.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z66.20000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2278
G0 X98.03400 Y155.96600 Z66.60000 F20000.00000
G0 X98.03400 Y96.03400 Z66.60000 F20000.00000
G0 X98.03400 Y96.03400 Z66.40000 F20000.00000
; Layers: 2279
G0 X98.03400 Y96.03400 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z66.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z66.40000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z66.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z66.40000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2280
G0 X98.03400 Y96.03400 Z66.80000 F20000.00000
G0 X157.96600 Y96.03400 Z66.80000 F20000.00000
G0 X157.96600 Y96.03400 Z66.60000 F20000.00000
G0 X157.96600 Y96.03400 Z66.40000 F20000.00000
; Layers: 2281
G0 X157.96600 Y96.03400 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z66.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z66.40000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z66.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z66.40000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2282
G0 X157.96600 Y96.03400 Z66.80000 F20000.00000
G0 X157.96600 Y155.96600 Z66.80000 F20000.00000
G0 X157.96600 Y155.96600 Z66.60000 F20000.00000
G0 X157.96600 Y155.96600 Z66.40000 F20000.00000
; Layers: 2283
G0 X157.96600 Y155.96600 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z66.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z66.40000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z66.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z66.40000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2284
G0 X157.96600 Y155.96600 Z66.80000 F20000.00000
G0 X98.03400 Y155.96600 Z66.80000 F20000.00000
G0 X98.03400 Y155.96600 Z66.60000 F20000.00000
G0 X98.03400 Y155.96600 Z66.40000 F20000.00000
; Layers: 2285
G0 X98.03400 Y155.96600 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z66.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z66.40000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z66.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z66.40000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2286
G0 X98.03400 Y155.96600 Z66.80000 F20000.00000
G0 X98.03400 Y96.03400 Z66.80000 F20000.00000
G0 X98.03400 Y96.03400 Z66.60000 F20000.00000
; Layers: 2287
G0 X98.03400 Y96.03400 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z66.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z66.60000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z66.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z66.60000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2288
G0 X98.03400 Y96.03400 Z67.00000 F20000.00000
G0 X157.96600 Y96.03400 Z67.00000 F20000.00000
G0 X157.96600 Y96.03400 Z66.80000 F20000.00000
G0 X157.96600 Y96.03400 Z66.60000 F20000.00000
; Layers: 2289
G0 X157.96600 Y96.03400 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z66.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z66.60000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z66.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z66.60000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2290
G0 X157.96600 Y96.03400 Z67.00000 F20000.00000
G0 X157.96600 Y155.96600 Z67.00000 F20000.00000
G0 X157.96600 Y155.96600 Z66.80000 F20000.00000
G0 X157.96600 Y155.96600 Z66.60000 F20000.00000
; Layers: 2291
G0 X157.96600 Y155.96600 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z66.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z66.60000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z66.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z66.60000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2292
G0 X157.96600 Y155.96600 Z67.00000 F20000.00000
G0 X98.03400 Y155.96600 Z67.00000 F20000.00000
G0 X98.03400 Y155.96600 Z66.80000 F20000.00000
G0 X98.03400 Y155.96600 Z66.60000 F20000.00000
; Layers: 2293
G0 X98.03400 Y155.96600 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z66.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z66.60000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z66.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z66.60000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2294
G0 X98.03400 Y155.96600 Z67.00000 F20000.00000
G0 X98.03400 Y96.03400 Z67.00000 F20000.00000
G0 X98.03400 Y96.03400 Z66.80000 F20000.00000
; Layers: 2295
G0 X98.03400 Y96.03400 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z66.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z66.80000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z66.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z66.80000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2296
G0 X98.03400 Y96.03400 Z67.20000 F20000.00000
G0 X157.96600 Y96.03400 Z67.20000 F20000.00000
G0 X157.96600 Y96.03400 Z67.00000 F20000.00000
G0 X157.96600 Y96.03400 Z66.80000 F20000.00000
; Layers: 2297
G0 X157.96600 Y96.03400 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z66.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z66.80000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z66.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z66.80000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2298
G0 X157.96600 Y96.03400 Z67.20000 F20000.00000
G0 X157.96600 Y155.96600 Z67.20000 F20000.00000
G0 X157.96600 Y155.96600 Z67.00000 F20000.00000
G0 X157.96600 Y155.96600 Z66.80000 F20000.00000
; Layers: 2299
G0 X157.96600 Y155.96600 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z66.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z66.80000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z66.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z66.80000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2300
G0 X157.96600 Y155.96600 Z67.20000 F20000.00000
G0 X98.03400 Y155.96600 Z67.20000 F20000.00000
G0 X98.03400 Y155.96600 Z67.00000 F20000.00000
G0 X98.03400 Y155.96600 Z66.80000 F20000.00000
; Layers: 2301
G0 X98.03400 Y155.96600 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z66.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z66.80000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z66.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z66.80000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2302
G0 X98.03400 Y155.96600 Z67.20000 F20000.00000
G0 X98.03400 Y96.03400 Z67.20000 F20000.00000
G0 X98.03400 Y96.03400 Z67.00000 F20000.00000
; Layers: 2303
G0 X98.03400 Y96.03400 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z67.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z67.00000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z67.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z67.00000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2304
G0 X98.03400 Y96.03400 Z67.40000 F20000.00000
G0 X157.96600 Y96.03400 Z67.40000 F20000.00000
G0 X157.96600 Y96.03400 Z67.20000 F20000.00000
G0 X157.96600 Y96.03400 Z67.00000 F20000.00000
; Layers: 2305
G0 X157.96600 Y96.03400 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z67.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z67.00000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z67.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z67.00000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2306
G0 X157.96600 Y96.03400 Z67.40000 F20000.00000
G0 X157.96600 Y155.96600 Z67.40000 F20000.00000
G0 X157.96600 Y155.96600 Z67.20000 F20000.00000
G0 X157.96600 Y155.96600 Z67.00000 F20000.00000
; Layers: 2307
G0 X157.96600 Y155.96600 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z67.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z67.00000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z67.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z67.00000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2308
G0 X157.96600 Y155.96600 Z67.40000 F20000.00000
G0 X98.03400 Y155.96600 Z67.40000 F20000.00000
G0 X98.03400 Y155.96600 Z67.20000 F20000.00000
G0 X98.03400 Y155.96600 Z67.00000 F20000.00000
; Layers: 2309
G0 X98.03400 Y155.96600 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z67.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z67.00000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z67.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z67.00000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2310
G0 X98.03400 Y155.96600 Z67.40000 F20000.00000
G0 X98.03400 Y96.03400 Z67.40000 F20000.00000
G0 X98.03400 Y96.03400 Z67.20000 F20000.00000
; Layers: 2311
G0 X98.03400 Y96.03400 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z67.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z67.20000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z67.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z67.20000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2312
G0 X98.03400 Y96.03400 Z67.60000 F20000.00000
G0 X157.96600 Y96.03400 Z67.60000 F20000.00000
G0 X157.96600 Y96.03400 Z67.40000 F20000.00000
G0 X157.96600 Y96.03400 Z67.20000 F20000.00000
; Layers: 2313
G0 X157.96600 Y96.03400 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z67.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z67.20000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z67.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z67.20000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2314
G0 X157.96600 Y96.03400 Z67.60000 F20000.00000
G0 X157.96600 Y155.96600 Z67.60000 F20000.00000
G0 X157.96600 Y155.96600 Z67.40000 F20000.00000
G0 X157.96600 Y155.96600 Z67.20000 F20000.00000
; Layers: 2315
G0 X157.96600 Y155.96600 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z67.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z67.20000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z67.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z67.20000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2316
G0 X157.96600 Y155.96600 Z67.60000 F20000.00000
G0 X98.03400 Y155.96600 Z67.60000 F20000.00000
G0 X98.03400 Y155.96600 Z67.40000 F20000.00000
G0 X98.03400 Y155.96600 Z67.20000 F20000.00000
; Layers: 2317
G0 X98.03400 Y155.96600 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z67.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z67.20000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z67.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z67.20000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2318
G0 X98.03400 Y155.96600 Z67.60000 F20000.00000
G0 X98.03400 Y96.03400 Z67.60000 F20000.00000
G0 X98.03400 Y96.03400 Z67.40000 F20000.00000
; Layers: 2319
G0 X98.03400 Y96.03400 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z67.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z67.40000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z67.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z67.40000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2320
G0 X98.03400 Y96.03400 Z67.80000 F20000.00000
G0 X157.96600 Y96.03400 Z67.80000 F20000.00000
G0 X157.96600 Y96.03400 Z67.60000 F20000.00000
G0 X157.96600 Y96.03400 Z67.40000 F20000.00000
; Layers: 2321
G0 X157.96600 Y96.03400 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z67.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z67.40000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z67.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z67.40000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2322
G0 X157.96600 Y96.03400 Z67.80000 F20000.00000
G0 X157.96600 Y155.96600 Z67.80000 F20000.00000
G0 X157.96600 Y155.96600 Z67.60000 F20000.00000
G0 X157.96600 Y155.96600 Z67.40000 F20000.00000
; Layers: 2323
G0 X157.96600 Y155.96600 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z67.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z67.40000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z67.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z67.40000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2324
G0 X157.96600 Y155.96600 Z67.80000 F20000.00000
G0 X98.03400 Y155.96600 Z67.80000 F20000.00000
G0 X98.03400 Y155.96600 Z67.60000 F20000.00000
G0 X98.03400 Y155.96600 Z67.40000 F20000.00000
; Layers: 2325
G0 X98.03400 Y155.96600 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z67.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z67.40000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z67.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z67.40000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2326
G0 X98.03400 Y155.96600 Z67.80000 F20000.00000
G0 X98.03400 Y96.03400 Z67.80000 F20000.00000
G0 X98.03400 Y96.03400 Z67.60000 F20000.00000
; Layers: 2327
G0 X98.03400 Y96.03400 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z67.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z67.60000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z67.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z67.60000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2328
G0 X98.03400 Y96.03400 Z68.00000 F20000.00000
G0 X157.96600 Y96.03400 Z68.00000 F20000.00000
G0 X157.96600 Y96.03400 Z67.80000 F20000.00000
G0 X157.96600 Y96.03400 Z67.60000 F20000.00000
; Layers: 2329
G0 X157.96600 Y96.03400 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z67.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z67.60000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z67.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z67.60000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2330
G0 X157.96600 Y96.03400 Z68.00000 F20000.00000
G0 X157.96600 Y155.96600 Z68.00000 F20000.00000
G0 X157.96600 Y155.96600 Z67.80000 F20000.00000
G0 X157.96600 Y155.96600 Z67.60000 F20000.00000
; Layers: 2331
G0 X157.96600 Y155.96600 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z67.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z67.60000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z67.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z67.60000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2332
G0 X157.96600 Y155.96600 Z68.00000 F20000.00000
G0 X98.03400 Y155.96600 Z68.00000 F20000.00000
G0 X98.03400 Y155.96600 Z67.80000 F20000.00000
G0 X98.03400 Y155.96600 Z67.60000 F20000.00000
; Layers: 2333
G0 X98.03400 Y155.96600 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z67.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z67.60000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z67.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z67.60000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2334
G0 X98.03400 Y155.96600 Z68.00000 F20000.00000
G0 X98.03400 Y96.03400 Z68.00000 F20000.00000
G0 X98.03400 Y96.03400 Z67.80000 F20000.00000
; Layers: 2335
G0 X98.03400 Y96.03400 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z67.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z67.80000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z67.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z67.80000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2336
G0 X98.03400 Y96.03400 Z68.20000 F20000.00000
G0 X157.96600 Y96.03400 Z68.20000 F20000.00000
G0 X157.96600 Y96.03400 Z68.00000 F20000.00000
G0 X157.96600 Y96.03400 Z67.80000 F20000.00000
; Layers: 2337
G0 X157.96600 Y96.03400 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z67.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z67.80000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z67.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z67.80000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2338
G0 X157.96600 Y96.03400 Z68.20000 F20000.00000
G0 X157.96600 Y155.96600 Z68.20000 F20000.00000
G0 X157.96600 Y155.96600 Z68.00000 F20000.00000
G0 X157.96600 Y155.96600 Z67.80000 F20000.00000
; Layers: 2339
G0 X157.96600 Y155.96600 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z67.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z67.80000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z67.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z67.80000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2340
G0 X157.96600 Y155.96600 Z68.20000 F20000.00000
G0 X98.03400 Y155.96600 Z68.20000 F20000.00000
G0 X98.03400 Y155.96600 Z68.00000 F20000.00000
G0 X98.03400 Y155.96600 Z67.80000 F20000.00000
; Layers: 2341
G0 X98.03400 Y155.96600 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z67.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z67.80000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z67.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z67.80000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2342
G0 X98.03400 Y155.96600 Z68.20000 F20000.00000
G0 X98.03400 Y96.03400 Z68.20000 F20000.00000
G0 X98.03400 Y96.03400 Z68.00000 F20000.00000
; Layers: 2343
G0 X98.03400 Y96.03400 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z68.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z68.00000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z68.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z68.00000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2344
G0 X98.03400 Y96.03400 Z68.40000 F20000.00000
G0 X157.96600 Y96.03400 Z68.40000 F20000.00000
G0 X157.96600 Y96.03400 Z68.20000 F20000.00000
G0 X157.96600 Y96.03400 Z68.00000 F20000.00000
; Layers: 2345
G0 X157.96600 Y96.03400 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z68.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z68.00000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z68.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z68.00000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2346
G0 X157.96600 Y96.03400 Z68.40000 F20000.00000
G0 X157.96600 Y155.96600 Z68.40000 F20000.00000
G0 X157.96600 Y155.96600 Z68.20000 F20000.00000
G0 X157.96600 Y155.96600 Z68.00000 F20000.00000
; Layers: 2347
G0 X157.96600 Y155.96600 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z68.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z68.00000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z68.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z68.00000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2348
G0 X157.96600 Y155.96600 Z68.40000 F20000.00000
G0 X98.03400 Y155.96600 Z68.40000 F20000.00000
G0 X98.03400 Y155.96600 Z68.20000 F20000.00000
G0 X98.03400 Y155.96600 Z68.00000 F20000.00000
; Layers: 2349
G0 X98.03400 Y155.96600 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z68.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z68.00000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z68.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z68.00000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2350
G0 X98.03400 Y155.96600 Z68.40000 F20000.00000
G0 X98.03400 Y96.03400 Z68.40000 F20000.00000
G0 X98.03400 Y96.03400 Z68.20000 F20000.00000
; Layers: 2351
G0 X98.03400 Y96.03400 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z68.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z68.20000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z68.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z68.20000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2352
G0 X98.03400 Y96.03400 Z68.60000 F20000.00000
G0 X157.96600 Y96.03400 Z68.60000 F20000.00000
G0 X157.96600 Y96.03400 Z68.40000 F20000.00000
G0 X157.96600 Y96.03400 Z68.20000 F20000.00000
; Layers: 2353
G0 X157.96600 Y96.03400 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z68.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z68.20000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z68.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z68.20000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2354
G0 X157.96600 Y96.03400 Z68.60000 F20000.00000
G0 X157.96600 Y155.96600 Z68.60000 F20000.00000
G0 X157.96600 Y155.96600 Z68.40000 F20000.00000
G0 X157.96600 Y155.96600 Z68.20000 F20000.00000
; Layers: 2355
G0 X157.96600 Y155.96600 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z68.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z68.20000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z68.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z68.20000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2356
G0 X157.96600 Y155.96600 Z68.60000 F20000.00000
G0 X98.03400 Y155.96600 Z68.60000 F20000.00000
G0 X98.03400 Y155.96600 Z68.40000 F20000.00000
G0 X98.03400 Y155.96600 Z68.20000 F20000.00000
; Layers: 2357
G0 X98.03400 Y155.96600 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z68.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z68.20000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z68.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z68.20000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2358
G0 X98.03400 Y155.96600 Z68.60000 F20000.00000
G0 X98.03400 Y96.03400 Z68.60000 F20000.00000
G0 X98.03400 Y96.03400 Z68.40000 F20000.00000
; Layers: 2359
G0 X98.03400 Y96.03400 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z68.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z68.40000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z68.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z68.40000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2360
G0 X98.03400 Y96.03400 Z68.80000 F20000.00000
G0 X157.96600 Y96.03400 Z68.80000 F20000.00000
G0 X157.96600 Y96.03400 Z68.60000 F20000.00000
G0 X157.96600 Y96.03400 Z68.40000 F20000.00000
; Layers: 2361
G0 X157.96600 Y96.03400 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z68.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z68.40000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z68.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z68.40000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2362
G0 X157.96600 Y96.03400 Z68.80000 F20000.00000
G0 X157.96600 Y155.96600 Z68.80000 F20000.00000
G0 X157.96600 Y155.96600 Z68.60000 F20000.00000
G0 X157.96600 Y155.96600 Z68.40000 F20000.00000
; Layers: 2363
G0 X157.96600 Y155.96600 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z68.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z68.40000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z68.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z68.40000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2364
G0 X157.96600 Y155.96600 Z68.80000 F20000.00000
G0 X98.03400 Y155.96600 Z68.80000 F20000.00000
G0 X98.03400 Y155.96600 Z68.60000 F20000.00000
G0 X98.03400 Y155.96600 Z68.40000 F20000.00000
; Layers: 2365
G0 X98.03400 Y155.96600 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z68.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z68.40000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z68.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z68.40000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2366
G0 X98.03400 Y155.96600 Z68.80000 F20000.00000
G0 X98.03400 Y96.03400 Z68.80000 F20000.00000
G0 X98.03400 Y96.03400 Z68.60000 F20000.00000
; Layers: 2367
G0 X98.03400 Y96.03400 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z68.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z68.60000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z68.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z68.60000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2368
G0 X98.03400 Y96.03400 Z69.00000 F20000.00000
G0 X157.96600 Y96.03400 Z69.00000 F20000.00000
G0 X157.96600 Y96.03400 Z68.80000 F20000.00000
G0 X157.96600 Y96.03400 Z68.60000 F20000.00000
; Layers: 2369
G0 X157.96600 Y96.03400 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z68.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z68.60000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z68.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z68.60000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2370
G0 X157.96600 Y96.03400 Z69.00000 F20000.00000
G0 X157.96600 Y155.96600 Z69.00000 F20000.00000
G0 X157.96600 Y155.96600 Z68.80000 F20000.00000
G0 X157.96600 Y155.96600 Z68.60000 F20000.00000
; Layers: 2371
G0 X157.96600 Y155.96600 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z68.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z68.60000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z68.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z68.60000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2372
G0 X157.96600 Y155.96600 Z69.00000 F20000.00000
G0 X98.03400 Y155.96600 Z69.00000 F20000.00000
G0 X98.03400 Y155.96600 Z68.80000 F20000.00000
G0 X98.03400 Y155.96600 Z68.60000 F20000.00000
; Layers: 2373
G0 X98.03400 Y155.96600 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z68.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z68.60000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z68.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z68.60000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2374
G0 X98.03400 Y155.96600 Z69.00000 F20000.00000
G0 X98.03400 Y96.03400 Z69.00000 F20000.00000
G0 X98.03400 Y96.03400 Z68.80000 F20000.00000
; Layers: 2375
G0 X98.03400 Y96.03400 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z68.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z68.80000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z68.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z68.80000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2376
G0 X98.03400 Y96.03400 Z69.20000 F20000.00000
G0 X157.96600 Y96.03400 Z69.20000 F20000.00000
G0 X157.96600 Y96.03400 Z69.00000 F20000.00000
G0 X157.96600 Y96.03400 Z68.80000 F20000.00000
; Layers: 2377
G0 X157.96600 Y96.03400 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z68.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z68.80000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z68.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z68.80000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2378
G0 X157.96600 Y96.03400 Z69.20000 F20000.00000
G0 X157.96600 Y155.96600 Z69.20000 F20000.00000
G0 X157.96600 Y155.96600 Z69.00000 F20000.00000
G0 X157.96600 Y155.96600 Z68.80000 F20000.00000
; Layers: 2379
G0 X157.96600 Y155.96600 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z68.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z68.80000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z68.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z68.80000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2380
G0 X157.96600 Y155.96600 Z69.20000 F20000.00000
G0 X98.03400 Y155.96600 Z69.20000 F20000.00000
G0 X98.03400 Y155.96600 Z69.00000 F20000.00000
G0 X98.03400 Y155.96600 Z68.80000 F20000.00000
; Layers: 2381
G0 X98.03400 Y155.96600 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z68.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z68.80000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z68.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z68.80000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2382
G0 X98.03400 Y155.96600 Z69.20000 F20000.00000
G0 X98.03400 Y96.03400 Z69.20000 F20000.00000
G0 X98.03400 Y96.03400 Z69.00000 F20000.00000
; Layers: 2383
G0 X98.03400 Y96.03400 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z69.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z69.00000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z69.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z69.00000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2384
G0 X98.03400 Y96.03400 Z69.40000 F20000.00000
G0 X157.96600 Y96.03400 Z69.40000 F20000.00000
G0 X157.96600 Y96.03400 Z69.20000 F20000.00000
G0 X157.96600 Y96.03400 Z69.00000 F20000.00000
; Layers: 2385
G0 X157.96600 Y96.03400 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z69.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z69.00000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z69.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z69.00000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2386
G0 X157.96600 Y96.03400 Z69.40000 F20000.00000
G0 X157.96600 Y155.96600 Z69.40000 F20000.00000
G0 X157.96600 Y155.96600 Z69.20000 F20000.00000
G0 X157.96600 Y155.96600 Z69.00000 F20000.00000
; Layers: 2387
G0 X157.96600 Y155.96600 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z69.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z69.00000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z69.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z69.00000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2388
G0 X157.96600 Y155.96600 Z69.40000 F20000.00000
G0 X98.03400 Y155.96600 Z69.40000 F20000.00000
G0 X98.03400 Y155.96600 Z69.20000 F20000.00000
G0 X98.03400 Y155.96600 Z69.00000 F20000.00000
; Layers: 2389
G0 X98.03400 Y155.96600 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z69.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z69.00000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z69.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z69.00000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2390
G0 X98.03400 Y155.96600 Z69.40000 F20000.00000
G0 X98.03400 Y96.03400 Z69.40000 F20000.00000
G0 X98.03400 Y96.03400 Z69.20000 F20000.00000
; Layers: 2391
G0 X98.03400 Y96.03400 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z69.20000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z69.20000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z69.20000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z69.20000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2392
G0 X98.03400 Y96.03400 Z69.60000 F20000.00000
G0 X157.96600 Y96.03400 Z69.60000 F20000.00000
G0 X157.96600 Y96.03400 Z69.40000 F20000.00000
G0 X157.96600 Y96.03400 Z69.20000 F20000.00000
; Layers: 2393
G0 X157.96600 Y96.03400 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z69.20000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z69.20000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z69.20000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z69.20000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2394
G0 X157.96600 Y96.03400 Z69.60000 F20000.00000
G0 X157.96600 Y155.96600 Z69.60000 F20000.00000
G0 X157.96600 Y155.96600 Z69.40000 F20000.00000
G0 X157.96600 Y155.96600 Z69.20000 F20000.00000
; Layers: 2395
G0 X157.96600 Y155.96600 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z69.20000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z69.20000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z69.20000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z69.20000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2396
G0 X157.96600 Y155.96600 Z69.60000 F20000.00000
G0 X98.03400 Y155.96600 Z69.60000 F20000.00000
G0 X98.03400 Y155.96600 Z69.40000 F20000.00000
G0 X98.03400 Y155.96600 Z69.20000 F20000.00000
; Layers: 2397
G0 X98.03400 Y155.96600 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z69.20000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z69.20000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z69.20000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z69.20000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2398
G0 X98.03400 Y155.96600 Z69.60000 F20000.00000
G0 X98.03400 Y96.03400 Z69.60000 F20000.00000
G0 X98.03400 Y96.03400 Z69.40000 F20000.00000
; Layers: 2399
G0 X98.03400 Y96.03400 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z69.40000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z69.40000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z69.40000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z69.40000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2400
G0 X98.03400 Y96.03400 Z69.80000 F20000.00000
G0 X157.96600 Y96.03400 Z69.80000 F20000.00000
G0 X157.96600 Y96.03400 Z69.60000 F20000.00000
G0 X157.96600 Y96.03400 Z69.40000 F20000.00000
; Layers: 2401
G0 X157.96600 Y96.03400 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z69.40000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z69.40000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z69.40000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z69.40000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2402
G0 X157.96600 Y96.03400 Z69.80000 F20000.00000
G0 X157.96600 Y155.96600 Z69.80000 F20000.00000
G0 X157.96600 Y155.96600 Z69.60000 F20000.00000
G0 X157.96600 Y155.96600 Z69.40000 F20000.00000
; Layers: 2403
G0 X157.96600 Y155.96600 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z69.40000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z69.40000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z69.40000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z69.40000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2404
G0 X157.96600 Y155.96600 Z69.80000 F20000.00000
G0 X98.03400 Y155.96600 Z69.80000 F20000.00000
G0 X98.03400 Y155.96600 Z69.60000 F20000.00000
G0 X98.03400 Y155.96600 Z69.40000 F20000.00000
; Layers: 2405
G0 X98.03400 Y155.96600 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z69.40000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z69.40000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z69.40000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z69.40000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2406
G0 X98.03400 Y155.96600 Z69.80000 F20000.00000
G0 X98.03400 Y96.03400 Z69.80000 F20000.00000
G0 X98.03400 Y96.03400 Z69.60000 F20000.00000
; Layers: 2407
G0 X98.03400 Y96.03400 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z69.60000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z69.60000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z69.60000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z69.60000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2408
G0 X98.03400 Y96.03400 Z70.00000 F20000.00000
G0 X157.96600 Y96.03400 Z70.00000 F20000.00000
G0 X157.96600 Y96.03400 Z69.80000 F20000.00000
G0 X157.96600 Y96.03400 Z69.60000 F20000.00000
; Layers: 2409
G0 X157.96600 Y96.03400 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z69.60000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z69.60000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z69.60000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z69.60000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2410
G0 X157.96600 Y96.03400 Z70.00000 F20000.00000
G0 X157.96600 Y155.96600 Z70.00000 F20000.00000
G0 X157.96600 Y155.96600 Z69.80000 F20000.00000
G0 X157.96600 Y155.96600 Z69.60000 F20000.00000
; Layers: 2411
G0 X157.96600 Y155.96600 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z69.60000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z69.60000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z69.60000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z69.60000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2412
G0 X157.96600 Y155.96600 Z70.00000 F20000.00000
G0 X98.03400 Y155.96600 Z70.00000 F20000.00000
G0 X98.03400 Y155.96600 Z69.80000 F20000.00000
G0 X98.03400 Y155.96600 Z69.60000 F20000.00000
; Layers: 2413
G0 X98.03400 Y155.96600 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z69.60000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z69.60000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z69.60000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z69.60000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2414
G0 X98.03400 Y155.96600 Z70.00000 F20000.00000
G0 X98.03400 Y96.03400 Z70.00000 F20000.00000
G0 X98.03400 Y96.03400 Z69.80000 F20000.00000
; Layers: 2415
G0 X98.03400 Y96.03400 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z69.80000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z69.80000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z69.80000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z69.80000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2416
G0 X98.03400 Y96.03400 Z70.20000 F20000.00000
G0 X157.96600 Y96.03400 Z70.20000 F20000.00000
G0 X157.96600 Y96.03400 Z70.00000 F20000.00000
G0 X157.96600 Y96.03400 Z69.80000 F20000.00000
; Layers: 2417
G0 X157.96600 Y96.03400 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z69.80000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z69.80000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z69.80000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z69.80000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2418
G0 X157.96600 Y96.03400 Z70.20000 F20000.00000
G0 X157.96600 Y155.96600 Z70.20000 F20000.00000
G0 X157.96600 Y155.96600 Z70.00000 F20000.00000
G0 X157.96600 Y155.96600 Z69.80000 F20000.00000
; Layers: 2419
G0 X157.96600 Y155.96600 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z69.80000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z69.80000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z69.80000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z69.80000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2420
G0 X157.96600 Y155.96600 Z70.20000 F20000.00000
G0 X98.03400 Y155.96600 Z70.20000 F20000.00000
G0 X98.03400 Y155.96600 Z70.00000 F20000.00000
G0 X98.03400 Y155.96600 Z69.80000 F20000.00000
; Layers: 2421
G0 X98.03400 Y155.96600 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z69.80000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z69.80000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z69.80000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z69.80000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2422
G0 X98.03400 Y155.96600 Z70.20000 F20000.00000
G0 X98.03400 Y96.03400 Z70.20000 F20000.00000
G0 X98.03400 Y96.03400 Z70.00000 F20000.00000
; Layers: 2423
G0 X98.03400 Y96.03400 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X85.71000 Y96.03400 Z70.00000 E0.40669 F2400.00000
G1 X85.71000 Y83.71000 Z70.00000 E0.40669 F2400.00000
G1 X98.03400 Y83.71000 Z70.00000 E0.40669 F2400.00000
G1 X98.03400 Y96.03400 Z70.00000 E0.40669 F2400.00000
G1 X95.32455 Y96.03400 Z70.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2424
G0 X98.03400 Y96.03400 Z70.40000 F20000.00000
G0 X157.96600 Y96.03400 Z70.40000 F20000.00000
G0 X157.96600 Y96.03400 Z70.20000 F20000.00000
G0 X157.96600 Y96.03400 Z70.00000 F20000.00000
; Layers: 2425
G0 X157.96600 Y96.03400 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X157.96600 Y83.71000 Z70.00000 E0.40669 F2400.00000
G1 X170.28999 Y83.71000 Z70.00000 E0.40669 F2400.00000
G1 X170.28999 Y96.03400 Z70.00000 E0.40669 F2400.00000
G1 X157.96600 Y96.03400 Z70.00000 E0.40669 F2400.00000
G1 X157.96600 Y93.32455 Z70.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2426
G0 X157.96600 Y96.03400 Z70.40000 F20000.00000
G0 X157.96600 Y155.96600 Z70.40000 F20000.00000
G0 X157.96600 Y155.96600 Z70.20000 F20000.00000
G0 X157.96600 Y155.96600 Z70.00000 F20000.00000
; Layers: 2427
G0 X157.96600 Y155.96600 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X170.28999 Y155.96600 Z70.00000 E0.40669 F2400.00000
G1 X170.28999 Y168.28999 Z70.00000 E0.40669 F2400.00000
G1 X157.96600 Y168.28999 Z70.00000 E0.40669 F2400.00000
G1 X157.96600 Y155.96600 Z70.00000 E0.40669 F2400.00000
G1 X160.67545 Y155.96600 Z70.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 2428
G0 X157.96600 Y155.96600 Z70.40000 F20000.00000
G0 X98.03400 Y155.96600 Z70.40000 F20000.00000
G0 X98.03400 Y155.96600 Z70.20000 F20000.00000
G0 X98.03400 Y155.96600 Z70.00000 F20000.00000
; Layers: 2429
G0 X98.03400 Y155.96600 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.03400 Y168.28999 Z70.00000 E0.40669 F2400.00000
G1 X85.71000 Y168.28999 Z70.00000 E0.40669 F2400.00000
G1 X85.71000 Y155.96600 Z70.00000 E0.40669 F2400.00000
G1 X98.03400 Y155.96600 Z70.00000 E0.40669 F2400.00000
G1 X98.03400 Y158.67545 Z70.00000 E-0.76000 F2400.00000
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
