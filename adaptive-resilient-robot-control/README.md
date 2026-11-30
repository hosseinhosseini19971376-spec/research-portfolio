# Adaptive Robot Manipulator Control Under Gravity Uncertainty and Communication Loss

A robot arm can miss a target for different reasons. Its controller may underestimate the torque needed to counter gravity, or a follower may stop receiving its leader’s motion. The first two MATLAB/Simulink studies examine those problems separately. A third example uses nonlinear model predictive control (MPC) to choose the torques for a two-link arm.

## Compensating for gravity

The controller estimates uncertain gravity parameters while the arm moves. Proportional–derivative feedback corrects position and velocity errors. One test holds a 20° target. Another asks both joints to track a changing reference. An output-feedback variant addresses the case where joint velocity is unavailable.

![Manipulator motion during the tracking simulation](assets/gifs/master-slave-motion.gif)

[Open the tracking model](models/masterslave.slx)

## Following a leader when updates stop

During a simulated communication outage, the follower loses the leader’s current reference. Holding the last sample keeps a command available, but that sample ages as the leader moves. Low-pass filtering smooths the reconstructed reference and adds delay. First- and second-order predictors use recent samples to extrapolate the reference until updates resume.

![Leader–follower motion during a simulated communication outage](assets/gifs/attack-scenario.gif)

The animation shows the motion during the interruption scenario. The [resilient tracking model](models/resilient2.slx) contains the alternatives for reconstructing the missing reference.

## Choosing torques with nonlinear MPC

The [two-link MPC model](models/manipulatorNLMPC.slx) uses the joint angles and velocities to predict motion. Every 0.1 s, the controller chooses two torque commands subject to a passivity-related constraint. The [MATLAB functions](matlab/) define the plant dynamics, the constraint and the controller settings.

To run this example, start MATLAB in the project directory with Simulink and Model Predictive Control Toolbox available.

```matlab
addpath('matlab', 'models')
MPC_manipulator
```
