# 03: 6 Song Parts (`A`–`F`) Data Model, Per-Part Tempo/Measure, and UI Switcher

Status: done
Blocked by: 01, 02

## Goal

Introduce 6 independent Song Parts (`A`–`F`) sharing the 12 persistent Tracks (`A`–`L`), with per-Part bar count, BPM/Measure (in `Internal` clock mode), UI Part selector bar, and scoped `Clear Part` vs `Clear All`.

## Requirements

- [x] Store 6 Part slots (`A`–`F`) with `master_bars`, `bpm`, `ts_num`, `ts_den`, and per-track recording state (`has_audio`, `len_samples`, `midi_count`, waveform peaks).
- [x] Keep Track identity and strip settings (name, color, routing, input channel, volume, mute) shared across all Parts.
- [x] In `Internal` clock mode, switching to a Part applies that Part's `bpm`, `ts_num`, and `ts_den` (editing BPM/Measure updates the active Part). In `Sync DAW` mode, follow REAPER's tempo and time signature while keeping the Part's `master_bars`.
- [x] Add a Part selector bar (`A`–`F`) in `@gfx` showing empty/recorded/active/armed states.
- [x] Separate `Clear Part` (clears active Part only) from `Clear All` (clears all 6 Parts, requiring confirmation or `Shift+click`).

## Comments

- Implemented in `CTK6000_Looper.jsfx` (`MEM_PART_META`, `MEM_SLOT_CONFIG`, `SLOT_FIELD_BASE` split, `apply_part_tempo`, Song Parts bar in `@gfx`, and `CLEAR PART` vs 2-step/`Shift+click` `CLEAR ALL`) and verified in the EEL2 simulation harness.
