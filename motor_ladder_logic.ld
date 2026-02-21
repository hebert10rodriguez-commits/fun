# Motor Start/Stop Ladder Logic Program

This ladder logic uses a **seal-in (latching) circuit** to start and stop a motor.

## I/O Assignment
- `I0.0` = START pushbutton (Normally Open)
- `I0.1` = STOP pushbutton (Normally Closed wiring; represented as NC instruction)
- `Q0.0` = MOTOR contactor coil

## Rung 1: Motor control with latch

```text
|----[/ I0.1 STOP ]----+----[ I0.0 START ]----------( Q0.0 MOTOR )----|
|                      |
|                      +----[ Q0.0 SEAL-IN ]--------|
```

### How it works
1. **Press START (`I0.0`)**: if STOP is healthy/closed, `Q0.0` energizes and motor starts.
2. **Seal-in branch**: auxiliary `Q0.0` contact keeps the rung true after START is released.
3. **Press STOP (`I0.1`)**: NC stop instruction opens the rung, `Q0.0` de-energizes, motor stops.

## Optional safety additions (recommended)
- Overload relay NC contact in series with STOP.
- Emergency stop circuit hardwired to safety relay.
- Motor feedback/auxiliary status input for diagnostics.
