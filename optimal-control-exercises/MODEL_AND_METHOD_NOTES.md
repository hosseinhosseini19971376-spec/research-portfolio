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

The finite-horizon formulations combine a terminal penalty and a running cost. The state weighting matrices penalize deviations from the desired state or reference, while the input weighting matrix penalizes control effort. The delayed plant matrices assembled in the MATLAB scripts are continuous-time matrices. The dynamic-programming implementation now discretizes them with an exact zero-order hold and scales the running weights by the sample interval before applying the discrete Riccati recursion.

- **Dynamic programming:** computes a backward finite-horizon recursion and applies the resulting feedback gains to the forward state simulation.
- **Riccati-based LQR:** integrates a time-varying Riccati equation and computes the corresponding feedback input.
- **Continuous-time Riccati LQR:** integrates the Riccati differential equation backward from the terminal penalty and uses the resulting time-varying feedback matrix.
- **Linear-quadratic tracking:** adds a time-varying affine term to the Riccati feedback law to track the sinusoidal reference.
- **Box-saturated Riccati feedback:** clips the unconstrained LQR input to the prescribed bounds. This is a saturated-feedback approximation; it is not an exact solution of the constrained two-point boundary-value problem.

## State–costate function

The Simulink MATLAB Function file returns derivatives for the plant states, negative-costate variables, and accumulated input-energy states. Its coefficient matrix is synchronized with the delayed teleoperation state model, while its costate state penalty uses an identity weighting and its input-energy accumulators use unit weights. It is therefore a separate state-costate formulation, not an automatic drop-in replacement for the weighted cost functions in the other scripts. It must be placed inside a Simulink model and connected to integrators; the repository does not include that enclosing model.

## Reproduction notes

Run each MATLAB script independently because each script initializes and clears its own workspace. Use a compatible MATLAB release and inspect generated plots and cost values after execution. The code and parameter sets are provided for study; no independent execution or regression-test result is claimed by this repository revision.


## Bounded-input and state-costate implementation details

The saturated-feedback script uses symmetric input bounds of `-0.1 <= u_i <= 0.1` for both channels. It first computes the unconstrained Riccati input and then clips each component before propagating the plant state. This provides a bounded feedback simulation, but it does not solve the full constrained finite-horizon optimal-control problem because the Riccati matrix is still obtained from the unconstrained problem.

The standalone Simulink function uses the negative-costate convention, for which the costate derivative is written as `p_dot = Q*x - A'*p`. Its state penalty is `Q = I`, and its two accumulated input-energy states use unit weights. This differs from the main scripts, which use `Q = diag([1 2 3 4])` and `R = diag([1 2])`. The two formulations should not be combined without reconciling their cost definitions. The function also returns two constant auxiliary states (`p5` and `p6`); no active dynamics or state-constraint logic is implemented for those variables.
