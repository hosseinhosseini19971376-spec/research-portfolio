# Adaptive and Resilient Control of Robotic Manipulators

This project contains MATLAB/Simulink models and MATLAB source code for two related studies: adaptive gravity compensation for robot manipulators, and leader–follower teleoperation under communication denial-of-service (DoS) attacks.

> **Repository contents:** source code, Simulink models, technical explanations, and GIF previews generated from the supplied simulation videos. The original Word report and raw AVI videos are intentionally not included.

## 1. Adaptive gravity-compensated control

The adaptive-control study addresses uncertain gravity parameters in nonlinear robot-manipulator dynamics. The controller updates the gravity-related parameter estimate online using output error and combines the estimate with PD feedback. The supplied report also develops an output-feedback form to avoid direct velocity measurement and repeated numerical differentiation, and evaluates trajectory tracking.

The manipulator model is described in the report using inertia, Coriolis/centrifugal, gravity, and friction terms. The stability discussion uses Lyapunov functions. Simulation cases cover regulation to a 20-degree target, output-feedback regulation, and tracking of the reference trajectory:

\[
q_{r1}(t)=q_{r2}(t)=-2\cos(0.2t)+4.
\]

The report specifies a 6.5-degree link-motion bound for the tracking case.

### Simulink models

- `models/masterslave.slx` — adaptive manipulator / master–slave model. The model contains adaptive parameter and auxiliary-state signals such as `theta_hatdot`, `zdot`, `q`, `q_dot`, and reference position, velocity, and acceleration signals.
- `models/resilient2.slx` — expanded Simulink implementation associated with the resilient leader–follower study and its signal-reconstruction alternatives.

## 2. Leader–follower control under DoS attacks

The second study considers a leader manipulator that sends reference motion to a follower over a communication network. A DoS attack interrupts or degrades the communication channel; without mitigation, the follower cannot reliably track the leader reference.

The supplied study compares the following signal-recovery strategies:

1. Direct communication without a recovery mechanism.
2. Zero-order hold (ZOH), which keeps the most recently received reference during a communication outage.
3. Hold combined with a low-pass filter to smooth the reconstructed signal; the report notes the trade-off of additional delay.
4. Hold with first-order prediction based on previously received samples.
5. Hold with second-order prediction to better represent changing reference trajectories.

The report also examines a more demanding case with a stronger attack and a more complex input. These are the study's simulation scenarios and qualitative observations; no new performance measurements are claimed here.

### Simulation previews

**Master–slave tracking — `res3.avi` source**

![Master–slave tracking simulation](assets/gifs/master-slave-motion.gif)

This animated preview is extracted from the supplied master–slave simulation video and accompanies the adaptive / tracking model description.

**Communication attack — `with_attack.avi` source**

![Leader–follower simulation under communication attack](assets/gifs/attack-scenario.gif)

This animated preview is extracted from the supplied attack-scenario video and accompanies the DoS-resilience discussion.

## 3. Nonlinear MPC example for a two-link manipulator

The `matlab/` directory contains the MATLAB functions extracted from the nested MPC archive. They implement a nonlinear MPC example for a two-link robot manipulator with a passivity-related inequality constraint.

- `MPC_manipulator.m` — initializes a 4-state, 4-output, 2-input nonlinear MPC controller with a 0.1 s sample time, sets output and manipulated-variable-rate weights, configures the custom inequality constraint, and opens/runs the `manipulatorNLMPC` Simulink model.
- `manipulatorStateFcn.m` — computes the two-link manipulator state derivative. The state is \([q_1,q_2,\dot q_1,\dot q_2]^T\); the function constructs the inertia matrix, Coriolis matrix, and gravity vector, then solves \(\ddot q=H^{-1}(\tau-C\dot q-G)\).
- `getPassivityInput.m` — computes the passivity-related input using the applied torque, gravity compensation, and joint-position error relative to the desired state \([1,1,0,0]^T\).
- `manipulatorIneqConFcn.m` — forms the custom inequality constraint from joint velocities, the passivity input, and the passivity gain \(\rho=0.1\).

- `models/manipulatorNLMPC.slx` — Simulink plant / controller model referenced by the MPC driver.

## 4. Repository layout

```text
adaptive-resilient-robot-control/
├── README.md
├── assets/
│   ├── masterslave-thumbnail.png
│   ├── resilient2-thumbnail.png
│   └── gifs/
├── matlab/
│   ├── MPC_manipulator.m
│   ├── getPassivityInput.m
│   ├── manipulatorIneqConFcn.m
│   └── manipulatorStateFcn.m
└── models/
    ├── masterslave.slx
    ├── resilient2.slx
    └── manipulatorNLMPC.slx
```

## 5. Running the project

1. Open the relevant `.slx` model in MATLAB/Simulink.
2. For the nonlinear MPC example, add the `matlab/` directory to the MATLAB path.
3. Run `MPC_manipulator.m` to configure and simulate the nonlinear MPC example.
4. The adaptive and resilient Simulink models may require workspace variables, MATLAB toolboxes, or custom blocks configured in the original development environment.

The models and scripts are provided as source artifacts. They have not been independently re-simulated in this repository update; check MATLAB release and toolbox compatibility in your environment.
