# ROBOTIS AI Sapiens K1 RadioMaster SD Card Package

This repository contains the official SD card files and firmware image of the RadioMaster Pocket transmitter for the ROBOTIS AI Sapiens K1 platform. The package provides the model setup, telemetry screens, motion names and voice prompts that match the ROBOTIS K1 custom branch of EdgeTX v2.12.6. It is not an official EdgeTX release.

> **For the AI Sapiens K1 only. Do not use this package for aircraft.**
> Read [Safety](#safety) before you install it.

For product information and documentation, visit:
  - [AI Sapiens](https://www.robotis.com/en/product/ecosystem-aisapiens.php)
  - [Documentation for AI Sapiens](https://docs.robotis.com/docs/systems/aisapiens/introduction)

To get the source code of the firmware, visit:
  - [AI Sapiens K1 RadioMaster Pocket Firmware](https://github.com/ROBOTIS-GIT/edgetx/tree/feature-k1-edgetx)

To explore the ROS 2 packages for the AI Sapiens, visit:
  - [AI Sapiens ROS 2 Packages](https://github.com/ROBOTIS-GIT/ai_sapiens)

For usage instructions and demonstrations, check out:
  - [Tutorial Videos](https://www.youtube.com/@ROBOTISOpenSourceTeam)

To learn more about EdgeTX, visit:
  - [EdgeTX User Manual](https://manual.edgetx.org/)

## Package contents

```text
├── manifest.json                Version, source commit and checksum of every file
├── CHANGELOG.rst                Changes in each version
├── docs/k1-telemetry-values.md  Meaning of the telemetry values
├── sdcard/                      Files to copy to the SD card
│   ├── FIRMWARE/                Firmware image, including the bootloader
│   ├── MODELS/model00.yml       K1 channel setup
│   ├── RADIO/k1-modes.txt       Names of the 200 motion slots
│   ├── RADIO/k1-radio-name.txt  Serial number shown on the transmitter
│   ├── SCRIPTS/                 Telemetry pages and the mode tool
│   └── SOUNDS/en/               Stop and battery voice prompts
└── tests/                       Package checks
```

This is an addition to the standard [EdgeTX 2.12 SD card files](https://github.com/EdgeTX/edgetx-sdcard/releases), not a complete SD card image.

## Installation

1. Disconnect the drive power of the robot. Back up the complete SD card and the current firmware of the transmitter.
2. Copy the contents of `sdcard/` to the SD card. On a transmitter that is already set up, keep your own `RADIO/radio.yml`, `RADIO/k1-radio-name.txt`, `MODELS/` and `RADIO/k1-modes.txt`.
3. Delete the old `.luac` file next to each `.lua` file you replaced.
4. Eject the SD card safely. Turn the transmitter off, then hold both horizontal trims inward while you turn it on.
5. Select **Write Firmware** and choose `K1-2.12.6-POCKET.bin`. This updates the firmware and keeps the installed bootloader.
6. Restart the transmitter and check that **SYS > VERSION** shows `ROBOTIS K1 custom branch` and `66e8c14f`.

The image uses the generic serial number `SNPR50A0000`. To use your own serial number, [build the firmware](https://github.com/ROBOTIS-GIT/edgetx/blob/66e8c14f006337d71e82e2f5de56495d9d51ad8b/docker/README.md) with it.

## Channels

| Channel | Control | Function |
| --- | --- | --- |
| CH1 - CH4 | Sticks | Stick input |
| CH5 - CH9 | SA, SB, SC, SD, SE | Switch positions |
| CH10 | P1 | Dial position |
| CH11 | Roller | Motion slot: `1000 + 5 * slot` us, slots 0 to 199 |
| CH12 | Both horizontal trims | Stop request: 2000 us stop, 1000 us released (sent at startup) |

To rename motions, edit the first column of `RADIO/k1-modes.txt` and keep the order and the numbers. Changing a name does not add a motion to the robot.

## Safety

- The stop request is not an independent safety device. Always keep the physical e-stop of the robot within reach.
- Push both horizontal trims outward for 0.5 s to request a stop. Release them, then hold for 3 s to clear it.
- Turning on the transmitter releases its own stop request, even if you set it before you turned the transmitter off. The physical e-stop of the robot stays active.
- Before you go back to version 1.0.0, delete `RADIO/k1-estop.txt` from the SD card. Version 1.1.0 ignores this file but does not delete it, so 1.0.0 can send an old stop request again.
- If the robot loses power, it can forget the transmitter stop until the link returns.
- The screen shows what the transmitter requests. It does not confirm that the robot has stopped.

## Package checks

```bash
python3 tests/verify_package.py
texlua tests/mode-table.lua
texlua tests/estop.lua
```

## License

Copyright 2026 ROBOTIS CO., LTD.

The files by ROBOTIS in this package are licensed under [Apache-2.0](LICENSE) unless marked otherwise.

**The firmware image in `sdcard/FIRMWARE` is not covered by Apache-2.0.** It is built from EdgeTX and licensed under [GPL-2.0-only](LICENSES/GPL-2.0-only.txt). [NOTICE.md](NOTICE.md) names its source code.

[THIRD_PARTY.md](THIRD_PARTY.md) lists the components in the firmware image and the origin of the voice prompts.
