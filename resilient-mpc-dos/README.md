# Resilient Model Predictive Control Under Communication Loss

This MATLAB/Simulink project compares linear-quadratic regulation (LQR), state-space MPC and Laguerre MPC when a feedback channel intermittently loses measurements. During simulated denial-of-service intervals, an observer predicts the missing output so the controller can continue updating its command.

| System | Control problem | Quantities of interest |
| --- | --- | --- |
| Single and interconnected UPS units | Regulate the plant during measurement loss | State trajectories, error norms and control effort |
| Linear microgrid | Stabilize voltage and coordinate distributed units | Voltage regulation and consensus |
| Six DC-motor-driven single-link manipulators | Track a leader over a network with a 0.01 s transmission period | Leader–follower tracking error |

## Running the simulations

The [simulation bundle](source/original-simulation-bundle.zip) contains eleven Simulink models and three MATLAB scripts. The models were saved in R2018b. Check the **From Workspace** blocks before simulation. Most models require `simulink_input`, `tuvar`, or both. Prepare these signals separately. For the manipulator case, initialize the system matrices first because the setup script clears the workspace.

[Model and script inventory](ASSET_INVENTORY.md)
