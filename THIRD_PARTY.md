# Third-Party Licenses

## Firmware image

`sdcard/FIRMWARE/K1-2.12.6-POCKET.bin` is built from the source named in
[NOTICE.md](NOTICE.md#source-code-of-the-firmware-image).

| Component | License | Text |
| --- | --- | --- |
| [EdgeTX 2.12.6](https://github.com/EdgeTX/edgetx/releases/tag/v2.12.6) with ROBOTIS changes | GPL-2.0-only | [GPL-2.0-only.txt](LICENSES/GPL-2.0-only.txt) |
| [TinyUSB 0.21.0](https://github.com/hathach/tinyusb/tree/0.21.0) | MIT | [Pocket-notices.txt](LICENSES/Pocket-notices.txt) |
| Arm CMSIS 4.30, STM32F4 device files 2.6.7 | BSD-3-Clause | [Pocket-notices.txt](LICENSES/Pocket-notices.txt) |
| STM32F4 HAL, FreeRTOS, Lua, FatFs | BSD-3-Clause, MIT, MIT, FatFs license | [Pocket-notices.txt](LICENSES/Pocket-notices.txt) |
| Newlib (`libg_nano.a`, `libm.a`) | Several permissive licenses | [Newlib.txt](LICENSES/Newlib.txt) |
| GCC runtime (`libgcc.a`, `libstdc++_nano.a`) | GPL-3.0 with GCC Runtime Library Exception 3.1 | [GCC-runtime.txt](LICENSES/GCC-runtime.txt) |

The Newlib and GCC texts come from Arm GNU Toolchain 14.2.rel1 and also cover
parts that are not in this image.

## Voice prompts

- Files: `k1activ_woman.wav`, `k1deact_woman.wav`, `robot_battery_low.wav` and
  `robot_battery_{10,20,30,40,50}.wav` in `sdcard/SOUNDS/en`
- Synthesized from text on 2026-12-22 with
  [Kokoro-82M v1.0](https://huggingface.co/hexgrad/Kokoro-82M) and
  [kokoro-onnx 0.5.0](https://github.com/thewh1teagle/kokoro-onnx)
- Voice mix: `bf_lily` 42%, `af_bella` 38%, `bf_emma` 20% (en-gb)
- The model weights are licensed under Apache-2.0. The model card states that
  training used permissive or non-copyrighted audio, including synthetic audio
  from closed commercial TTS models. The model and the synthesis software are
  not part of this package.
- ROBOTIS licenses these voice prompts under [Apache-2.0](LICENSES/Apache-2.0.txt)
  to the extent that it holds rights in them.
