^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Changelog for radiomaster_sdcard
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

1.1.1 (2026-12-29)
------------------
* Changed the default names of motion slots 0 to 5 to match the robot:
  GetUp, LieFaceDown, LieFaceUp, Squat, Dance1 and Dance2. The names of the
  other slots start again at Mimic_custom1.
* The firmware image is the same as in 1.1.0.
* Contributors: Eunsung Kim

1.1.0 (2026-12-23)
------------------
* Changed the firmware to release the transmitter stop request at startup.
  The physical e-stop of the robot is not affected.
* The firmware no longer saves the stop request on the SD card. An existing
  ``RADIO/k1-estop.txt`` is not used.
* Updated the firmware source to ROBOTIS-GIT/edgetx 66e8c14f.
* Replaced the license summary in LICENSE with the Apache-2.0 text. The
  firmware image remains licensed under GPL-2.0-only.
* Contributors: Eunsung Kim

1.0.0 (2026-12-22)
------------------
* Added the AI Sapiens K1 SD card package for the RadioMaster Pocket,
  based on EdgeTX v2.12.6.
* Contributors: Eunsung Kim
