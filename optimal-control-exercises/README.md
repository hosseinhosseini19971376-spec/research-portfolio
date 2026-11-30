# Optimal Control for Bilateral Teleoperation with Communication Delay

**Seyedhossein Seyedhosseini and Homa Golestaninejad**

These MATLAB implementations explore how a coupled master–slave system can track a reference across a delayed communication link. The control formulations balance terminal accuracy, tracking error and control effort. The bounded-input case adds an actuator constraint.

## MATLAB implementations

| File | Method |
| --- | --- |
| [01_teleoperation_dynamic_programming.m](matlab/01_teleoperation_dynamic_programming.m) | Delayed teleoperation model and finite-horizon dynamic programming |
| [02_hjb_riccati_lqr.m](matlab/02_hjb_riccati_lqr.m) | HJB / Riccati LQR implementation |
| [03_hamiltonian_lqr.m](matlab/03_hamiltonian_lqr.m) | Hamiltonian LQR with unconstrained inputs |
| [04_hamiltonian_lqt_tracking.m](matlab/04_hamiltonian_lqt_tracking.m) | Linear-quadratic tracking of a sinusoidal reference |
| [05_pontryagin_lqr_input_constraints.m](matlab/05_pontryagin_lqr_input_constraints.m) | Pontryagin formulation with bounded control inputs |

## Simulink function

- [euler_constrained_fcn.m](simulink/euler_constrained_fcn.m) — MATLAB Function block source for the state, costate, and accumulated input-energy derivatives.

Run the scripts individually in MATLAB. The Simulink function computes derivatives for integration inside a MATLAB Function block. Review the time indexing and terminal conditions when changing the horizon.
