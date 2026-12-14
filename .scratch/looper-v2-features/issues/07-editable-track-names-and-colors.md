# 07: Editable Track Names and Custom Colors

**What to build:** Allow the user to customize each of the 12 tracks' display names (e.g., "Piano", "Drums", "Bass", "Guitar") and assign custom accent colors from a curated palette directly in the plugin UI, with changes persisted across REAPER project saves so live setups remain easy to scan at a glance.

**Blocked by:** None (can start immediately)

**Status:** done

- [x] Each track's label can be edited inline from the plugin UI (with Enter/click-away to confirm and Esc to cancel) and defaults cleanly to `Track 01`..`Track 12` when cleared/empty.
- [x] While inline text editing is active, keyboard input goes to the track name field without triggering unintended shortcuts; Learn mode (`Esc`) and text editing do not conflict.
- [x] Each track supports picking an accent color from a curated high-contrast palette that updates the track badge, waveform/clip tint, and selection highlight cleanly.
- [x] Custom track names and colors persist across REAPER project save/reload.
