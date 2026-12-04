# Optimal Control of Delayed Teleoperation and Tracking Systems

## Project overview

This project studies finite-horizon optimal control for a delayed master–slave teleoperation model and several related regulator and tracking problems. The examples compare dynamic programming and Riccati-based formulations, extend quadratic regulation to reference tracking, and consider bounded control inputs.

The central teleoperation model couples master and slave dynamics through a communication delay. Its state-space representation is used to calculate control inputs that balance state error against control effort.

## Model and objective

The MATLAB examples use a four-state model assembled from the master and slave subsystems. The control vector contains two inputs. The finite-horizon objective combines a terminal state penalty with running state and input penalties.

The scripts define example physical and control parameters, including master/slave inertia and damping, coupling terms, feedback gains, communication delay, and the weighting matrices. These values describe the included simulation cases and should not be interpreted as identified parameters for a particular physical teleoperation device.

## Methods and implementations

| MATLAB file | Method | Main purpose |
|---|---|---|
| [01_teleoperation_dynamic_programming.m](matlab/01_teleoperation_dynamic_programming.m) | Finite-horizon dynamic programming | Backward feedback recursion for the delayed master–slave model |
| [02_hjb_riccati_lqr.m](matlab/02_hjb_riccati_lqr.m) | Riccati-based LQR | Time-varying quadratic regulation |
| [03_hamiltonian_lqr.m](matlab/03_hamiltonian_lqr.m) | Continuous-time Riccati LQR | Unconstrained optimal regulation |
| [04_hamiltonian_lqt_tracking.m](matlab/04_hamiltonian_lqt_tracking.m) | Riccati-based LQT | Tracking a time-varying sinusoidal reference |
| [05_pontryagin_lqr_input_constraints.m](matlab/05_pontryagin_lqr_input_constraints.m) | Box-saturated Riccati feedback | Approximate constrained control with bounded inputs |

The first script discretizes the delayed continuous-time plant with an exact zero-order hold before applying the finite-horizon dynamic-programming recursion. The Riccati-based scripts integrate the continuous-time Riccati equation backward from the terminal penalty. The constrained-input example clips the unconstrained Riccati feedback to the actuator bounds; it is a saturated-LQR approximation, not an exact solution of the full constrained optimal-control boundary-value problem. The results depend on the selected time horizon, parameter values, initial conditions, and weighting matrices.

## State–costate model

[The MATLAB Function block implementation](simulink/euler_constrained_fcn.m) defines state, costate, and accumulated input-energy derivatives for a constrained optimal-control formulation. It is intended to be placed inside a Simulink model with integrators connected to the derivative outputs; a complete enclosing Simulink model is not included in this repository.

## Running the examples

Requirements:

- MATLAB
- Simulink for the state–costate function example

Run each MATLAB script separately from the `matlab/` directory. The scripts initialize their own workspace and generate their plots during execution. To use the state–costate function, create a MATLAB Function block, insert the function, and connect the state, costate, and accumulated-cost derivatives to the corresponding integrators.

## Limitations and reproducibility

The repository provides the mathematical implementations and example parameter sets, but does not include a complete teleoperation hardware platform, measured plant data, or a full Simulink model for every formulation. The scripts have not been independently executed and regression-tested as part of this documentation revision. Numerical performance should therefore be established by running the scripts in a compatible MATLAB environment and checking the resulting trajectories and cost values.

See [model and method notes](MODEL_AND_METHOD_NOTES.md).
