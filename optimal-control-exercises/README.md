# Optimal Control in MATLAB: Delayed Teleoperation, Tracking and Input Limits

**Seyedhossein Seyedhosseini and Homa Golestaninejad**

The teleoperation example models two robots coupled through a delayed communication link. It uses finite-horizon dynamic programming to choose a sequence of commands while accounting for tracking error and control effort.

The companion examples isolate three related design questions. How much effort should a regulator spend correcting a state error? How should the command change when the target moves? What happens when the actuator reaches its input limit?

## MATLAB implementations

| File | Method |
| --- | --- |
| [01_teleoperation_dynamic_programming.m](matlab/01_teleoperation_dynamic_programming.m) | Delayed teleoperation model and finite-horizon dynamic programming |
| [02_hjb_riccati_lqr.m](matlab/02_hjb_riccati_lqr.m) | HJB / Riccati LQR implementation |
| [03_hamiltonian_lqr.m](matlab/03_hamiltonian_lqr.m) | Hamiltonian LQR with unconstrained inputs |
| [04_hamiltonian_lqt_tracking.m](matlab/04_hamiltonian_lqt_tracking.m) | Linear-quadratic tracking of a sinusoidal reference |
| [05_pontryagin_lqr_input_constraints.m](matlab/05_pontryagin_lqr_input_constraints.m) | Pontryagin formulation with bounded control inputs |

## Simulink function

[euler_constrained_fcn.m](simulink/euler_constrained_fcn.m) — MATLAB Function block source for the state, costate, and accumulated input-energy derivatives.

Run each example separately in MATLAB. To use the state–costate function in Simulink, place it in a MATLAB Function block and connect its derivatives to integrators.
