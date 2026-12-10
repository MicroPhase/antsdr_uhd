set_property -dict {PACKAGE_PIN H14 IOSTANDARD LVCMOS18  PULLUP true} [get_ports CAT_SPI_EN];
set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS18} [get_ports CAT_SPI_DO];
set_property -dict {PACKAGE_PIN K14 IOSTANDARD LVCMOS18} [get_ports CAT_SPI_DI];
set_property -dict {PACKAGE_PIN H13 IOSTANDARD LVCMOS18} [get_ports CAT_SPI_CLK];


set_property -dict {PACKAGE_PIN G15 IOSTANDARD LVCMOS18} [get_ports CAT_EN];
set_property -dict {PACKAGE_PIN J14 IOSTANDARD LVCMOS18} [get_ports CAT_EN_AGC];
set_property -dict {PACKAGE_PIN G13 IOSTANDARD LVCMOS18} [get_ports CAT_RESETn];
set_property -dict {PACKAGE_PIN L15 IOSTANDARD LVCMOS18} [get_ports CAT_TXnRX];


set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_IN[0]}];
set_property -dict {PACKAGE_PIN F13 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_IN[1]}];
set_property -dict {PACKAGE_PIN M17 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_IN[2]}];
set_property -dict {PACKAGE_PIN F16 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_IN[3]}];

set_property -dict {PACKAGE_PIN M13 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[0]}];
set_property -dict {PACKAGE_PIN G16 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[1]}];
set_property -dict {PACKAGE_PIN K16 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[2]}];
set_property -dict {PACKAGE_PIN L16 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[3]}];
set_property -dict {PACKAGE_PIN J16 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[4]}];
set_property -dict {PACKAGE_PIN H15 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[5]}];
set_property -dict {PACKAGE_PIN L13 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[6]}];
set_property -dict {PACKAGE_PIN L14 IOSTANDARD LVCMOS18} [get_ports {CAT_CTL_OUT[7]}];


set_property -dict {PACKAGE_PIN J20 IOSTANDARD LVCMOS18} [get_ports CAT_DCLK_P];
set_property -dict {PACKAGE_PIN J19 IOSTANDARD LVCMOS18} [get_ports CAT_RX_FR_P];
set_property -dict {PACKAGE_PIN M22 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[0]}];
set_property -dict {PACKAGE_PIN N22 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[1]}];
set_property -dict {PACKAGE_PIN M16 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[2]}];
set_property -dict {PACKAGE_PIN M15 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[3]}];
set_property -dict {PACKAGE_PIN M20 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[4]}];
set_property -dict {PACKAGE_PIN N20 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[5]}];
set_property -dict {PACKAGE_PIN L18 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[6]}];
set_property -dict {PACKAGE_PIN M18 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[7]}];
set_property -dict {PACKAGE_PIN N19 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[8]}];
set_property -dict {PACKAGE_PIN N18 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[9]}];
set_property -dict {PACKAGE_PIN J17 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[10]}];
set_property -dict {PACKAGE_PIN K17 IOSTANDARD LVCMOS18} [get_ports {CAT_P0_D[11]}];


set_property -dict {PACKAGE_PIN L20 IOSTANDARD LVCMOS18} [get_ports CAT_FBCLK_N];
set_property -dict {PACKAGE_PIN L19 IOSTANDARD LVCMOS18} [get_ports CAT_FBCLK_P];
set_property -dict {PACKAGE_PIN K19 IOSTANDARD LVCMOS18} [get_ports CAT_TX_FR_N];
set_property -dict {PACKAGE_PIN K18 IOSTANDARD LVCMOS18} [get_ports CAT_TX_FR_P];
set_property -dict {PACKAGE_PIN G18 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[0]}];
set_property -dict {PACKAGE_PIN G17 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[1]}];
set_property -dict {PACKAGE_PIN H22 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[2]}];
set_property -dict {PACKAGE_PIN J22 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[3]}];
set_property -dict {PACKAGE_PIN G20 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[4]}];
set_property -dict {PACKAGE_PIN H20 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[5]}];
set_property -dict {PACKAGE_PIN K22 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[6]}];
set_property -dict {PACKAGE_PIN K21 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[7]}];
set_property -dict {PACKAGE_PIN H18 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[8]}];
set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[9]}];
set_property -dict {PACKAGE_PIN L21 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[10]}];
set_property -dict {PACKAGE_PIN M21 IOSTANDARD LVCMOS18} [get_ports {CAT_P1_D[11]}];



set_property -dict {PACKAGE_PIN V13 IOSTANDARD LVCMOS18} [get_ports CLK_40MHz_FPGA];

# #### FX3 Lines ##############################################################
# GPIF Data lines
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[0]}];
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[1]}];
set_property -dict {PACKAGE_PIN A1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[2]}];
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[3]}];
set_property -dict {PACKAGE_PIN F4 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[4]}];
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[5]}];
set_property -dict {PACKAGE_PIN D1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[6]}];
set_property -dict {PACKAGE_PIN G4 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[7]}];
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[8]}];
set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[9]}];
set_property -dict {PACKAGE_PIN E1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[10]}];
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[11]}];
set_property -dict {PACKAGE_PIN F3 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[12]}];
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[13]}];
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[14]}];
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[15]}];
set_property -dict {PACKAGE_PIN L5 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[16]}];
set_property -dict {PACKAGE_PIN M5 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[17]}];
set_property -dict {PACKAGE_PIN M6 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[18]}];
set_property -dict {PACKAGE_PIN M2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[19]}];
set_property -dict {PACKAGE_PIN M3 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[20]}];
set_property -dict {PACKAGE_PIN N5 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[21]}];
set_property -dict {PACKAGE_PIN M1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[22]}];
set_property -dict {PACKAGE_PIN N4 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[23]}];
set_property -dict {PACKAGE_PIN P6 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[24]}];
set_property -dict {PACKAGE_PIN L6 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[25]}];
set_property -dict {PACKAGE_PIN N3 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[26]}];
set_property -dict {PACKAGE_PIN L4 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[27]}];
set_property -dict {PACKAGE_PIN K4 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[28]}];
set_property -dict {PACKAGE_PIN N2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[29]}];
set_property -dict {PACKAGE_PIN P1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[30]}];
set_property -dict {PACKAGE_PIN K3 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports {FX3_DQ[31]}];

set_property -dict {PACKAGE_PIN K1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_PCLK];
# FX3 CTRL
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_CTL0];
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_CTL1];
set_property -dict {PACKAGE_PIN J6 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_CTL2];
set_property -dict {PACKAGE_PIN H4 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_CTL3];
set_property PACKAGE_PIN H3 [get_ports FX3_CTL4];
set_property IOSTANDARD LVCMOS33 [get_ports FX3_CTL4];
set_property PACKAGE_PIN J4 [get_ports FX3_CTL5];
set_property IOSTANDARD LVCMOS33 [get_ports FX3_CTL5];
set_property PACKAGE_PIN K6 [get_ports FX3_CTL6];
set_property IOSTANDARD LVCMOS33 [get_ports FX3_CTL6];
set_property -dict {PACKAGE_PIN G3 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_CTL7];
set_property PACKAGE_PIN P5 [get_ports FX3_CTL8];
set_property IOSTANDARD LVCMOS33 [get_ports FX3_CTL8];
set_property PACKAGE_PIN J5 [get_ports FX3_CTL9];
set_property IOSTANDARD LVCMOS33 [get_ports FX3_CTL9];
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_CTL11];
set_property -dict {PACKAGE_PIN L1 IOSTANDARD LVCMOS33 SLEW SLOW} [get_ports FX3_CTL12];


set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33 } [get_ports cLED_S0];
# set_property -dict {PACKAGE_PIN  IOSTANDARD LVCMOS33 } [get_ports cLED_S1];
set_property -dict {PACKAGE_PIN V4 IOSTANDARD LVCMOS33 } [get_ports PPS_IN];
set_property -dict {PACKAGE_PIN Y11 IOSTANDARD LVCMOS18 } [get_ports CLKIN_10MHz];
set_property -dict {PACKAGE_PIN W11 IOSTANDARD LVCMOS18 } [get_ports CLKIN_10MHz_REQ];
set_property -dict {PACKAGE_PIN AB20 IOSTANDARD LVCMOS33 } [get_ports CLK_40M_DAC_nSYNC];
set_property -dict {PACKAGE_PIN AA19 IOSTANDARD LVCMOS33 } [get_ports CLK_40M_DAC_SCLK];
set_property -dict {PACKAGE_PIN AB18  IOSTANDARD LVCMOS33 } [get_ports CLK_40M_DAC_DIN];

set_property -dict {PACKAGE_PIN E17 IOSTANDARD LVCMOS18 } [get_ports cFE_SEL_TRX_TX];
# set_property -dict {PACKAGE_PIN  IOSTANDARD LVCMOS33 } [get_ports cFE_SEL_TRX_RX];
# set_property -dict {PACKAGE_PIN  IOSTANDARD LVCMOS33 } [get_ports cFE_SEL_RX_TRX];
set_property -dict {PACKAGE_PIN C14 IOSTANDARD LVCMOS18 } [get_ports cFE_SEL_RX_RX2];
set_property -dict {PACKAGE_PIN N17 IOSTANDARD LVCMOS33 } [get_ports cTXDRV_PWEN];

set_property -dict {PACKAGE_PIN T5 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[0]}];
set_property -dict {PACKAGE_PIN U5 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[1]}];
set_property -dict {PACKAGE_PIN W6 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[2]}];
set_property -dict {PACKAGE_PIN W5 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[3]}];
set_property -dict {PACKAGE_PIN U6 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[4]}];
set_property -dict {PACKAGE_PIN V5 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[5]}];
set_property -dict {PACKAGE_PIN R6 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[6]}];
set_property -dict {PACKAGE_PIN T6 IOSTANDARD LVCMOS33 } [get_ports {fp_gpio[7]}];





set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design];

create_clock -period 16.270 -name CAT_DCLK_P [get_ports CAT_DCLK_P];
create_clock -period 25.000 -name CLK_40MHz_FPGA -waveform {0.000 12.500} [get_ports CLK_40MHz_FPGA];

create_generated_clock -name rx_clk_mimo_bufr -source [get_pins u_antsdr_e200_io/CAT_DCLK_P_IBUF] -divide_by 2 [get_pins u_antsdr_e200_io/BUFR_inst/O];
# create_generated_clock -name clk_200M_o -source [get_ports CLK_40MHz_FPGA] -divide_by 6 -multiply_by 30 [get_pins u_ppsloop/clkgen/CLKOUT0];
# create_generated_clock -name clk_int40 -source [get_ports CLK_40MHz_FPGA] -multiply_by 1 [get_pins u_ppsloop/clkgen/CLKOUT1];
create_generated_clock -name CAT_FBCLK_P -source [get_pins u_antsdr_e200_io/oddr_clk/C] -multiply_by 1 [get_ports CAT_FBCLK_P];
create_generated_clock -name FX3_PCLK -source [get_pins gen_clks/clk_out3] -multiply_by 1 [get_ports FX3_PCLK];

create_generated_clock -name rx_clk_bufr -source [get_pins u_antsdr_e200_io/CAT_DCLK_P_IBUF] -multiply_by 1 [get_pins u_antsdr_e200_io/bufr_rx_clk/O];

set_clock_groups -name async_clk0_clk1 -asynchronous -group [get_clocks -include_generated_clocks CAT_DCLK_P] -group [get_clocks -include_generated_clocks CLK_40MHz_FPGA];

set_false_path -from [get_clocks rx_clk_bufr] -to [get_clocks -of_objects [get_pins u_antsdr_e200_io/BUFR_inst/O]];
