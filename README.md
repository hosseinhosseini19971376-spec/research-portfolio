# Research Portfolio

Selected engineering projects in robotics, control systems, embedded implementation, and cyber-physical systems. Each project is presented through its engineering problem, mathematical model, methodology, implementation, available evidence, and practical limitations.

## Project index

| # | Project | Main focus | Implementation |
|---:|---|---|---|
| 1 | [Dynamic Modeling and Hardware-in-the-Loop Control of a Deaerator](03-deaerator-hil/README.md) | Thermodynamic process simulation, level and pressure regulation, embedded HIL | Python, STM32, Embedded C |
| 2 | [Adaptive and Resilient Control of Robot Manipulators](adaptive-resilient-robot-control/README.md) | Gravity compensation, communication-loss recovery, nonlinear MPC | MATLAB, Simulink |
| 3 | [Kinematic and Dynamic Modeling of the FANUC S-420i](advanced-robotics-fanuc-s420i/README.md) | Forward/inverse kinematics, Jacobians, singularities, symbolic dynamics | MATLAB, Robotics Toolbox |
| 4 | [Modeling and PID Control of a Two-Axis Ball-and-Plate System](ball-and-plate/README.md) | Touchscreen feedback and two-axis servo control | Arduino Mega, C++, PID |
| 5 | [Optimal Control of Delayed Teleoperation and Tracking Systems](optimal-control-exercises/README.md) | Dynamic programming, Riccati LQR, LQT, Pontryagin constraints | MATLAB, Simulink |
| 6 | [Resilient Consensus Control Under DoS Communication Attacks](resilient-control/README.md) | Multi-agent consensus and observer resilience | MATLAB, Simulink |
| 7 | [Resilient Model Predictive Control of Cyber-Physical Systems](resilient-mpc-dos/README.md) | Observer-based prediction, MPC, LQR, Laguerre control | MATLAB, Simulink |

## Technical areas

- **Control engineering:** PID, PI, LQR, LQT, MPC, nonlinear MPC, adaptive and observer-based control.
- **Robotics:** Denavit–Hartenberg modeling, forward and inverse kinematics, Jacobian analysis, singularity screening, and robot dynamics.
- **Cyber-physical systems:** networked control, communication outages, denial-of-service scenarios, state estimation, and multi-agent coordination.
- **Embedded systems:** STM32 firmware, Arduino control, serial communication, and hardware-in-the-loop experiments.
- **Modeling and simulation:** thermodynamic process models, state-space systems, MATLAB/Simulink models, and numerical optimization.

## How to review a project

Start with the project README for the problem statement, model, method, implementation map, and limitations. Use the linked source files and figures for technical detail. Each project identifies the software or hardware prerequisites needed to reproduce its work.

## Reproducibility and evidence

The repository contains a mixture of executable source code, MATLAB/Simulink models, embedded firmware, figures, and simulation packages. These artifacts do not all have the same level of reproducibility: some models require MATLAB toolboxes or workspace input signals that are not bundled. The project documentation states those requirements explicitly.

No numerical performance claim should be treated as independently verified unless the corresponding data, model, and execution procedure are available. Where hardware testing, parameter identification, or physical validation is not included, that limitation is stated rather than inferred away.
