# Optimal-Control Model and Method Notes

## Delayed teleoperation model

The main example combines master and slave subsystem dynamics into a four-state model with two control inputs. The model includes inertia, damping, coupling, feedback terms, and a communication-delay parameter. The resulting state-space matrices are used by the finite-horizon optimization routines.

The included scripts use the following representative parameters:

| Parameter | Value |
|---|---:|
| Master inertia, Jm | 1.5 |
| Master damping, bm | 11 |
| Slave inertia, Js | 2 |
| Slave damping, bs | 15 |
| Coupling stiffness, ke | 100 |
| Coupling damping, be | 1 |
| Delay parameter, td | 0.1 s |
| Sampling interval, Ts | 0.001 s |

These are example model values embedded in the MATLAB files. They are not identified parameters for a specific physical device.

## Optimization structure

The finite-horizon formulations combine a terminal penalty and a running cost. The state weighting matrices penalize deviations from the desired state or reference, while the input weighting matrix penalizes control effort.

- **Dynamic programming:** computes a backward finite-horizon recursion and applies the resulting feedback gains to the forward state simulation.
- **Riccati-based LQR:** integrates a time-varying Riccati equation and computes the corresponding feedback input.
- **Hamiltonian LQR:** formulates the quadratic regulator through the Hamiltonian/costate structure.
- **Linear-quadratic tracking:** introduces a time-varying reference and an additional affine term in the feedback law.
- **Pontryagin with input bounds:** uses costate-based switching logic to keep the control inputs within prescribed bounds.

## State–costate function

The Simulink MATLAB Function file returns derivatives for the plant states, costates, and accumulated input-energy states. It must be placed inside a Simulink model and connected to integrators. The repository does not include that enclosing model.

## Reproduction notes

Run each MATLAB script independently because each script initializes and clears its own workspace. Use a compatible MATLAB release and inspect generated plots and cost values after execution. The code and parameter sets are provided for study; no independent execution or regression-test result is claimed by this repository revision.
