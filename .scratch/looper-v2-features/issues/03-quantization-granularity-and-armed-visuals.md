# 03: Global Recording Granularity, Quantized Overdub, and ARMED Visual Distinction

**What to build:** Replace the binary Immediate/Quantized start option with a global quantization granularity setting (`Immediate`, `Bar`, `1/2 Bar`, `Beat`, `1/2 Beat`) that governs **both** the start and stop of recording so loops always open and close cleanly on the selected rhythmic grid. Apply this exact same quantization behavior to `OVERDUB` (so pressing and releasing the pedal on an existing track respects the grid instead of cutting in/out immediately), and introduce unmistakable visual differentiation in the UI between `ARMED` states (waiting for the next grid point) and active capture (`REC` / `OVERDUB`).

**Blocked by:** None (can start immediately)

**Status:** done

- [x] A global granularity selector lets the user choose `Immediate`, `Bar`, `1/2 Bar`, `Beat`, or `1/2 Beat` and persists across saves.
- [x] Pressing the pedal on an `EMPTY` or `PLAY` track when a quantized granularity is active enters a dedicated `ARMED` state (`ARMED REC` or `ARMED OD`) and transitions to active capture exactly on the next grid boundary.
- [x] Releasing the pedal during quantized `REC` or `OVERDUB` arms a quantized stop that continues capturing until the next grid boundary so both start and end align to the chosen metric.
- [x] Releasing the pedal while still `ARMED` (before capture begins) cancels cleanly back to `EMPTY` or `PLAY` without altering existing audio.
- [x] The track lane and state badge visually distinguish `ARMED` (waiting state, e.g., pulsing/distinct amber indicator without active capture fill) from active `REC` (red) and active `OVERDUB` (distinct non-amber capture palette).
