# Armed Record Transfers Across Quantized Part Switch

When a performer presses the sustain pedal during the final bar of Part A (arming quantized recording) and then triggers a switch to Part B before the quantization boundary arrives, the Part switch executes **first** at the boundary and the armed recording immediately begins on **Bar 1, Beat 1 of Part B**.

## Consequences

- Prevents writing a single-block or partial-bar recording onto the outgoing Part A before switching.
- Preserves seamless live-looping transitions into empty or new song sections without requiring a second pedal press after the boundary.
- Requires `@sample` boundary handling to evaluate `pending_part_switch` prior to `pending_rec_arm`.
