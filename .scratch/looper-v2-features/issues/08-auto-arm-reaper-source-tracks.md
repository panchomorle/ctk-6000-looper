# 08: Auto-Arm REAPER Source Tracks Based on Selected Looper Channel (JSFX + ReaScript)

**What to build:** Automatically set Record Arm (`I_RECARM`) in REAPER on the source track(s) sending audio to the currently selected looper track's input channel pair (for example, selecting Track C configured on `In 5/6` automatically arms the REAPER guitar track sending to channels `5/6` of the looper track and unarms source tracks for other dedicated channel pairs). Because REAPER JSFX plugins cannot read project sends or modify Record Arm on other REAPER tracks, this feature is delivered as a shared `gmem` state bridge in the JSFX paired with a lightweight background companion ReaScript (Lua) with an explicit opt-in toggle.

**Blocked by:** None (can start immediately once companion ReaScript approach is approved)

**Status:** done

- [x] The JSFX plugin publishes the currently selected track's active input channel pair (and whether auto-arm sync is enabled) into a named `gmem` namespace without impacting audio-thread performance.
- [x] A lightweight deferred companion ReaScript locates the track hosting the looper, inspects tracks that send to it, and sets Record Arm (`I_RECARM = 1`) only on source tracks whose send destination channel matches the selected looper track's input pair, unarming other looper-feeding tracks.
- [x] Unrelated REAPER tracks that do not send to the looper track are never modified by the auto-arm script.
- [x] Behavior for shared `Bus 1/2` tracks vs dedicated `In 3/4..23/24` pairs is clearly handled and documented, and disabling the auto-arm toggle stops touching track arm states immediately.
