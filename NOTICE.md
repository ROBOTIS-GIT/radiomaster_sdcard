# Notices

- The package data, Lua scripts, model setup and motion table by ROBOTIS are
  licensed under Apache-2.0 unless noted otherwise.
- The firmware image is the ROBOTIS K1 custom branch of
  [EdgeTX v2.12.6](https://github.com/EdgeTX/edgetx/releases/tag/v2.12.6),
  licensed under [GPL-2.0-only](LICENSES/GPL-2.0-only.txt). EdgeTX and its
  contributors keep their copyrights. ROBOTIS maintains the K1 changes. This
  is not an official EdgeTX release.
- [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) lists the components in
  the firmware image and the origin of the voice prompts.

## Source code of the firmware image

- File: `sdcard/FIRMWARE/K1-2.12.6-POCKET.bin`
- Source: [ROBOTIS-GIT/edgetx at `3a446bf1`](https://github.com/ROBOTIS-GIT/edgetx/tree/3a446bf1f9d0c77c979d97671679dfc928e3a0cc)
  with the submodules pinned by that commit
- Build instructions: [docker/README.md](https://github.com/ROBOTIS-GIT/edgetx/blob/3a446bf1f9d0c77c979d97671679dfc928e3a0cc/docker/README.md)
- Builder: `ghcr.io/edgetx/edgetx-dev:2.12.0` (linux/amd64), digest
  `sha256:c7625251a8808a955720ae9dd86bf1c220b3349204608edfcb005a12808b77c3`
- Target: X7 / POCKET, English, serial number `SNPR50A0000`
- For an identical file, export `TZ=UTC` and `SOURCE_DATE_EPOCH=1797927834`
  inside the builder before you run the CMake commands of the build
  instructions.

`manifest.json` records the commit and the SHA-256 checksum of the image.
