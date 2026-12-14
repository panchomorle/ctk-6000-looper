# 07: Compact Recording Persistence in `@serialize`

Status: ready-for-human
Blocked by: 02, 03

## Goal

Persist all recorded audio buffers, MIDI loops, waveform peaks, and Part/Track state across REAPER project save/reload (`.rpp`) so reopening a project restores the entire live loop session intact.

## Requirements

- [x] Add a serialization format version header in `@serialize` to remain backward-compatible with older project saves.
- [x] Save and restore Part metadata (`active_part`, per-Part `master_bars`, `bpm`, `ts_num`, `ts_den`).
- [x] For each non-empty `(Part, Track)` slot, serialize `len_samples`, `has_audio`, stereo audio frames from the shared pool, `MEM_WAVEFORM_PEAKS`, and `MEM_MIDI_LOOPS` (`midi_count` entries). Skip empty slots for compact `.rpp` size.
- [x] On load (`file_avail(0) >= 0`), rebuild the shared audio pool allocation table cleanly and recalculate waveform peaks if needed.
- [ ] Verify save/reload round-trip in REAPER with multiple non-empty Parts and Tracks.

## References

- [ADR-0001: Shared Audio Pool and Compact Serialization](../../../docs/adr/0001-shared-audio-pool-and-compact-serialization.md)

## Comments

- Implemented in `CTK6000_Looper.jsfx` (`SER_MAGIC`/`SER_VERSION = 2` header, legacy pre-Parts read fallback, compact slot serialization, `ser_skip`, and `rebuild_slot_peaks`). Verified via simulated EEL2 `@serialize` round-trip (`313` stream entries, empty chunk, and legacy save load); live REAPER `.rpp` save/reload test awaits user verification.
