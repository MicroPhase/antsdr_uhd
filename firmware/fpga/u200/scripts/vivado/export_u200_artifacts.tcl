lassign $argv project_file artifact_dir
open_project $project_file
set run [get_runs impl_1]
set status [get_property STATUS $run]
if {![string match "write_bitstream Complete*" $status]} {
    error "U200 bitstream did not complete: $status"
}
set run_dir [get_property DIRECTORY $run]
foreach extension {bit bin} {
    set path [file join $run_dir b205.$extension]
    if {![file isfile $path] || [file size $path] == 0} {
        error "Missing U200 image: $path"
    }
}
file mkdir $artifact_dir
foreach extension {bit bin} {
    file copy -force [file join $run_dir b205.$extension] \
        [file join $artifact_dir antsdr_u200.$extension]
}
set probes [file join $run_dir b205.ltx]
if {[file isfile $probes]} {
    file copy -force $probes [file join $artifact_dir antsdr_u200.ltx]
}
puts "U200 bitstream and raw BIN exported to $artifact_dir"
close_project
