# Build and package AntSDR UHD 4.9 on Windows x64

These steps build the AntSDR UHD host library, utilities, and an NSIS test installer. The configuration enables the ANT Ethernet backend and the B100/B200 USB backends. Run the commands in PowerShell launched from the **x64 Native Tools Command Prompt for VS 2026**.

## 1. Prepare the build environment

| Dependency | Verified version or configuration |
|---|---|
| Visual Studio with Desktop Development with C++ and a Windows SDK | VS 2026, MSVC 14.52, Windows SDK 10.0.26100 |
| CMake and CPack | 4.3.1 from Visual Studio |
| Python | CPython 3.12 x64 with Mako |
| Boost | 1.87.0 source, built as x64 Release static libraries with the dynamic CRT |
| libusb | 1.0.30 upstream archive, `include` and `VS2025/MS64/dll` |
| NSIS | 3.11, installed or portable |

Put CMake and `makensis.exe` on the current shell's `PATH`. Extract Boost and libusb into the dependency directory below. Install the Python modules with `python -m pip install mako requests`. Mako generates UHD sources during the build. Requests supports the optional image downloader. [Visual Studio](https://visualstudio.microsoft.com/downloads/) · [Python](https://www.python.org/downloads/windows/) · [Boost 1.87.0](https://archives.boost.io/release/1.87.0/source/) · [libusb 1.0.30](https://github.com/libusb/libusb/releases/tag/v1.0.30) · [NSIS 3.11](https://sourceforge.net/projects/nsis/files/NSIS%203/3.11/)

```powershell
$repo = 'D:/antsdr-uhd'               # Repository root containing host/ and images/
$deps = 'D:/antsdr-deps'
$src = "$repo/host"
$build = "$repo/build"
$boost = "$deps/boost_1_87_0"
$stageBoost = "$deps/boost-stage"
$usb = "$deps/libusb-1.0.30"
$images = "$deps/package-images"
$vsCMake = Join-Path $env:VSINSTALLDIR 'Common7/IDE/CommonExtensions/Microsoft/CMake/CMake/bin'
$env:Path = "$vsCMake;$env:Path"
$python = (Get-Command python.exe -ErrorAction Stop).Source
Get-Command cmake.exe, cpack.exe, makensis.exe, cl.exe -ErrorAction Stop
& $python -c 'import mako; print(mako.__version__)'
if ($LASTEXITCODE) { throw 'Check Python and Mako' }
```

Start with a fresh Windows build directory. Short paths without spaces are recommended because the current NSIS template expects the generated libusb license path without spaces.

If your Windows clone fails on Linux kernel files named `aux.c` or `aux.h`, use a sparse checkout that includes the host build inputs. The full firmware tree can be checked out on a Linux filesystem.

```powershell
git clone --no-checkout --branch uhd_4.9 https://github.com/MicroPhase/antsdr_uhd.git $repo
git -C $repo sparse-checkout set --cone --sparse-index host demo images
git -C $repo read-tree -m -u HEAD
```

UHD uses the repository's `images/manifest.txt` when configuring utilities. Keep the `images/` directory alongside `host/` when copying the source tree.

## 2. Build Boost

Boost 1.87 predates VS 2026 autodetection. Point Boost.Build to the active x64 compiler and the VS setup script. `14.3` is the toolset label Boost.Build accepts here. The actual compiler is the current `cl.exe`.

```powershell
$cl = (Get-Command cl.exe -ErrorAction Stop).Source.Replace('\', '/')
$vcvars = (Join-Path $env:VSINSTALLDIR 'VC/Auxiliary/Build/vcvars64.bat').Replace('\', '/')
$boostConfig = "$deps/boost-msvc.jam"
'using msvc : 14.3 : "{0}" : <setup-amd64>"{1}" ;' -f $cl, $vcvars |
    Set-Content -Encoding ascii $boostConfig

Push-Location $boost
try {
    cmd.exe /d /c 'bootstrap.bat msvc'
    if ($LASTEXITCODE) { throw 'Boost bootstrap failed' }
    .\b2.exe "--project-config=$boostConfig" -j8 "--build-dir=$deps/boost-build-x64" `
        "--stagedir=$stageBoost" toolset=msvc-14.3 variant=release architecture=x86 `
        address-model=64 link=static runtime-link=shared threading=multi `
        --with-chrono --with-date_time --with-filesystem --with-program_options `
        --with-serialization --with-thread --with-test stage
    if ($LASTEXITCODE) { throw 'Boost build failed' }
} finally {
    Pop-Location
}
```

## 3. Select images, build, and package

Place the firmware and FPGA images you intend to ship in `$images`. For Ettus B2xx devices, use the `b2xx_` entries in the versioned UHD image manifest. The archive URLs are relative to `https://files.ettus.com/binaries/cache/`. Verify each archive against the listed SHA-256 before extracting it. For AntSDR USB devices, use images that match the board and FPGA capacity. Ethernet boards use firmware on the device. [UHD 4.9.0.0 image manifest](https://raw.githubusercontent.com/EttusResearch/uhd/v4.9.0.0/images/manifest.txt) · [U220 100T FPGA sources](https://github.com/MicroPhase/antsdr_uhd/tree/uhd_4.9/firmware/fpga/u220-100t) · [U220 200T FPGA sources](https://github.com/MicroPhase/antsdr_uhd/tree/uhd_4.9/firmware/fpga/u220)

When shipping both Ettus B210 and AntSDR U220 support, give the AntSDR image a distinct filename and select it with `fpga=`. A device-specific package can use the default filename UHD requests after the image has been verified for that hardware.

```powershell
if (-not (Test-Path $images -PathType Container)) { throw 'Prepare package-images first' }

cmake -S $src -B $build -G 'Visual Studio 18 2026' -A x64 `
    "-DBoost_DIR=$stageBoost/lib/cmake/Boost-1.87.0" -DBoost_USE_STATIC_LIBS=ON `
    -DVCPKG_TARGET_TRIPLET=uhd-x64-windows-static-md "-DPYTHON_EXECUTABLE=$python" `
    "-DLIBUSB_INCLUDE_DIRS=$usb/include" "-DLIBUSB_LIBRARIES=$usb/VS2025/MS64/dll/libusb-1.0.lib" `
    -DCPACK_GENERATOR=NSIS -DUHD_ANTSDR_WINDOWS_INSTALLER=ON -DUHD_RELEASE_MODE=antsdr-test `
    -DENABLE_EXTEND_WIN_PACKAGING=ON -DENABLE_LIBUHD=ON -DENABLE_UTILS=ON -DENABLE_EXAMPLES=ON `
    -DENABLE_ANT=ON -DENABLE_USB=ON -DENABLE_B100=ON -DENABLE_B200=ON `
    -DENABLE_USRP1=OFF -DENABLE_USRP2=OFF -DENABLE_X300=OFF -DENABLE_MPMD=OFF -DENABLE_SIM=OFF `
    -DENABLE_OCTOCLOCK=OFF -DENABLE_TESTS=OFF -DENABLE_PYTHON_API=OFF -DENABLE_PYMOD_UTILS=OFF `
    -DENABLE_MANUAL=OFF -DENABLE_DOXYGEN=OFF -DENABLE_MAN_PAGES=OFF "-DUHD_IMAGES_SRC_DIR=$images"
if ($LASTEXITCODE) { throw 'UHD CMake configure failed' }

cmake --build $build --config Release --parallel 4
if ($LASTEXITCODE) { throw 'UHD Release build failed' }

cmake --install $build --config Release --prefix "$build/stage"
if ($LASTEXITCODE) { throw 'UHD staging failed' }

cpack --config "$build/CPackConfig.cmake" -G NSIS -C Release -B "$build/dist"
if ($LASTEXITCODE) { throw 'NSIS packaging failed' }
```

`VCPKG_TARGET_TRIPLET` selects UHD's static Boost and dynamic CRT settings. The library paths above point to the actual Boost and libusb dependencies. The package is `$build/dist/AntSDR-UHD-4.9-Win64-Test-Setup.exe`. The default install location is `C:\Program Files\AntSDR UHD Test`. The installer includes x64 runtime libraries, libusb, and the repository's Ettus WinUSB INF/CAT files. USB hardware IDs outside those INFs require their own WinUSB binding.

## 4. Verify the installation

Run `$build/stage/bin/uhd_config_info.exe --enabled-components` and check for `ANT`, `USB`, `B100`, and `B200`. Install the EXE on the test machine and run the tools from the installation directory. Reconnect the USB device before checking discovery and FPGA loading. The installer's details view shows the PnPUtil output and exit code. Verify uninstall on the test machine as well.

```powershell
$bin = 'C:/Program Files/AntSDR UHD Test/bin'
& "$bin/uhd_config_info.exe" --version
& "$bin/uhd_find_devices.exe" --args='type=b200'
# Replace the example serial and FPGA path with the values for your USB board.
& "$bin/uhd_usrp_probe.exe" --args='type=b200,serial=YOUR_SERIAL,fpga=D:/images/your-board.bin'
# Replace the example IP with the address of your Ethernet board.
& "$bin/uhd_usrp_probe.exe" --args='type=ant,addr=192.168.1.10'
```

The test EXE is unsigned. Keep the original Ettus INF files with their signed catalog. [Ettus Windows installation guide](https://files.ettus.com/manual/page_install_binary.html#install_win)
