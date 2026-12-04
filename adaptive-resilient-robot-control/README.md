# Adaptive and Resilient Control of Robot Manipulators

### Gravity compensation, communication-loss recovery, and nonlinear model predictive control

## Project overview

Robot-manipulator tracking can deteriorate when the controller has an inaccurate gravity model or when communication between a leader and a follower is interrupted. This project contains three related MATLAB/Simulink studies addressing those control challenges:

1. adaptive compensation for uncertain gravity effects;
2. reconstruction of a reference signal during communication outages; and
3. nonlinear model predictive control (NMPC) for a two-link manipulator.

The studies are presented separately because they address different models and control objectives.

## 1. Adaptive gravity compensation

The first study considers a robot manipulator whose gravity-related parameters are uncertain. A proportional–derivative feedback controller regulates position and velocity errors while the adaptive component estimates the gravity contribution.

The included scenarios cover a fixed 20° target and a time-varying reference. An output-feedback variant addresses the case in which joint velocity is not directly available.

![Manipulator motion during the tracking simulation](assets/gifs/master-slave-motion.gif)

[Open the MATLAB/Simulink tracking model](models/masterslave.slx)

## 2. Reference reconstruction during communication loss

The second study considers leader–follower tracking when the follower temporarily stops receiving updated reference samples. It compares several ways to provide a usable reference during an outage:

- **Sample-and-hold:** retains the most recently received value.
- **Low-pass filtering:** smooths the reconstructed signal, with an associated response delay.
- **First-order prediction:** extrapolates the reference using recent signal behavior.
- **Second-order prediction:** uses a higher-order estimate of the reference evolution.

The purpose is to maintain a control reference during missing updates and recover normal tracking when communication resumes.

![Leader–follower motion during a simulated communication outage](assets/gifs/attack-scenario.gif)

[Open the resilient tracking model](models/resilient2.slx)

## 3. Nonlinear model predictive control

The third study applies NMPC to a two-link robot manipulator. The state vector contains two joint positions and two joint velocities; the manipulated variables are the two joint torques. The controller predicts the plant response and applies a passivity-related inequality constraint.

| Setting | Value |
|---|---:|
| Number of states | 4 |
| Number of manipulated variables | 2 |
| Controller sample time | 0.1 s |
| Output-variable weights | [2, 1, 0, 0] |
| Passivity gain in constraint function | 0.1 |

The model-specific dynamics, passivity input, and inequality constraint are implemented in MATLAB functions.

[Open the nonlinear MPC model](models/manipulatorNLMPC.slx)

## Software and execution

Requirements:

- MATLAB
- Simulink
- Model Predictive Control Toolbox
- MATLAB functions in the `matlab/` directory
- Simulink models in the `models/` directory

Start MATLAB in this project directory and run:

```matlab
addpath('matlab', 'models')
MPC_manipulator
```

The script validates the continuous-time state and custom inequality functions using `validateFcns`, then opens the nonlinear MPC model and starts the simulation. The configured prediction horizon is 10 steps and the control horizon is 2 steps. See [model assumptions and NMPC configuration](MODEL_ASSUMPTIONS.md) for the parameter set, passivity-constraint scope, and design limitations. The other studies can be opened from their respective Simulink files.

## Repository map

- `models/masterslave.slx` — gravity-compensation and tracking study.
- `models/resilient2.slx` — reference reconstruction under communication loss.
- `models/manipulatorNLMPC.slx` — two-link manipulator NMPC.
- `matlab/manipulatorStateFcn.m` — nonlinear manipulator state equations.
- `matlab/getPassivityInput.m` — passivity-related input calculation.
- `matlab/manipulatorIneqConFcn.m` — NMPC inequality constraint.
- `matlab/MPC_manipulator.m` — model initialization and simulation entry point.
- [`MODEL_ASSUMPTIONS.md`](MODEL_ASSUMPTIONS.md) — physical parameter assumptions, NMPC settings, and constraint scope.

## Limitations and validation status

These are model-based studies; the repository does not include a physical robot test bench or measured hardware data. The gravity-compensation and communication-loss studies are supplied as Simulink model files without separate MATLAB source scripts or initialization datasets, so their internal logic must be inspected in Simulink before independent reproduction. Results depend on the assumptions and parameter values embedded in each model. The NMPC initialization now includes a `validateFcns` step, but that validation and the simulations have not been executed as part of this documentation revision. No physical manipulator validation or measured performance is claimed.
