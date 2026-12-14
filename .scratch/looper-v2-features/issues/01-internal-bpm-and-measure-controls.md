# 01: Internal BPM and Measure Controls (Sync DAW / Internal)

**What to build:** Allow the user to switch the looper clock between following REAPER's transport (`Sync DAW`) and running from plugin-owned tempo and time signature (`Internal`). When in `Internal` mode, the user can edit BPM and Measure (numerator and denominator) directly from the plugin UI and parameters, immediately updating loop lengths, the timeline bar ruler, and per-track beat grids, and persisting these settings across project saves.

**Blocked by:** None (can start immediately)

**Status:** done

- [x] A clock source toggle switches cleanly between `Sync DAW` (reads host tempo, time signature, and beat position) and `Internal` (uses plugin BPM and Measure and runs the clock freely even when REAPER transport is stopped).
- [x] BPM and Measure (numerator/denominator) can be modified directly from the plugin interface and parameters, clamping to safe musical ranges.
- [x] Changing BPM or Measure in `Internal` mode updates bar duration, the top transport readout, the timeline ruler, and track beat grids without requiring a plugin reload.
- [x] Clock source, internal BPM, and internal Measure persist across project save/reload.
