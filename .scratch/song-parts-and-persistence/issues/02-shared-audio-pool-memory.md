# 02: Shared Dynamic Audio Pool Within `maxmem=128000000`

Status: done

## Goal

Replace the fixed `13 * max_track_frames * 2` static audio allocation with a dynamic shared stereo pool inside `options:maxmem=128000000` so up to 6 Parts × 12 Tracks can coexist without exceeding JSFX memory limits.

## Requirements

- [x] Maintain an allocation table mapping `(part, track)` to `{ offset, len_frames }` inside `MEM_AUDIO_BUFFERS`.
- [x] Allocate stereo frames on demand when a `(part, track)` begins recording, sized to its target loop length.
- [x] Reclaim and compact/defragment pool space when clearing a Track, clearing a Part, or undoing a first-pass recording.
- [x] Guard against pool exhaustion gracefully (prevent out-of-bounds writes and surface a clear UI warning if memory is full).

## References

- [ADR-0001: Shared Audio Pool and Compact Serialization](../../../docs/adr/0001-shared-audio-pool-and-compact-serialization.md)

## Comments

- Implemented in `CTK6000_Looper.jsfx` (`MEM_POOL_BASE`, `TR_POOL_OFF`, `TR_POOL_CAP`, `pool_alloc`, `pool_free`, `pool_reset`, first-pass undo reclaim, and `MEMORY FULL!` UI indicator in `@gfx`) and verified in the EEL2 simulation harness.
