# 05: Casio CTK-6000 Rhythm `A`–`F` MIDI Output Research & Hardware Log Test

Status: done

## Goal

Determine whether the Casio CTK-6000's 6 physical Rhythm Category buttons (`A`–`F`) transmit any MIDI messages (CC, PC, SysEx, or Accomp Out events) so we can design the hardware Part trigger on verified facts.

## Requirements

- [x] Search official Casio CTK-6000 / WK-6500 MIDI Implementation docs and community/forum reports for Rhythm `A`–`F` button MIDI output.
  - **Finding (2026-12-14):** Official Casio CTK-6000 / WK-6500 MIDI Implementation documentation and Casio Music Forums confirm that Rhythm Category and accompaniment panel buttons operate locally on the internal auto-accompaniment engine and **do not transmit MIDI CC, Program Change, or SysEx** on press. `AccompOut` (`on`/`off`) only streams active accompaniment playback notes (`A09`–`A16`) while a rhythm is playing, not rhythm-category button presses.
- [x] Capture a raw MIDI log in REAPER (`ReaControlMIDI` logger) while pressing Rhythm `A`–`F` on the physical CTK-6000 (with `AccompOut` OFF and ON) to confirm 100% that no undocumented MIDI/SysEx is emitted before choosing a fallback trigger in ticket `06`.
  - **Hardware Log Verified (2026-12-14):** Pressing Rhythm `A`–`F` **does** emit MIDI bursts on both **Channel 1 (`B0`/`C0`)** and **Channel 4 (`B3`/`C3`)** with NRPN `CC 99=2, CC 98=1`:
    - `A`: `MSB 8, LSB 0, PC 4`
    - `B`: `MSB 2, LSB 0, PC 66`
    - `C`: `MSB 10, LSB 0, PC 0`
    - `D`: `MSB 2, LSB 0, PC 73`
    - `E`: `MSB 2, LSB 0, PC 4` (collides with Tone `B` on Ch 1)
    - `F`: `MSB 2, LSB 0, PC 0` (collides with Tone `A` on Ch 1)
    - **No repeat MIDI:** Pressing the already-active Rhythm `A`–`F` button a second time emits **no MIDI** (no double-tap/re-trigger support).
- [x] Document the verified byte sequences (or confirm zero MIDI output) in `docs/casio-ctk6000-midi.md` and unblock ticket `06`.

## Comments
