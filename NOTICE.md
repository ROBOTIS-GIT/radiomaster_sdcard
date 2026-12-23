# Notices

- The package data, Lua scripts, model setup and motion table by ROBOTIS are
  licensed under Apache-2.0 unless noted otherwise.
- The firmware image is the ROBOTIS K1 custom branch of
  [EdgeTX v2.12.6](https://github.com/EdgeTX/edgetx/releases/tag/v2.12.6),
  licensed under [GPL-2.0-only](LICENSES/GPL-2.0-only.txt). EdgeTX and its
  contributors keep their copyrights. ROBOTIS maintains the K1 changes. This
  is not an official EdgeTX release.
- [THIRD_PARTY.md](THIRD_PARTY.md) lists the components in
  the firmware image and the origin of the voice prompts.

## Source code of the firmware image

- File: `sdcard/FIRMWARE/K1-2.12.6-POCKET.bin`
- Source: [ROBOTIS-GIT/edgetx at `66e8c14f`](https://github.com/ROBOTIS-GIT/edgetx/tree/66e8c14f006337d71e82e2f5de56495d9d51ad8b)
  with the submodules pinned by that commit
- The README of that commit also describes an old stop behavior. See the
  [corrected description](https://github.com/ROBOTIS-GIT/edgetx/blob/c278d66ef8631d41b1fd5a2c939ca86aa1204831/README.md#safety).
  The two commits differ only in the README.
- Build instructions: [docker/README.md](https://github.com/ROBOTIS-GIT/edgetx/blob/66e8c14f006337d71e82e2f5de56495d9d51ad8b/docker/README.md)
- Builder: `ghcr.io/edgetx/edgetx-dev:2.12.0` (linux/amd64), digest
  `sha256:c7625251a8808a955720ae9dd86bf1c220b3349204608edfcb005a12808b77c3`
- Target: X7 / POCKET, English, serial number `SNPR50A0000`
- For an identical file, export `TZ=UTC` and `SOURCE_DATE_EPOCH=1797991586`
  inside the builder before you run the CMake commands of the build
  instructions.

`manifest.json` records the commit and the SHA-256 checksum of the image.
