# Shared Audio Pool and Compact Serialization for 6 Parts

`CTK6000_Looper.jsfx` is constrained by JSFX `options:maxmem=128000000` (128M memory slots). Statically allocating 6 Parts × 12 Tracks × 4,800,000 stereo frames would require ~748M slots, exceeding JSFX memory limits by 6×. Instead, we use a single shared dynamic stereo audio pool inside `maxmem` that allocates slices only for non-empty `(Part, Track)` slots, and `@serialize` writes/reads only active recorded lengths (`len_samples * 2` + MIDI loops + waveform peaks) into the REAPER `.rpp` project state.

## Consequences

- Up to ~22 minutes of total stereo audio at 48 kHz can be distributed flexibly across all 6 Parts × 12 Tracks without arbitrary per-part duration caps.
- Clearing a Track or Part must compact/reclaim pool space so long live sessions do not fragment memory.
- REAPER `.rpp` project files grow proportionally to the amount of recorded audio persisted across Parts.
