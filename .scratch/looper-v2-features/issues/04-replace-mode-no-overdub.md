# 04: Replace Mode (Disable Track Overdub) Aligned to Metric

**What to build:** Add a mode option to disable track overdubbing so that instead of layering two passes on top of each other on the same track, holding the sustain pedal on a recorded track replaces the old take with the new pass continuously until the pedal is released. Both entering replacement and finishing it respect the global quantization granularity so the resulting loop stays tightly aligned to the bar/subdivision metric, with single-step Undo preserved.

**Blocked by:** 03 (Global Recording Granularity, Quantized Overdub, and ARMED Visual Distinction)

**Status:** done

- [x] A clear toggle switches between `OVERDUB` (layering new passes over existing audio) and `REPLACE` (overdubbing disabled).
- [x] In `REPLACE` mode, pressing the pedal on a `PLAY` track enters `ARMED REPLACE` (or starts immediately if granularity is `Immediate`), keeps the previous audio audible until the grid boundary, saves an Undo snapshot, and then overwrites the track buffer with the incoming pass.
- [x] Continuing to hold the pedal past the loop length in `REPLACE` mode overwrites pass-by-pass cleanly without mixing previous passes underneath and without auto-cutting before the pedal is released.
- [x] Releasing the pedal in `REPLACE` mode finishes on the next quantization grid boundary (when quantized), applies click-free crossfades, and leaves only the final replacement pass in the track.
- [x] `UNDO` restores the pre-replacement audio snapshot cleanly.
