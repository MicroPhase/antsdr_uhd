set script_dir [file normalize [file dirname [info script]]]
set root_dir [file normalize [file join $script_dir ../..]]
set proj_dir [file join $root_dir vivado project antsdr_u200]

if {[version -short] ne "2019.1"} {
    error "U200 requires Vivado 2019.1"
}
file delete -force $proj_dir
create_project antsdr_u200 $proj_dir -part xc7a100tfgg484-2
set_property target_language Verilog [current_project]
set_property simulator_language Mixed [current_project]

source [file join $script_dir create_u200_sources.tcl]
generate_target all [get_ips]

set_property top b205 [get_filesets sources_1]
set_property STEPS.WRITE_BITSTREAM.ARGS.BIN_FILE true [get_runs impl_1]
update_compile_order -fileset sources_1
close_project
