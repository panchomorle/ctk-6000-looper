# AGENTS.md

12-track stereo REAPER JSFX (`EEL2`) live looper controlled by a Casio CTK-6000 keyboard and `CC 64` sustain pedal.

## Repository Files

- `CTK6000_Looper.jsfx` — Main JSFX plugin (`24-in / 2-out`, `@init` linear memory layout, `@block` Casio MIDI parser/filter, `@sample` audio engine, `@gfx` UI, `@serialize` config persistence).
- `docs/casio-ctk6000-midi.md` — **Casio CTK-6000 MIDI & Stage 2 reference.** Read before modifying MIDI parsing (`match_casio_sig`, `CC 0`/`CC 32`, `CC 64` bursts, Layer/Split channels, dial guard), adding Learn overrides, or implementing the Stage 2 `@gfx` flicker fix and DAW UI.

## Agent skills

### Issue tracker

Local markdown files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default triage labels (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`). See `docs/agents/triage-labels.md`.

### Domain docs

Single-context (`CONTEXT.md` + `docs/adr/` at the repo root). See `docs/agents/domain.md`.
