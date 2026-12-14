# 04: Quantized Live Part Switching & Armed-Record Transfer

Status: done
Blocked by: 03

## Goal

Enable glitch-free live switching between Parts `A`–`F` aligned to `p_rec_quantize` (`Immediate`, `Bar`, `1/2 Bar`, `Beat`, `1/2 Beat`), restarting the target Part at Bar 1, Beat 1 and handling armed recordings across the boundary.

## Requirements

- [x] Clicking a Part (`A`–`F`) or triggering a Part switch arms `pending_part_switch` aligned to `get_grid_samples()` (or switches immediately when `p_rec_quantize == 0`).
- [x] On transition, reset the active Part playhead to Bar 1, Beat 1 (`pos = 0`) and apply crossfade/de-click on audio output.
- [x] **Armed-record transfer:** if recording is armed via pedal before the boundary and a Part switch is also armed, execute the Part switch first at the boundary and begin recording immediately on Bar 1, Beat 1 of the destination Part.
- [x] If switching to an empty Part with recording armed (or auto-arming empty destination), start recording cleanly on the selected Track at Bar 1, Beat 1 without writing frames to the outgoing Part.
- [x] Display armed Part indicator (blinking/highlighted) in `@gfx` until the quantized boundary hits.

## References

- [ADR-0002: Armed Record Transfers Across Quantized Part Switch](../../../docs/adr/0002-armed-record-transfers-across-part-switch.md)

## Comments

- Implemented in `CTK6000_Looper.jsfx` (`request_part_switch`, `execute_part_switch`, `PART_XFADE_SAMPLES` de-click ramp, `pending_part` evaluation prior to track transitions in `@sample`, and pulsing `->X` Part indicator in `@gfx`) and verified in the EEL2 simulation harness.
