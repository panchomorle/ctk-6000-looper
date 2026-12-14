# Auto-Arm REAPER Source Tracks Setup Guide

Automatically arm the REAPER source track (Guitar, Mic, Synth, etc.) feeding the currently selected looper track's input channel pair.

## How It Works

- `CTK6000_Looper.jsfx` publishes the active track index (`0..11`), its input mode (`Bus 1/2` vs `In X/Y`), and the `AutoArm` toggle to REAPER's `gmem` namespace `CTK6000_Looper`.
- The lightweight companion ReaScript [CTK6000_AutoArm_Sync.lua](file:///c:/Users/eljua/Documents/dev/ctk-6000-looper/scripts/CTK6000_AutoArm_Sync.lua) watches `gmem` and updates `I_RECARM` **only** on tracks that have an audio send targeting the Looper track:
  - **Dedicated pair (`In 3/4`..`In 23/24`)**: arms tracks sending to that exact stereo pair (`I_DSTCHAN == track_index * 2`) and unarms tracks sending to other looper input pairs.
  - **Shared (`Bus 1/2`)**: arms tracks sending to channels `1/2` (`I_DSTCHAN == 0`) and unarms dedicated-pair sends (`I_DSTCHAN > 0`).
  - **Unrelated tracks**: never touched.
  - **Toggle OFF (`AutoArm: OFF`)**: stops modifying any track arm states immediately.

## Setup in REAPER

1. Open **Actions > Show action list...** in REAPER.
2. Click **New action... > Load ReaScript...** and select [CTK6000_AutoArm_Sync.lua](file:///c:/Users/eljua/Documents/dev/ctk-6000-looper/scripts/CTK6000_AutoArm_Sync.lua).
3. Run the action once (it runs silently in the background via `reaper.defer`).
4. In `CTK-6000 Looper`, click **`AutoArm: OFF`** to switch it to **`AutoArm: ON`**.
