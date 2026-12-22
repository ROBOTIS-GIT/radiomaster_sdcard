# K1 Telemetry Values

This document explains the values on the telemetry pages of the K1 RadioMaster
Pocket package. Open the TELE screen and press `PAGE >` to change the page.

| Page | Script | Content |
| --- | --- | --- |
| `Robot Status` | `ROBOT.lua` | Uplink, downlink and robot battery |
| `K1 Battery` | `K1BATT.lua` | Battery details |
| `ELRS Link` | `K1LINK.lua` | Uplink details |
| `ELRS RF` | `K1RF.lua` | RF mode and downlink details |

The stop overlay shows the request of the transmitter. A good link or a fresh
battery value does not confirm that the robot has stopped.

## Status

| Display | Source | Rule |
| --- | --- | --- |
| `UPLINK` | `RQly` | `OK` from 70 to 100%, `WEAK` from 1 to 69%, `LOST` at 0% or without a value |
| `DOWNLINK` | `TQly` | Same limits. Without `TQly` it shows `OK ?` while battery values arrive, otherwise `LOST ?`. |
| `K1 BATT` | `Bat%`, `RxBt` | Charge and voltage. `?` means that no current value is available. |
| `BATT TELE` | `Bat%`, `RxBt` | `OK` while at least one of the values arrives, otherwise `NO BATT` |

Battery values stay on the screen for up to 800 ms after the last update.
`BATT TELE OK` means that the transmitter receives battery values. It does not
prove that the battery is healthy.

The main screen shows `Link OK` only when `RQly` is good and battery values are
current. It shows `NO BATT` when the link is good but no battery value arrives.

## Battery values

| Label | Unit | Meaning |
| --- | --- | --- |
| `RxBt` | V | Voltage of the robot battery |
| `Curr` | A | Discharge current. It is 0 while the battery is idle or charging. |
| `Capa` | mAh | Not used. This is not the remaining capacity. |
| `Bat%` | % | Charge of the robot battery |

## Link values

| Label | Unit | Meaning |
| --- | --- | --- |
| `1RSS`, `2RSS` | dB | Uplink signal strength of receiver antenna 1 and 2. Closer to 0 is stronger. |
| `RQly` | % | Uplink quality |
| `RSNR` | dB | Uplink signal-to-noise ratio. Higher is better. |
| `ANT` | - | Active receiver antenna |
| `RFMD` | - | ELRS packet rate mode |
| `TPWR` | mW | Transmit power |
| `TRSS` | dB | Downlink signal strength |
| `TQly` | % | Downlink quality |
| `TSNR` | dB | Downlink signal-to-noise ratio. Higher is better. |

## Troubleshooting

- `UPLINK OK` with `NO BATT`: the control link works, but no battery values
  arrive. Check the battery connection of the robot.
- `UPLINK LOST`: the robot does not receive the transmitter. Check the power of
  the robot, the distance and the antennas.
