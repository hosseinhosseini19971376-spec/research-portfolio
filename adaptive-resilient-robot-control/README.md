# Adaptive and Resilient Control of Robotic Manipulators

This folder contains the **executable project assets and code only**. The original Word report is intentionally not included.

The submitted work has two connected parts:

1. **Adaptive gravity-compensated control** of an n-link robotic manipulator. The report describes online adaptation of uncertain gravity parameters, PD-type feedback, output-feedback control, trajectory tracking, and Lyapunov-based stability analysis.
2. **Leader–follower teleoperation under communication denial-of-service (DoS) attacks.** The simulations compare communication loss and recovery strategies including zero-order hold, low-pass filtering, and first- and second-order prediction.

## Simulation previews

### Master–slave manipulator response

![Animated preview from the supplied res3.avi simulation](figures/master_slave_tracking.gif)

*GIF generated from the original `res3.avi` simulation video. It is a preview of the supplied simulation, not a newly simulated result.*

### Communication attack scenario

![Animated preview from the supplied with_attack.avi simulation](figures/dos_attack_scenario.gif)

*GIF generated from the original `with_attack.avi` simulation video. It illustrates the supplied communication-attack scenario.*

## Simulink models

| File | Description |
| --- | --- |
| [`masterslave.slx`](models/masterslave.slx) | Master–slave manipulator model. The model contains adaptive-state signals such as `theta_hatdot`, auxiliary `zdot`, joint position/velocity and acceleration signals, reference trajectories, and control input paths. |
| [`resilient2.slx`](models/resilient2.slx) | Expanded resilient-control model. It contains the adaptive manipulator signals together with a larger set of subsystems and signal-routing blocks for the resilience/attack experiments. |
| [`manipulatorNLMPC.slx`](models/manipulatorNLMPC.slx) | Nonlinear MPC Simulink model for the two-link manipulator example, called by `MPC_manipulator.m`. |

## MATLAB source files

### Adaptive / leader–follower Simulink models

The two top-level `.slx` files are supplied Simulink models. Open them in MATLAB/Simulink to inspect the block diagrams and run the simulations. Some blocks are S-Function blocks; successful execution may depend on the corresponding MATLAB release, installed toolboxes, and any external S-Function implementation available in the original environment.

### Nonlinear MPC code

| File | Role |
| --- | --- |
| [`MPC_manipulator.m`](matlab/MPC_manipulator.m) | Initializes a 4-state, 2-input nonlinear MPC controller, sets the sample time and weights, attaches the state and inequality-constraint functions, and opens/runs the `manipulatorNLMPC` model. |
| [`manipulatorStateFcn.m`](matlab/manipulatorStateFcn.m) | Implements the two-link robot state-space model. It constructs the inertia matrix `H`, Coriolis matrix `C`, gravity vector `G`, computes joint accelerations, and returns the four-state derivative. |
| [`manipulatorIneqConFcn.m`](matlab/manipulatorIneqConFcn.m) | Defines the nonlinear inequality constraint used to enforce the passivity condition based on joint velocities and the passivity input. |
| [`getPassivityInput.m`](matlab/getPassivityInput.m) | Calculates the passivity-constrained input for the two-link manipulator using the model gravity terms, desired joint configuration, and error gain. |

### MPC setup at a glance

The provided driver configures:

- `nlmpc(4,4,2)`: four states, four outputs, and two manipulated variables.
- Sampling time `Ts = 0.1`.
- Output weights `[2 1 0 0]`.
- The custom state function `manipulatorStateFcn`.
- The custom nonlinear inequality constraint `manipulatorIneqConFcn`.

The exact numerical model parameters and formulas are preserved in the MATLAB source files.

## Control methods covered in the supplied report

- Online adaptation of uncertain gravity-related parameters.
- PD-type control with adaptive gravity compensation.
- Output-feedback design to avoid direct velocity measurement and repeated numerical differentiation.
- Lyapunov-based stability analysis.
- Reference trajectory tracking.
- Leader–follower communication over a network subject to DoS interruptions.
- Zero-order hold, low-pass filtered hold, and first-/second-order prediction during communication loss.

For the trajectory-tracking example, the report specifies:

`q_{r1}(t)=q_{r2}(t)=-2\cos(0.2t)+4`

and reports a link-motion bound of 6.5 degrees for that case. Controller gains and simulation conditions should be taken from the original report when reproducing the exact figures.

## Running the files

1. Open MATLAB with Simulink and the required Model Predictive Control functionality installed.
2. Add the `matlab/` folder to the MATLAB path.
3. Open the desired `.slx` file from `models/`.
4. For the MPC example, run `matlab/MPC_manipulator.m` from a working directory where the `models/` folder is accessible, or adjust the model path accordingly.
5. If MATLAB reports missing S-Functions or model dependencies, restore the matching dependencies from the original development environment before running.

**Validation note:** the files are organized and documented here, but MATLAB/Simulink execution has not been performed in this environment. The GIFs are extracted previews of the two supplied AVI videos.

## Original project credits

- Hadi Jafar-khani
- Seyed Hossein Seyed Hosseini
- Mohammad Hossein Shirvani
- Advisor: Dr. Iman Sharifi
- Amirkabir University of Technology (Tehran Polytechnic), Faculty of Electrical Engineering
- Original report date: Mordad 1401 (August 2022)

