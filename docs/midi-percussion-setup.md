# MIDI Percussion Setup Guide (Casio CTK-6000 + REAPER)

Play and loop quantized drum grooves from your Casio CTK-6000 into any Drum VSTi in REAPER without manually wiring MIDI sends or channels.

## 1. Import the Track Template

1. Copy [CTK6000_Looper_with_Drums.RTrackTemplate](file:///c:/Users/eljua/Documents/dev/ctk-6000-looper/templates/CTK6000_Looper_with_Drums.RTrackTemplate) into your REAPER `TrackTemplates` folder (`Options > Show REAPER resource path in explorer/finder... > TrackTemplates`).
2. In REAPER, right-click the empty track area and choose **Insert track from template > CTK6000_Looper_with_Drums**.
3. Two pre-wired tracks appear:
   - **CTK-6000 Looper** (24-channel track with `CTK6000_Looper.jsfx` loaded and Record Arm + Monitoring enabled).
   - **Drum VSTi (Ch 10)** (receives **MIDI Channel 10 only** from the looper, with audio send disabled).

## 2. Insert Your Drum VSTi

1. Click **FX** on the **Drum VSTi (Ch 10)** track.
2. Add any Drum VSTi (for example: MT Power DrumKit, Steven Slate Drums, EZdrummer, Addictive Drums, or ReaSamplOmatic5000).
3. Make sure your Casio CTK-6000 is selected as the MIDI input on the **CTK-6000 Looper** track.

## 3. Loop Quantized Drums from the Casio

1. Open the `CTK-6000 Looper` UI and pick a track (e.g., **Track 11 / Button K**).
2. Click its **`AUD`** pill to switch it to **`MID`** (purple).
3. Click the quantize pill next to it to choose your drum grid: **`1/16`**, **`1/8`**, **`1/8T`**, or **`Free`**.
4. Select that MIDI track (press **K** on the Casio or click the row):
   - Live notes you play on the Casio are automatically routed to **MIDI Channel 10** so you hear your Drum VSTi immediately.
   - Hold the sustain pedal (`CC 64`) to record, release to loop. Recorded hits snap to your chosen grid and appear as markers in the track lane.
   - Switching back to any **`AUD`** track automatically stops sending live notes to Channel 10 while your recorded drum loop keeps playing!
