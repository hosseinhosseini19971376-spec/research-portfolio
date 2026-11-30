# Two-Axis Ball-and-Plate Position Control Using PID

The goal is to hold a rolling ball at a chosen spot on a plate. A resistive touchscreen measures how far the ball has moved from the target in each direction. An Arduino Mega 2560 uses those two errors to command two servos, tilting the plate around its central pivot to steer the ball back.

![Ball-and-plate prototype](assets/prototype.jpg)

## Mechanical model

Tilting the plate accelerates the ball along its surface. Linearizing the Euler–Lagrange equations near the horizontal position gives a local model for each axis. This approximation is most useful for small tilts near the operating point.

![Plate, pivot and servo linkage for one axis](assets/mechanical-schematic.jpg)

## Feedback controller

The Arduino scales the touchscreen readings into millimetres. Every 50 ms, each proportional–integral–derivative (PID) loop compares its measured coordinate with its setpoint and adjusts the corresponding servo angle. Both servos use a neutral command of 95° and a command range of 20° to 160°.

| Axis | Setpoint | Proportional gain | Integral gain | Derivative gain | Servo pin |
| --- | ---: | ---: | ---: | ---: | --- |
| X | 175 mm | 0.10 | 0.01 | 0.06 | D5 |
| Y | 144 mm | 0.30 | 0.08 | 0.13 | D6 |

The sketch streams the measured position and target over serial at 115200 baud. The embedded implementation uses Arduino C++. MATLAB and Simulink support plant modelling and parameter estimation.

[Controller sketch](firmware/ball_plate_pid_controller.ino) · [Wiring and firmware setup](firmware/README.md)
