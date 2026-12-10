# U200 board RTL and the shared modules used by the legacy B205 design.
set u200_rtl_sources {
    top/b205.v
    top/b205_core.v
    top/b205_ref_pll.v
    top/antsdr_u205_io.v
    rtl/control/ad5662_auto_spi.v
    ../lib/control/binary_encoder.v
    ../lib/control/gpio_atr.v
    ../lib/control/gpio_atr_io.v
    ../lib/control/ram_2port.v
    ../lib/control/ram_2port_impl.vh
    ../lib/control/reset_sync.v
    ../lib/control/setting_reg.v
    ../lib/control/simple_spi_core.v
    ../lib/control/synchronizer.v
    ../lib/control/synchronizer_impl.v
    ../lib/control_200/radio_ctrl_proc.v
    ../lib/dsp/add2_and_clip.v
    ../lib/dsp/add2_and_clip_reg.v
    ../lib/dsp/add_then_mac.v
    ../lib/dsp/cic_dec_shifter.v
    ../lib/dsp/cic_decim.v
    ../lib/dsp/cic_int_shifter.v
    ../lib/dsp/cic_interp.v
    ../lib/dsp/cic_strober.v
    ../lib/dsp/clip.v
    ../lib/dsp/clip_reg.v
    ../lib/dsp/cordic_stage.v
    ../lib/dsp/cordic_z24.v
    ../lib/dsp/ddc_chain.v
    ../lib/dsp/duc_chain.v
    ../lib/dsp/hb47_int.v
    ../lib/dsp/round.v
    ../lib/dsp/round_reg.v
    ../lib/dsp/round_sd.v
    ../lib/dsp/sign_extend.v
    ../lib/fifo/axi_demux4.v
    ../lib/fifo/axi_fifo.v
    ../lib/fifo/axi_fifo32_to_fifo64.v
    ../lib/fifo/axi_fifo64_to_fifo32.v
    ../lib/fifo/axi_fifo_2clk.v
    ../lib/fifo/axi_fifo_bram.v
    ../lib/fifo/axi_fifo_flop.v
    ../lib/fifo/axi_fifo_flop2.v
    ../lib/fifo/axi_fifo_short.v
    ../lib/fifo/axi_mux4.v
    ../lib/fifo/axi_packet_gate.v
    ../lib/fifo_200/axi_fifo_legacy.v
    ../lib/gpif2/fifo64_to_gpif2.v
    ../lib/gpif2/gpif2_error_checker.v
    ../lib/gpif2/gpif2_slave_fifo32.v
    ../lib/gpif2/gpif2_to_fifo64.v
    ../lib/ngc/hbdec1.ngc
    ../lib/ngc/hbdec1.v
    ../lib/ngc/hbdec2.ngc
    ../lib/ngc/hbdec2.v
    ../lib/radio_200/radio_legacy.v
    ../lib/timing/pps_generator.v
    ../lib/timing/time_compare.v
    ../lib/timing/timekeeper_legacy.v
    ../lib/vita_200/chdr_12sc_to_16sc.v
    ../lib/vita_200/chdr_16sc_to_12sc.v
    ../lib/vita_200/chdr_16sc_to_32f.v
    ../lib/vita_200/chdr_16sc_to_8sc.v
    ../lib/vita_200/chdr_16sc_to_xxxx_chain.v
    ../lib/vita_200/chdr_32f_to_16sc.v
    ../lib/vita_200/chdr_8sc_to_16sc.v
    ../lib/vita_200/chdr_xxxx_to_16sc_chain.v
    ../lib/vita_200/context_packet_gen.v
    ../lib/vita_200/float_to_iq.v
    ../lib/vita_200/iq_to_float.v
    ../lib/vita_200/new_rx_control.v
    ../lib/vita_200/new_rx_framer.v
    ../lib/vita_200/new_tx_control.v
    ../lib/vita_200/new_tx_deframer.v
    ../lib/vita_200/trigger_context_pkt.v
    ../lib/vita_200/tx_responder.v
}
set rtl_files [list]
foreach rel $u200_rtl_sources {
    lappend rtl_files [file normalize [file join $root_dir $rel]]
}
add_files -norecurse $rtl_files

# Stage IP configurations in the generated project directory so Vivado
# keeps generated HDL and checkpoints out of the checked-in IP directories.
set u200_ip_sources {
    ip/b205_clk_gen/b205_clk_gen.xci
    ip/fifo_short_2clk/fifo_short_2clk.xci
    ip/fifo_4k_2clk/fifo_4k_2clk.xci
    ip/ila_0/ila_0.xci
}
foreach rel $u200_ip_sources {
    set staged_file [file join $proj_dir $rel]
    file mkdir [file dirname $staged_file]
    file copy [file join $root_dir $rel] $staged_file
    read_ip $staged_file
}
add_files -fileset constrs_1 -norecurse [file join $root_dir xdc u200.xdc]
