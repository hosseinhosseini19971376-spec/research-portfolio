# Adaptive & Resilient Control of Robotic Manipulators

This folder contains the MATLAB source code, Simulink models, and animated previews for the supplied robotics project. **The original Word report is intentionally not included in this repository.** Its technical content was used only to prepare this documentation.

## Project overview

The project has two main parts:

1. **Adaptive gravity-compensated control of an n-link manipulator.** The report develops an adaptive controller that updates uncertain gravity parameters online using output error, combines the estimate with PD feedback, discusses output-feedback design to avoid direct velocity measurement and repeated differentiation, and considers trajectory tracking. Stability is analyzed using Lyapunov functions.
2. **Leader–follower control under communication denial-of-service (DoS) attacks.** The report models teleoperation between leader and follower robots and compares direct communication, zero-order hold, low-pass-filtered hold, and first- and second-order prediction during communication loss.

## Animated simulation previews

### Master–slave / leader–follower motion

![Master–slave simulation preview](figures/master_slave_tracking.gif)

This GIF is a short preview extracted from the supplied `res3.avi` simulation video.

### Communication attack scenario

![DoS attack simulation preview](figures/dos_attack_scenario.gif)

This GIF is a short preview extracted from the supplied `with_attack.avi` simulation video.

## Repository contents

- `models/masterslave.slx` — Simulink model associated with the master–slave / leader–follower control study.
- `models/resilient2.slx` — Simulink model for the resilient-control / communication-attack study.
- `models/manipulatorNLMPC.slx` — nonlinear MPC model for a two-link manipulator, supplied inside the MPC archive.
- `matlab/MPC_manipulator.m` — initializes a four-state, four-output, two-input nonlinear MPC controller, sets the sample time and weights, attaches the custom inequality constraint, and runs the Simulink model.
- `matlab/manipulatorStateFcn.m` — computes the two-link manipulator state derivative using inertia, Coriolis/centrifugal, and gravity terms.
- `matlab/getPassivityInput.m` — calculates the passivity-related transformed input using gravity compensation and position error.
- `matlab/manipulatorIneqConFcn.m` — defines the nonlinear inequality condition using joint velocities, transformed input, and the passivity coefficient.
- `figures/master_slave_tracking.gif` — animated preview from the master–slave simulation.
- `figures/dos_attack_scenario.gif` — animated preview from the communication-attack simulation.

## Running the models

Open the `.slx` files in MATLAB/Simulink. The nonlinear MPC example also requires the Model Predictive Control Toolbox. Keep the `matlab` folder on the MATLAB path before running `MPC_manipulator.m`. The model files may depend on MATLAB release and toolbox compatibility; they have not been claimed as independently executed in this repository update.

## Source attribution

The project materials identify the original report authors as Hadi Jafar-khani, Seyed Hossein Seyed Hosseini, and Mohammad Hossein Shirvani, with Dr. Iman Sharifi as advisor, Amirkabir University of Technology, Mordad 1401 (August 2022). The report itself is not uploaded.
