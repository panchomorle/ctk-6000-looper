# 02: Built-in Audible Metronome with Volume Control

**What to build:** Add an internal audio metronome synthesized directly inside the plugin's audio engine so the user can rehearse and record loops in time without needing an external REAPER click track. Beat 1 of each bar produces a distinct accented click, remaining beats produce a softer pulse, and the user can toggle the metronome ON/OFF and regulate its output volume independently from loop playback.

**Blocked by:** None (can start immediately)

**Status:** done

- [x] The metronome synthesizes a click in real time on every beat boundary with zero external audio files or extra latency, clearly accenting beat 1 relative to beats 2..N of the active time signature.
- [x] A dedicated ON/OFF toggle enables or mutes the metronome click without affecting recorded loop audio.
- [x] A dedicated volume control regulates metronome loudness from silent (0%) up to audible monitoring levels, persisted across project save/reload.
- [x] The click stays sample-accurate with the active bar/beat clock (whether synchronized to REAPER or running on the plugin's internal clock).
