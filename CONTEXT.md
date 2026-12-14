# CTK-6000 Looper

A 12-track stereo REAPER JSFX live looper controlled by a Casio CTK-6000 keyboard and `CC 64` sustain pedal.

## Language

**Track**:
One of 12 persistent stereo/MIDI channel strips (mapped to Casio `A`–`L`) that retain their routing, name, color, volume, and mute state across all Parts.
_Avoid_: Channel, stem

**Part**:
One of up to 6 song sections (e.g., Verse, Chorus, Bridge) that hold independent audio/MIDI recordings across the 12 Tracks, along with their own master bar count, tempo, and time signature.
_Avoid_: Loop, bank, pattern

**Bar Count**:
The number of musical bars in a Part's master timeline or in an individual Track's local loop length within a Part.
_Avoid_: Measure length, loop size
