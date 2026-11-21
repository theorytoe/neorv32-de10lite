# Copyright (C) 2025  Altera Corporation. All rights reserved.
# Your use of Altera Corporation's design tools, logic functions 
# and other software and tools, and any partner logic 
# functions, and any output files from any of the foregoing 
# (including device programming or simulation files), and any 
# associated documentation or information are expressly subject 
# to the terms and conditions of the Altera Program License 
# Subscription Agreement, the Altera Quartus Prime License Agreement,
# the Altera IP License Agreement, or other applicable license
# agreement, including, without limitation, that your use is for
# the sole purpose of programming logic devices manufactured by
# Altera and sold by Altera or its authorized distributors.  Please
# refer to the Altera Software License Subscription Agreements 
# on the Quartus Prime software download page.

# Quartus Prime: Generate Tcl File for Project
# File: neorv32_de10lite.tcl
# Generated on: Tue Nov  3 15:16:02 2026

# Load Quartus Prime Tcl Project package
package require ::quartus::project

set need_to_close_project 0
set make_assignments 1

# Check that the right project is open
if {[is_project_open]} {
	if {[string compare $quartus(project) "neorv32_de10lite"]} {
		puts "Project neorv32_de10lite is not open"
		set make_assignments 0
	}
} else {
	# Only open if not already open
	if {[project_exists neorv32_de10lite]} {
		project_open -revision neorv32_de10lite neorv32_de10lite
	} else {
		project_new -revision neorv32_de10lite neorv32_de10lite
	}
	set need_to_close_project 1
}

# Make assignments
if {$make_assignments} {
	set_global_assignment -name FAMILY "MAX 10"
	set_global_assignment -name DEVICE 10M50DAF484C7G
	set_global_assignment -name ORIGINAL_QUARTUS_VERSION 25.1STD.0
	set_global_assignment -name PROJECT_CREATION_TIME_DATE "15:11:52  NOVEMBER 03, 2026"
	set_global_assignment -name LAST_QUARTUS_VERSION "25.1std.0 Lite Edition"
	set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files
	set_global_assignment -name MIN_CORE_JUNCTION_TEMP 0
	set_global_assignment -name MAX_CORE_JUNCTION_TEMP 85
	set_global_assignment -name ERROR_CHECK_FREQUENCY_DIVISOR 256
	set_global_assignment -name EDA_SIMULATION_TOOL "Questa Altera FPGA (VHDL)"
	set_global_assignment -name EDA_TIME_SCALE "1 ps" -section_id eda_simulation
	set_global_assignment -name EDA_OUTPUT_DATA_FORMAT VHDL -section_id eda_simulation
	set_global_assignment -name EDA_GENERATE_FUNCTIONAL_NETLIST OFF -section_id eda_board_design_timing
	set_global_assignment -name EDA_GENERATE_FUNCTIONAL_NETLIST OFF -section_id eda_board_design_symbol
	set_global_assignment -name EDA_GENERATE_FUNCTIONAL_NETLIST OFF -section_id eda_board_design_signal_integrity
	set_global_assignment -name EDA_GENERATE_FUNCTIONAL_NETLIST OFF -section_id eda_board_design_boundary_scan
	set_global_assignment -name VHDL_INPUT_VERSION VHDL_2008
	set_global_assignment -name VHDL_FILE neorv32_de10lite.vhd
	set_global_assignment -name VHDL_FILE neorv32/neorv32_bootrom.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_bootrom_image.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_bus.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cache.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cache_ram.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cfs.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_clint.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_core_complex.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu_bitmanip.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu_cfu.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu_cond.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu_crypto.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu_fpu.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu_muldiv.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_alu_shifter.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_control.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_counters.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_decompressor.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_frontend.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_hwtrig.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_lsu.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_pmp.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_regfile.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_cpu_trace.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_debug_auth.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_debug_dm.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_debug_dtm.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_dma.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_dmem.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_gpio.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_gptmr.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_imem.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_imem_image.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_neoled.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_onewire.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_package.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_prim.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_pwm.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_sdi.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_slink.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_smc.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_spi.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_sys.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_sysinfo.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_top.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_tracebuf.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_trng.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_twd.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_twi.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_uart.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_wdt.vhd -library neorv32
	set_global_assignment -name VHDL_FILE neorv32/neorv32_xbus.vhd -library neorv32
	set_location_assignment PIN_P11 -to clk_i
	set_location_assignment PIN_A8  -to gpio_o[0]
	set_location_assignment PIN_A9  -to gpio_o[1]
	set_location_assignment PIN_A10 -to gpio_o[2]
	set_global_assignment -name PARTITION_NETLIST_TYPE SOURCE -section_id Top
	set_global_assignment -name PARTITION_FITTER_PRESERVATION_LEVEL PLACEMENT_AND_ROUTING -section_id Top
	set_global_assignment -name PARTITION_COLOR 16764057 -section_id Top
	set_instance_assignment -name PARTITION_HIERARCHY root_partition -to | -section_id Top

	# Commit assignments
	export_assignments

	# Close project
	if {$need_to_close_project} {
		project_close
	}
}
