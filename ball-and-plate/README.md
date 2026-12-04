# Modeling and PID Control of a Two-Axis Ball-and-Plate System

## Project overview

A ball-and-plate mechanism uses a tilting platform to move a ball toward a desired planar position. Two servo motors tilt the plate about its X and Y axes, while a four-wire resistive touchscreen measures the ball's contact coordinates. An Arduino Mega 2560 reads the sensor and runs two independent PID loops to command the servos.

![Ball-and-plate prototype](assets/prototype.jpg)

## Mechanical arrangement

The prototype consists of a plate, a central pivot, two servo-driven tilt axes, and a resistive touchscreen. Tilting the plate changes the component of gravity acting along its surface and causes the ball to accelerate. The supplied mechanical schematic illustrates the platform and servo linkage.

![Plate, pivot and servo linkage](assets/mechanical-schematic.jpg)

A small-angle model around the horizontal operating position is a useful starting point for analysis. The repository currently provides the prototype image, mechanical schematic, and embedded controller; it does not include a complete executable plant model or a calibrated system-identification dataset.

## Feedback architecture

The firmware converts raw touchscreen readings into millimetre-scale X and Y coordinates. Each axis has its own PID controller and servo output.

| Parameter | X axis | Y axis |
|---|---:|---:|
| Setpoint | 175 mm | 144 mm |
| Proportional gain | 0.10 | 0.30 |
| Integral gain | 0.01 | 0.08 |
| Derivative gain | 0.06 | 0.13 |
| Servo signal pin | D5 | D6 |

Common controller settings:

- Arduino board: Mega 2560
- PID sample time: 50 ms
- Neutral servo command: 95°
- Servo command limits: 20° to 160°
- Serial baud rate: 115200

## Hardware and software

Required hardware:

- Arduino Mega 2560
- Two MG946 servo motors
- Four-wire resistive touchscreen
- Suitable external servo power supply with a common ground to the controller

Touchscreen pin mapping:

| Touchscreen signal | Arduino pin |
|---|---|
| YP | A0 |
| XM | A1 |
| YM | D3 |
| XP | D4 |

Required Arduino libraries:

- PID_v1
- Adafruit TouchScreen
- Servo

Open [the firmware sketch](firmware/ball_plate_pid_controller.ino) in the Arduino IDE, select the Mega 2560 board, install the libraries, verify the pin mapping, and upload the sketch. Follow the [firmware setup notes](firmware/README.md) before connecting the ball or allowing the servos to move through their full range.

## Firmware behavior

The sketch reads the touchscreen, converts the readings to position estimates, computes the two PID outputs, and commands the corresponding servos. It includes a target-band counter and a monitoring loop that re-enables regulation when the estimated ball position leaves the target region.

The current contact heuristic uses raw touchscreen coordinates: X must be nonzero and Y must lie outside the 740–751 exclusion band. It is not a pressure-based contact measurement. The stability counter advances only on 50 ms PID updates and resets on out-of-band or no-contact samples; 125 consecutive in-band samples correspond to approximately 6.25 seconds. During no-contact periods, the controller commands neutral servo angles after 3.75 seconds and detaches the servos after 7.5 seconds. The monitoring loop validates contact before using coordinates. Diagnostic serial output is emitted in the no-contact branch; continuous telemetry for every valid sample is not provided.

## Limitations and validation status

Touchscreen orientation, coordinate scaling, contact detection, servo direction, mechanical travel, and power integrity must be calibrated on the actual prototype. The controller gains and setpoints are configuration values, not evidence of a quantified settling time or positioning accuracy. No physical performance log or independently verified closed-loop test result is included in this repository.
