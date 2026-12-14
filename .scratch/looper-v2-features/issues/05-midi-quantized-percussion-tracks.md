# 05: Per-Track MIDI Loop and Grid Quantizer for Percussion (Channel 10)

**What to build:** Allow individual tracks to operate as MIDI-quantized loop tracks (ideal for percussion played from the Casio toward a Drum VSTi) rather than audio loop tracks. When a track is set to MIDI mode with a quantize grid (e.g. `1/16`, `1/8`, `1/8T`), incoming Note On/Off events recorded during `REC`, `OVERDUB`, or `REPLACE` are snapped to the nearest rhythmic subdivision, stored in a per-track MIDI loop buffer, and played back via MIDI Channel 10. Selecting a MIDI track automatically redirects live incoming notes to Channel 10 so playing other tracks never triggers the drum instrument.

**Blocked by:** 03 (Global Recording Granularity, Quantized Overdub, and ARMED Visual Distinction), 04 (Replace Mode Aligned to Metric)

**Status:** done

- [x] Each track can be toggled between `Audio` mode and `MIDI` mode, with a selectable quantization grid (`1/16`, `1/8`, `1/8T`, or unquantized MIDI) persisted across saves.
- [x] Recording on a `MIDI` track obeys the same `ARMED`, `REC`, `OVERDUB`, `REPLACE`, `MUTE`, `CLEAR`, and `UNDO` lifecycle as audio tracks.
- [x] Captured MIDI notes are snapped to the track's quantize grid within the track's bar length and emitted sample-accurately on MIDI Channel 10 on every loop cycle, avoiding stuck notes on stop, mute, or clear.
- [x] While a `MIDI` track is selected, live incoming MIDI notes are routed to Channel 10 for monitoring/playing the drum instrument; when an `Audio` track is selected, live notes do not trigger Channel 10 while any recorded MIDI loops continue playing.
- [x] The track lane renders visual markers for quantized MIDI note hits aligned to the beat/bar grid.
