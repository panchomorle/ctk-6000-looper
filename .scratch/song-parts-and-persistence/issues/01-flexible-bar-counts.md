# 01: Flexible Bar Counts (`1`–`32`) and `Follow Part`

Status: done

## Goal

Replace the fixed power-of-two bar cycle (`1|2|4|8|16`) with flexible bar counts from `1` to `32` for both the Part master timeline and individual Tracks.

## Requirements

- [x] Part master Bar Count supports `1`–`32` bars via `[-]` `[N]` `[+]` stepper controls and quick presets (`2, 4, 6, 8, 16`) via right-click / modifier.
- [x] Track `TR_BARS` supports `0` (`Follow Part`, default) or custom `1`–`32` bars via `[-]` `[N]` `[+]` stepper controls and quick presets.
- [x] Timeline ruler and per-track bar/beat grids dynamically reflect arbitrary bar counts (e.g., `2`, `6`, `8`, `12`).
- [x] Effective track loop length resolves to `Part.bars` when `TR_BARS == 0`, or `TR_BARS` when overridden.

## Comments

- Implemented in `CTK6000_Looper.jsfx` (`PM_BARS`, `TR_BARS == 0`, `tr_eff_bars()`, `next_bar_preset()`, stepper controls in `@gfx`, dynamic ruler & beat/bar grids) and verified in the EEL2 AST + simulation harness.
