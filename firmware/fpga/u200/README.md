# AntSDR U200 FPGA project

Use Vivado 2019.1. The FPGA part is `xc7a100tfgg484-2` and the top
module is `b205`.

From the repository root:

```sh
cd firmware/fpga/u200
make project
make bitstream
```

Open `vivado/project/antsdr_u200/antsdr_u200.xpr` in Vivado.

The FPGA build exports `artifacts/antsdr_u200.bit` and
`artifacts/antsdr_u200.bin`. The BIN is the U200 image for the UHD B205mini
loader.

Set `P_DAC_DEFAULT` in `top/b205.v` to the board's calibrated DAC code
before building. The initial setting is `16'd46300`.

Run `make rebuild` to recreate the project and build the images in one step.
Use it after changing the source manifest or IP configurations. Set
`VIVADO_SETTINGS_FILE` to the path of `settings64.sh` if needed.
