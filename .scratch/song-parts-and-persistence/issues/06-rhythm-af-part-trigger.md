# 06: Casio CTK-6000 Rhythm `A`–`F` Part Trigger Integration

Status: done
Blocked by: 04

## Goal

Wire the physical Casio CTK-6000 Rhythm `A`–`F` buttons to trigger live Part switching (`A`–`F`) in `@block` using the verified Channel 1 + Channel 4 MIDI burst signatures.

## Requirements

- [x] Detect Rhythm `A`–`F` bursts via **Channel 4 (`0xB3`/`0xC3`)** `(MSB, LSB, PC)` + NRPN (`CC 99=2, CC 98=1`) so Rhythm `E`/`F` never collide with Tone `B`/`A` on Channel 1.
- [x] Correlate or briefly defer Channel 1 `PC` track-selection (or cancel a pending Ch 1 `EVT_CASIO_BTN` within the burst window) when followed by the Channel 4 Rhythm burst (`0xC3` + NRPN `99=2, 98=1`), preventing false Track `A`–`L` selection/mute toggles when pressing Rhythm `A`–`F` or scrolling the Data Wheel in Rhythm mode.
- [x] Map default Rhythm `A`–`F` signatures (`A: 8/0/4`, `B: 2/0/66`, `C: 10/0/0`, `D: 2/0/73`, `E: 2/0/4`, `F: 2/0/0`) and add `MEM_RHYTHM_SIGS` Learn overrides (persisted in `@serialize`) so users can bind custom rhythms selected with the Data Wheel; ignore unrecognized Ch 4 signatures while scrolling the wheel.
- [x] Swallow all Channel 4 Rhythm burst `PC`/`CC` and SysEx (`F0 7F 7F 04 05 ... F7`) messages so they never reach downstream VSTis.
- [x] Treat Rhythm `A`–`F` hardware triggers as **switch-only** (pressing the already-active Rhythm button emits no MIDI, so no double-tap, toggle, or hardware cancel-arm should depend on re-pressing the same Rhythm button; cancelling an armed switch stays UI-only or via selecting another Part).

## Comments

- Implemented in `CTK6000_Looper.jsfx` (`midirecv_buf` parser with `correlate_ch4_rhythm`, `RHYTHM_WINDOW_SEC = 0.06` Ch 1 deferral, `MEM_RHYTHM_SIGS` + right-click Rhythm Learn on Part pills, SysEx swallow, and `from_hw = 1` switch-only `request_part_switch`) and verified in the EEL2 simulation harness.
