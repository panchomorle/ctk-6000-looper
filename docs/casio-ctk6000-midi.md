# Casio CTK-6000 MIDI Implementation & Hardware Notes

Reference for agents working on `CTK6000_Looper.jsfx`. Captures verified hardware behavior, official Casio CTK-6000 / WK-6500 MIDI documentation facts, parser design constraints, and open Stage 2 items.

## 1. Button Architecture (`A`–`L` Category Selectors)

The 12 physical buttons `A`–`L` on the Casio CTK-6000 are **Tone Category buttons**, not fixed MIDI buttons. Pressing a button jumps to that category's active tone; turning the **Data Wheel** (or pressing `[-]`/`[+]`) scrolls tones inside the category and changes **both `CC 0` (Bank MSB) and `Program Change` (PC)**.

### Verified Default Channel 1 Signatures

| Button | Category | Default `CC 0` (MSB) | `CC 32` (LSB) | Default `PC` | Default Track |
| :--- | :--- | :---: | :---: | :---: | :---: |
| `A` | Piano | `2` | `0` | `0` | Track 1 |
| `B` | E.Piano | `2` | `0` | `4` | Track 2 |
| `C` | Organ | `2` | `0` | `16` | Track 3 |
| `D` | Guitar | `2` | `0` | `24` | Track 4 |
| `E` | Bass | `2` | `0` | `32` | Track 5 |
| `F` | Strings | `2` | `0` | `48` | Track 6 |
| `G` | Brass | `3` | `0` | `56` | Track 7 |
| `H` | Reed / Pipe | `1` | `0` | `65` | Track 8 |
| `I` | Synth | `2` | `0` | `80` | Track 9 |
| `J` | Ethnic / Various | `16` | `0` | `110` | Track 10 |
| `K` | GM / Drums | `0` | `0` | `0` | Track 11 |
| `L` | User Tones | `100` | `0` | `0` | Track 12 |

### Verified Wheel / Sub-Bank Variations (Official Tone List & Live Logs)

- **Live hardware trace from Button `B` + 1 dial step:** `B0 00 01` (`CC 0 = 1`), `B0 20 00` (`CC 32 = 0`), `C0 05 00` (`PC = 5`). Both `MSB` and `PC` changed.
- **Piano (`01`) examples:** `001 Stage Piano` (`MSB 1, PC 0`), `002 Grand Piano` (`MSB 3, PC 0`), `003 Bright Piano` (`MSB 1, PC 1`), `004 Mellow Piano` (`MSB 2, PC 0`).
- **E.Piano (`02`) examples:** `029 Galaxia EP` (`MSB 32, PC 5`), `030 Dynamic EP` (`MSB 32, PC 4`), `032 Elec.Piano 1` (`MSB 1, PC 4`), `038 Amp 60's E.Piano` (`MSB 35, PC 4`).
- **GM (`K`):** `MSB = 0, LSB = 0, PC = 0..127`.
- **Drum Sets (`K`):** `MSB = 120` (e.g., `782 Drum Machine Set 1` `PC 25`, `785 Jazz Set` `PC 32`, `786 Brush Set` `PC 40`, `787 Orchestra Set` `PC 48`).
- **User Tones (`L`):** `MSB = 100, PC = 0..99` (`LSB = 99` also appears in Casio tone-editor bank docs).
- **Drawbar Organ (`C`):** `MSB = 0, LSB = 96, PC = 0+` in Casio MIDI implementation.

### Critical Bank/PC Collision Rules

- **Never ignore `MSB` / `LSB`:** Buttons `A` (`MSB 2`), `K` (`MSB 0`), and `L` (`MSB 100`) all default to `PC = 0`, and `GM` (`MSB 0, LSB 0`) spans all `PC 0..127`.
- **Parser order in `match_casio_sig(msb, lsb, pc)`:**
  1. Check custom learned exact signatures (`MEM_CASIO_SIGS`) first.
  2. Classify special banks: `msb == 100 || lsb == 99` -> `L`; `msb == 0 && lsb == 96` -> `C`; `msb == 0 || msb == 120` -> `K`.
  3. For all other AHL internal banks (`msb != 0, 100, 120`), classify by `PC` range (`0..3 -> A`, `4..7 -> B`, `8..15 -> J`, `16..23 -> C`, `24..31 -> D`, `32..39 -> E`, `40..55 -> F`, `56..63 -> G`, `64..79 -> H`, `80..103 -> I`, `104..127 -> J`).
  - *Note:* Exact `PC` boundaries for edge sub-categories (`8..15` chromatic percussion, `6..7` harpsichord/clavi) are GM-derived heuristics; verify against hardware if a tone lands in an unexpected category and override via Learn.

## 1b. Rhythm Category Selectors (`A`–`F`) — Verified Live Hardware Log

Contrary to Casio's generic MIDI Implementation summary, pressing the 6 physical **Rhythm Category (`A`–`F`)** buttons on the CTK-6000 **does** emit a multi-message MIDI burst on **both Channel 1 (`0xB0`/`0xC0`) and Channel 4 (`0xB3`/`0xC3`)**, including an NRPN sequence (`CC 99=2, CC 98=1, CC 6=0, CC 38=0, CC 101=127, CC 100=127`) and optional `CC 91`/`CC 93` (plus Reverb/Effect SysEx `F0 7F 7F 04 05 ... F7` on some rhythms).

### Verified Default Rhythm `A`–`F` Signatures (Ch 1 & Ch 4)

| Rhythm Button | `CC 0` (MSB) | `CC 32` (LSB) | `PC` | Channels | Extra |
| :--- | :---: | :---: | :---: | :---: | :--- |
| `A` | `8` | `0` | `4` | Ch 1 & Ch 4 | `CC 91=16, CC 93=16` |
| `B` | `2` | `0` | `66` | Ch 1 & Ch 4 | `CC 91=32, CC 93=0` |
| `C` | `10` | `0` | `0` | Ch 1 & Ch 4 | — |
| `D` | `2` | `0` | `73` | Ch 1 & Ch 4 | — |
| `E` | `2` | `0` | `4` | Ch 1 & Ch 4 | `CC 91=16, CC 93=8` + SysEx |
| `F` | `2` | `0` | `0` | Ch 1 & Ch 4 | `CC 91=20, CC 93=0` + SysEx |

### Critical Collision & Disambiguation Rule

- **Ch 1 Collision:** Rhythm `E` (`MSB 2, PC 4`) and Rhythm `F` (`MSB 2, PC 0`) emit the **exact same Channel 1 `(MSB, LSB, PC)`** as Tone `B` (E.Piano) and Tone `A` (Piano).
- **Channel 4 Discriminator:** Tone Category buttons (`A`–`L`) emit on Channel 1 (plus Ch 2/3 when Layer/Split are active), **never Channel 4**. Rhythm Category buttons (`A`–`F`) always emit the mirrored `(MSB, LSB, PC)` + NRPN burst on **Channel 4 (`B3`/`C3`)**.
- **Parser invariant:** Defer or correlate Channel 1 `PC` handling with Channel 4 `B3`/`C3` (within the same `@block` / short burst window) so Rhythm `E`/`F` (or scrolling the Data Wheel in Rhythm mode) triggers Part `E`/`F` without falsely selecting/toggling Track `A`–`L`. Support Learn overrides for Rhythm `A`–`F` (`MEM_RHYTHM_SIGS`, keyed on Ch 4 `(MSB, LSB, PC)` and persisted in `@serialize`) because changing a rhythm with the Data Wheel changes its One Touch Preset `(MSB, LSB, PC)` arbitrarily across tone categories; ignore unrecognized Ch 4 signatures while scrolling.
- **No repeat / double-tap MIDI:** Unlike Tone `A`–`L` buttons, pressing the currently selected Rhythm `A`–`F` button a second time emits **no MIDI messages**. Rhythm `A`–`F` hardware buttons are strictly one-shot Part switches (no toggle or double-tap action).

## 2. Multi-Channel Modifiers & Burst Behavior

- **Keyboard Parts:** `Upper 1` sends on `KeyboardCh` (default Channel 1); `LAYER` (`Upper 2`) sends on **Channel 2**; `SPLIT` (`Lower`) sends on **Channel 3**.
  - **Parser invariant:** Track `CC 0` and `CC 32` **per channel** (`MEM_CHAN_CC0`, `MEM_CHAN_CC32`) so Channel 2/3 bursts never overwrite Channel 1 bank state.
- **Dial Mute Guard (`MEM_BTN_LAST_SIG`):** Turning the data wheel sends a new `(MSB, LSB, PC)` inside the already-selected category. Only toggle `ON/OFF` when `prev_sig == sig` (exact repeat from pressing the physical button again) or `prev_sig == -1`; when `prev_sig != sig`, update `MEM_BTN_LAST_SIG` without muting.
- **Registration Memory (32 setups, 4 x 8 banks):** Does not emit a single registration PC; recalls panel state and can trigger multi-channel CC/PC bursts.
- **Sound Generator Groups:** Internal engine splits into Group A and Group B (16 parts each); external MIDI channel messages control Group B, while `Accomp MIDI Out` (if enabled) outputs accompaniment parts (`A09`–`A16`).

## 3. Sustain Pedal (`CC 64`) & Patch Swallow Filter

- **4-Channel Sustain Burst:** Pressing the sustain pedal sends four simultaneous `CC 64` events on **Channels 1–4** (`B0 40 7F` .. `B3 40 7F`); releasing sends four `00` events (`B0 40 00` .. `B3 40 00`).
  - **Parser invariant:** Edge-detect `pedal_down` (`0 -> 1` on `val >= 64`, `1 -> 0` on `val < 64`) so one physical press/release triggers exactly one looper event.
  - In `LOOPER` mode (`p_pedal_mode == 0`), swallow all `CC 64` across all channels; in `SUSTAIN PASS-THROUGH` (`p_pedal_mode == 1`), forward intact.
- **Swallow Filter (all channels):** Drop `Program Change (0xC0)` and `CC 0, 32, 99, 98, 6, 38, 101, 100, 91, 93` so Casio patch/NRPN/reverb/chorus bursts do not alter downstream VSTis. Forward notes (`0x80`/`0x90`), Pitch Bend, and Mod Wheel untouched.

## 4. Stage 2 UI & Thread-Safety Invariants

- **Cross-thread isolation (`@sample`/`@block` vs `@gfx`):** EEL2 shares all non-`local()` globals across audio and GUI threads. All `@gfx` variables must use the `ui_*` prefix (including `ui_t`, `ui_st`, `ui_pos_snap`), and destructive buffer actions (`UNDO`, `CLEAR TRACK`, `CLEAR ALL`) dispatch via `pending_ui_cmd` to execute on the audio thread in `@sample`. Sharing `t` between `@sample` and `@gfx` caused tracks to disappear or render in wrong rows mid-frame.
- **Flicker-free rendering:** `@gfx` uses `gfx_clear = -1`, cached font slots `1..8`, offscreen buffer `0` (`gfx_dest = 0` + `gfx_setimgdim(0, gfx_w, gfx_h)`), and an atomic `gfx_blit(0, 1.0, 0.0)` onto `gfx_dest = -1`.
- **Stage 2 DAW UI:** Includes timeline bar ruler, per-track bar/beat grid, `MEM_WAVEFORM_PEAKS` mirrored waveform rendering, synchronized playhead across active and muted (`gfx_a = 0.25`) clips, double-click slider reset, and interactive `A`–`L` Learn mode (`Esc` / right-click cancel).
