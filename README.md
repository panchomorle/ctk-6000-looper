# Casio CTK-6000 12-Track Live Looper for REAPER

<p align="center">
  <img src="docs/assets/reaper-logo.jpg" alt="REAPER DAW Logo" height="140" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="docs/assets/ctk-6000.jpg" alt="Casio CTK-6000 Keyboard" height="140" />
</p>

<p align="center">
  <strong>A 12-track stereo & MIDI REAPER JSFX (EEL2) live looper controlled directly from a Casio CTK-6000 keyboard and sustain pedal.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/REAPER-JSFX%20%2F%20EEL2-4b8bbe?style=for-the-badge" alt="REAPER JSFX" />
  <img src="https://img.shields.io/badge/Casio-CTK--6000-1f2937?style=for-the-badge" alt="Casio CTK-6000" />
  <img src="https://img.shields.io/badge/Tracks-12%20Stereo%20%2F%20MIDI-10b981?style=for-the-badge" alt="12 Tracks" />
  <img src="https://img.shields.io/badge/Song%20Parts-6%20(A--F)-8b5cf6?style=for-the-badge" alt="6 Song Parts" />
</p>

---

## Overview

**CTK-6000 Looper** turns your **Casio CTK-6000** and standard **`CC 64` sustain pedal** into a hands-free 12-track live looping workstation inside **REAPER**.

Instead of fighting generic MIDI mappings or mouse-clicking during a performance, you use the keyboard's physical **Tone Category buttons (`A`–`L`)** to select and mute/unmute 12 persistent tracks, the **Rhythm Category buttons (`A`–`F`)** to switch between 6 independent Song Parts (Verse, Chorus, Bridge, etc.), and your **sustain pedal** to record, overdub, replace, and loop in real time.

---

## Key Features

- **12 Persistent Tracks (`A`–`L`)** — Map directly to the CTK-6000's Tone Category buttons. Each track retains its routing (`Bus 1/2` shared or dedicated `In 3/4`–`In 23/24` stereo pair), volume, and mute state across all Parts.
- **6 Independent Song Parts (`A`–`F`)** — Switch sections (Verse, Chorus, Bridge, etc.) using the CTK-6000's Rhythm Category buttons with de-clicked crossfaded transitions and per-Part bar counts, tempo, and time signatures.
- **Hands-Free Sustain Pedal Transport (`CC 64`)** — Edge-detected across the Casio's 4-channel sustain burst. Switch between **Looper** mode and **Sustain Pass-Through** anytime.
- **5-Level Quantization Grid** — `Immediate`, `Bar`, `1/2 Bar`, `Beat`, and `1/2 Beat` with clear `ARMED` visual feedback before boundaries hit.
- **Overdub, Replace & Undo** — Layer seamlessly with adjustable Overdub Feedback, punch in cleanly with **Replace** mode, or undo the last layer.
- **Dual Clock & Built-In Metronome** — Sync to REAPER's DAW transport (`Sync DAW`) or run standalone (`Internal` BPM & time signature) with a built-in metronome.
- **Channel 10 MIDI Percussion Looping** — Flip any track from `AUD` to `MID` to record and quantize drum grooves (`1/16`, `1/8`, `1/8T`, or `Free`) straight into any Drum VSTi.
- **Auto-Arm Source Tracks** — Optional companion Lua script (`CTK6000_AutoArm_Sync.lua`) automatically arms the REAPER source track feeding your currently selected looper track.
- **Flicker-Free DAW UI** — Double-buffered `@gfx` interface featuring a timeline bar ruler, per-track bar/beat grid, mirrored waveform peaks, playhead, and interactive `A`–`L` / Rhythm `A`–`F` Learn mode.
- **Casio-Safe MIDI Engine** — Properly isolates per-channel `CC 0`/`CC 32` bank messages, guards against data-wheel dial mutes, and swallows Casio NRPN/PC/reverb bursts so downstream VSTis never change patches unexpectedly.

---

## Hardware Controls

### Tone Category Buttons (`A`–`L`) → Tracks 1–12

Pressing a button selects that track; pressing the same button again toggles Track **ON / OFF** (mute/unmute).

| Button | Casio Category | Looper Track | Default Input |
| :---: | :--- | :---: | :--- |
| **`A`** | Piano | Track 1 | Bus 1/2 (or In 1/2) |
| **`B`** | E.Piano | Track 2 | Bus 1/2 (or In 3/4) |
| **`C`** | Organ | Track 3 | Bus 1/2 (or In 5/6) |
| **`D`** | Guitar | Track 4 | Bus 1/2 (or In 7/8) |
| **`E`** | Bass | Track 5 | Bus 1/2 (or In 9/10) |
| **`F`** | Strings | Track 6 | Bus 1/2 (or In 11/12) |
| **`G`** | Brass | Track 7 | Bus 1/2 (or In 13/14) |
| **`H`** | Reed / Pipe | Track 8 | Bus 1/2 (or In 15/16) |
| **`I`** | Synth | Track 9 | Bus 1/2 (or In 17/18) |
| **`J`** | Ethnic / Various | Track 10 | Bus 1/2 (or In 19/20) |
| **`K`** | GM / Drums | Track 11 | Bus 1/2 (or In 21/22) |
| **`L`** | User Tones | Track 12 | Bus 1/2 (or In 23/24) |

> **Tip:** If you use custom tones or want to remap any button, use the built-in **Learn** mode in the plugin UI (press `Esc` or right-click to cancel).

### Rhythm Category Buttons (`A`–`F`) → Song Parts 1–6

Pressing Rhythm **`A`** through **`F`** switches the active Song Part (1–6), disambiguated cleanly from Tone buttons via Channel 4 hardware signatures.

### Sustain Pedal (`CC 64`)

- **On an empty track:** Hold pedal to record, release to set the loop length and start playback.
- **On a playing track:** Hold pedal to **Overdub** (or **Replace** when Layer Mode is set to `REPLACE`), release to return to playback.

---

## Installation Guide

### Prerequisites

- **REAPER** (Windows, macOS, or Linux)
- **Casio CTK-6000** connected via USB-MIDI
- A standard **Sustain Pedal** plugged into the CTK-6000

---

### Step 1: Install the JSFX Plugin

1. Locate your REAPER resource folder:
   Open REAPER → **Options** → **Show REAPER resource path in explorer/finder...**
2. Open the **`Effects`** folder inside that resource path (create a subfolder like `Effects/CTK6000_Looper/` if you prefer).
3. Copy **`CTK6000_Looper.jsfx`** into the `Effects` folder.
4. In REAPER, open the FX browser (`Shift+F`) and press `F5` (or restart REAPER) to scan for **`Casio CTK-6000 12-Track Live Looper`**.

---

### Step 2: Load the Track Template (Recommended)

The easiest way to wire up both audio looping and Channel 10 MIDI drum looping is with the included track template:

1. Copy **`templates/CTK6000_Looper_with_Drums.RTrackTemplate`** into your REAPER **`TrackTemplates`** folder (inside the resource path from Step 1).
2. In REAPER, right-click an empty area in the Track Control Panel and select:
   **Insert track from template → `CTK6000_Looper_with_Drums`**
3. Two pre-wired tracks are created:
   - **`CTK-6000 Looper`** — 24-channel track with `CTK6000_Looper.jsfx` loaded, Record Arm enabled, and Input Monitoring enabled.
   - **`Drum VSTi (Ch 10)`** — Receives MIDI Channel 10 only from the looper. Add your favorite Drum VSTi (e.g., MT Power DrumKit, Steven Slate Drums, EZdrummer, ReaSamplOmatic5000) to its FX chain.

---

### Step 3: Connect Your Casio CTK-6000

1. In REAPER **Preferences → Audio → MIDI Devices**, enable your **Casio USB-MIDI** device for input.
2. On the **`CTK-6000 Looper`** track, set the **MIDI Input** to your Casio CTK-6000 (All Channels).
3. Ensure **`Pedal Mode`** (Slider 1) is set to **`LOOPER`** when performing loops, or **`SUSTAIN PASS-THROUGH`** if you want normal piano sustain for a VSTi.
4. Route any external audio tracks (guitar, mic, keyboard audio out, or virtual instruments) into the looper's `Bus 1/2` or dedicated pairs `In 3/4`–`In 23/24`.

---

### Step 4: Optional — Enable Auto-Arm Source Tracks

Automatically arm whichever REAPER source track feeds the currently selected looper track:

1. In REAPER, open **Actions → Show action list...**
2. Click **New action... → Load ReaScript...** and select **`scripts/CTK6000_AutoArm_Sync.lua`**.
3. Run the action once (it runs silently in the background via `reaper.defer`).
4. In the `CTK-6000 Looper` UI, click **`AutoArm: OFF`** to switch it to **`AutoArm: ON`**.

---

## Documentation & Project Structure

| File | Description |
| :--- | :--- |
| [`CTK6000_Looper.jsfx`](CTK6000_Looper.jsfx) | Main 24-in / 2-out REAPER JSFX looper plugin |
| [`templates/CTK6000_Looper_with_Drums.RTrackTemplate`](templates/CTK6000_Looper_with_Drums.RTrackTemplate) | Pre-wired Looper + Drum VSTi REAPER track template |
| [`scripts/CTK6000_AutoArm_Sync.lua`](scripts/CTK6000_AutoArm_Sync.lua) | Background ReaScript for automatic source-track arming |
| [`docs/midi-percussion-setup.md`](docs/midi-percussion-setup.md) | Guide for quantized Channel 10 MIDI drum looping |
| [`docs/auto-arm-setup.md`](docs/auto-arm-setup.md) | Detailed setup for `CTK6000_AutoArm_Sync.lua` |
| [`docs/casio-ctk6000-midi.md`](docs/casio-ctk6000-midi.md) | Casio CTK-6000 MIDI hardware spec & parser notes |
| [`CONTEXT.md`](CONTEXT.md) | Core domain glossary (Track, Part, Bar Count) |
