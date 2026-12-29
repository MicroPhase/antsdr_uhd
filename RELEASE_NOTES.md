# AntSDR UHD 4.9 — v4.9.0-sync

## Changes

- Synchronize the host driver with Ettus UHD 4.9.0.0. The `master` and
  `uhd_4.9` branches share the same release commit.
- Retain E200 and E316 Ethernet support and improve shared UDP control
  transport handling during streaming and parameter changes.
- Align U220/U220V2 with the B210 profile and U200 with the B205mini profile.
- Support the U220 GPS UART at 9600 baud and GNSS RMC sentence parsing.
- Add reproducible Vivado 2019.1 projects for U220 200T, U220 100T, and U200.
  The U200 project uses a configurable default DAC code without MicroBlaze.
- Add customer examples for U220 GPS, PPS, and 10 MHz reference checks.

## Build and use

Follow [the host build instructions](host/README.md) for the AntSDR and
USRP B-series configuration. When upgrading from UHD 4.1, use a new build
directory and rebuild applications that link against UHD.

Build the FPGA image for your board:

- [U220 200T](firmware/fpga/u220/README.md)
- [U220 100T](firmware/fpga/u220-100t/README.md)
- [U200](firmware/fpga/u200/README.md)

Select the matching BIN with the UHD device argument `fpga=/absolute/path/to/image.bin`.
Do not interchange 100T and 200T images. U220 reference-test commands are
documented in [demo/u220_sync](demo/u220_sync/README.md).

This is a source release. Local test logs, generated Vivado projects, newly
built FPGA images, and SD-card archives are not included. The release tag
identifies the AntSDR revision; the underlying UHD API/ABI version remains 4.9.0.

## Known limitations

- U200 external PPS timestamp behavior is still under investigation; do not
  treat this release as validation of U200 external PPS synchronization.
- A U200 RX gain discontinuity near gain-table transitions remains under
  investigation. This release does not include a calibrated gain correction.
- FPGA builds retain inherited interface-timing constraint gaps. Successful
  implementation is not complete board-level timing signoff.
- Hardware validation is specific to the board and FPGA image tested. The
  U220 synchronization examples do not validate U200 reference routing.
