# Song Parts (`A`–`F`), Flexible Bar Counts, and Recording Persistence

## Overview

Extend `CTK6000_Looper.jsfx` from a single-section looper with power-of-two bar presets (`1|2|4|8|16`) and volatile buffers into a 6-Part song looper with arbitrary bar counts (`1`–`32`), quantized live Part switching, and full REAPER project persistence.

## Core Design

1. **Flexible Bar Counts (`1`–`32`):**
   - Each Part defines a master Bar Count (`1`–`32`) via `[- / +]` stepper controls and quick presets (`2/4/6/8/16`).
   - Each Track defaults to `Follow Part` and may override with a custom Bar Count (`1`–`32`) for shorter loops or polyrhythms inside the Part.
2. **6 Song Parts (`A`–`F`):**
   - The 12 Tracks (`A`–`L`) retain their routing, names, colors, volume, and mute state across all Parts.
   - Each Part stores independent audio/MIDI recordings, its master Bar Count, and its own BPM & Measure (applied in `Internal` clock mode; `Sync DAW` follows REAPER's tempo and time signature while keeping the Part's Bar Count).
   - Live switching reuses `p_rec_quantize` (`Immediate`, `Bar`, `1/2 Bar`, `Beat`, `1/2 Beat`) and always starts the target Part from Bar 1, Beat 1 (`pos = 0`).
   - If recording is armed before the boundary (or entering an empty armed Part), the Part switch executes first and recording starts cleanly on Bar 1, Beat 1 of the destination Part.
   - Hardware trigger (`Rhythm A–F`) is gated on verifying actual Casio CTK-6000 MIDI output before implementing any fallback.
3. **Persistence (`@serialize`) & Shared Memory:**
   - A dynamic shared audio pool within `maxmem=128000000` allocates memory only for non-empty `(Part, Track)` recordings.
   - `@serialize` persists all non-empty Parts' audio buffers, MIDI loops, waveform peaks, lengths, and Part metadata.
   - `Clear Part` clears only the active Part; `Clear All` clears all 6 Parts (with confirmation / `Shift+click`).
