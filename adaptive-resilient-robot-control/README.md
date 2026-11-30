# Adaptive Manipulator Control and Resilient Leader–Follower Tracking

The MATLAB/Simulink models address three control problems: compensating for uncertain gravity loads, tracking a leader during communication outages, and enforcing a passivity constraint in nonlinear model predictive control.

## 1. Adaptive gravity-compensated control

The adaptive-control study addresses uncertain gravity parameters in nonlinear robot-manipulator dynamics. The controller updates the gravity-related parameter estimate online using output error and combines the estimate with PD feedback. An output-feedback variant estimates the motion needed for tracking when joint velocity is unavailable.

The manipulator model includes inertia, Coriolis/centrifugal, gravity, and friction terms. The stability discussion uses Lyapunov functions. Simulation cases cover regulation to a 20-degree target, output-feedback regulation, and tracking of the reference trajectory:

\[
q_{r1}(t)=q_{r2}(t)=-2\cos(0.2t)+4.
\]

The tracking case uses a 6.5-degree link-motion bound for the joints.

### Simulink models

- `models/masterslave.slx` — adaptive manipulator / master–slave model. The model contains adaptive parameter and auxiliary-state signals such as `theta_hatdot`, `zdot`, `q`, `q_dot`, and reference position, velocity, and acceleration signals.
- `models/resilient2.slx` — expanded Simulink implementation associated with the resilient leader–follower study and its signal-reconstruction alternatives.

![Master–slave tracking simulation](assets/gifs/master-slave-motion.gif)

## 2. Leader–follower control under DoS attacks

The second study considers a leader manipulator that sends reference motion to a follower over a communication network. A DoS attack interrupts or degrades the communication channel; without mitigation, the follower cannot reliably track the leader reference.

The simulations compare the following signal-recovery strategies:

1. Direct communication without a recovery mechanism.
2. Zero-order hold (ZOH), which keeps the most recently received reference during a communication outage.
3. Hold combined with a low-pass filter to smooth the reconstructed signal at the cost of additional delay.
4. Hold with first-order prediction based on previously received samples.
5. Hold with second-order prediction to better represent changing reference trajectories.

A further scenario combines more severe communication loss with a more complex reference trajectory.

![Leader–follower simulation under communication attack](assets/gifs/attack-scenario.gif)

## 3. Nonlinear MPC example for a two-link manipulator

The functions in `matlab/` implement a nonlinear MPC example for a two-link robot manipulator with a passivity-related inequality constraint.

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
2. For the nonlinear MPC example, start MATLAB in this project directory and run the following commands with Simulink and Model Predictive Control Toolbox available.

   ```matlab
   addpath('matlab', 'models')
   MPC_manipulator
   ```

3. The adaptive and resilient Simulink models may require workspace variables, MATLAB toolboxes, or custom blocks configured in the original development environment.
