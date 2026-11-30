# Resilient Model Predictive Control Under Communication Loss

When a sensor update is lost, a controller still has to choose its next command. These MATLAB/Simulink simulations use an observer to estimate the missing output during communication outages. The UPS case compares three ways to compute the command: linear-quadratic regulation (LQR), state-space model predictive control (MPC) and MPC using Laguerre functions. The other two cases examine voltage coordination and robot tracking.

| System | Control problem | Quantities of interest |
| --- | --- | --- |
| Single and interconnected uninterruptible power supply (UPS) units | Regulate the plant during measurement loss | State trajectories, error norms and control effort |
| Linear microgrid | Stabilize voltage and coordinate distributed units | Voltage regulation and consensus |
| Six DC-motor-driven single-link manipulators | Track a leader over a network with a 0.01 s transmission period | Leader–follower tracking error |

## Exploring the results

The simulation bundle includes five plots in PDF format. Start with `ups1.pdf` and `ups2.pdf` for the power-supply case, `Figure.pdf` for the microgrid, or `x.pdf` and `xo.pdf` for the manipulators.

## Running the simulations

The [simulation bundle](source/original-simulation-bundle.zip) contains eleven Simulink models and three MATLAB scripts. The models were saved in R2018b. Check the **From Workspace** blocks before simulation. Most models require `simulink_input`, `tuvar`, or both. Prepare these signals separately. For the manipulator case, initialize the system matrices first because the setup script clears the workspace.

[Model and script inventory](ASSET_INVENTORY.md)
