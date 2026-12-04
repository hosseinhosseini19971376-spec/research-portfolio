# Ball-and-Plate Arduino Firmware

This folder contains the Arduino sketch for the two-degree-of-freedom ball-and-plate balancing robot.

## Hardware mapping

| Function | Arduino Mega 2560 pin |
|---|---|
| X-axis servo signal | D5 |
| Y-axis servo signal | D6 |
| Status output | D9 |
| Touchscreen YP | A0 |
| Touchscreen XM | A1 |
| Touchscreen YM | D3 |
| Touchscreen XP | D4 |

The sketch uses two MG946 servo motors and a four-wire resistive touchscreen. Confirm the actual wiring and touchscreen pin orientation against the physical assembly before powering the system.

## Required Arduino libraries

- PID_v1 (Brett Beauregard's Arduino PID Library)
- Adafruit TouchScreen
- Servo (Arduino Servo library)

## Controller configuration

- Board: Arduino Mega 2560
- Serial baud rate: 115200
- PID sample time: 50 ms
- X-axis gains: Kp=0.10, Ki=0.01, Kd=0.06
- Y-axis gains: Kp=0.30, Ki=0.08, Kd=0.13
- Neutral servo command: 95 degrees
- Servo output limits: 20–160 degrees
- Setpoints: X=175 mm, Y=144 mm

## Hardware setup

Before running the controller on the prototype:

1. Verify all signal and power connections.
2. Verify servo direction and touchscreen coordinate orientation.
3. Support the platform and remove the ball while checking servo travel.
4. Confirm that the mechanism cannot strike its mechanical limits.
5. Use an appropriate external servo supply with a common ground to the controller, as required by the actual hardware design.

The touch-contact heuristic treats a reading as valid when X is nonzero and Y is outside the raw-count exclusion band 740–751; it does not use a pressure threshold. The PID objects use DIRECT action on both axes. Verify the touchscreen coordinate orientation and each servo's direction with the mechanism unloaded before placing the ball.

The stability counter now advances only when the 50 ms PID sample is computed and resets whenever a valid sample leaves the target band. Reaching 125 consecutive in-band samples therefore represents approximately 6.25 seconds of sampled stability. No-contact intervals are counted at the same 50 ms rate: the firmware commands neutral servo angles after 75 intervals (3.75 seconds) and detaches the servos after 150 intervals (7.5 seconds). The monitoring loop validates contact before using coordinates; invalid samples keep the servos detached.

The sketch explicitly configures D9 as an output for the status signal.
