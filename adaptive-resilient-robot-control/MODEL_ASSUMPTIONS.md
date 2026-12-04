# Two-Link Manipulator Model Assumptions and NMPC Configuration

## State and input definitions

The nonlinear MPC model uses the state vector

`x = [q1; q2; q1_dot; q2_dot]`

and the manipulated-input vector

`tau = [tau1; tau2]`.

The state function returns the continuous-time derivative of these four states. Joint angles are treated as radians, angular velocities as radians per second, torques as newton-metres, lengths as metres, masses as kilograms, and gravity as metres per second squared. These SI units are the consistent interpretation of the numerical parameter set; they should be confirmed if the model is compared with another source or physical robot.

## Link parameters

| Parameter | Value | Interpretation |
|---|---:|---|
| m1 | 11 kg | Link 1 mass |
| m2 | 7 kg | Link 2 mass |
| l1 | 1 m | Link 1 length |
| l2 | 1 m | Link 2 length |
| lc1 | 0.5 m | Link 1 centre-of-mass distance from joint 1 |
| lc2 | 0.5 m | Link 2 centre-of-mass distance from joint 2 |
| I1 | 11/12 kg·m² | Link 1 centre-of-mass inertia |
| I2 | 7/12 kg·m² | Link 2 centre-of-mass inertia |
| g | 9.81 m/s² | Gravitational acceleration |

The inertia values are consistent with uniform slender rods of the listed masses and lengths. The model uses a planar two-revolute-joint manipulator and the gravity convention encoded in the cosine terms of the MATLAB functions.

## Equations of motion

The state function implements the standard manipulator form:

`H(q) q_ddot + C(q,q_dot) q_dot + G(q) = tau`.

The mass matrix `H`, Coriolis/centrifugal matrix `C`, and gravity vector `G` are calculated in `matlab/manipulatorStateFcn.m`. The passivity input is calculated separately in `matlab/getPassivityInput.m`; its gravity and feedback parameters are duplicated there and must remain consistent with the state model.

## NMPC settings

The initialization script configures:

| Setting | Value |
|---|---:|
| Sample time | 0.1 s |
| Prediction horizon | 10 steps |
| Control horizon | 2 steps |
| Prediction model | Continuous time |
| Output weights | [2, 1, 0, 0] |
| Manipulated-variable-rate weights | [0, 0] |

The continuous-time state function is discretized internally by the Nonlinear MPC controller. The initialization script now calls `validateFcns` with the supplied initial state and a zero-torque nominal input before opening and simulating the Simulink model. This validation runs only when the user executes the script in MATLAB; it has not been run as part of this repository review.

## Passivity constraint scope

The custom inequality function computes one scalar constraint from the first predicted state row after the current state (`X(2,:)`) and the first input row (`U(1,:)`). This constrains the first predicted control interval. It does not return a separate passivity constraint for every step in the prediction horizon. That may be appropriate for a receding-horizon first-action constraint; if the design requirement is passivity at every predicted step, the function must be extended to return a vector of constraints across the horizon.

MATLAB nonlinear MPC custom inequality constraints are satisfied when each returned value is less than or equal to zero. See the [MathWorks custom-constraint documentation](https://www.mathworks.com/help/mpc/ug/specify-constraints-for-nonlinear-mpc.html).

## Design limitations

- The output weights penalize the two joint positions but assign zero weight to joint velocities.
- The manipulated-variable-rate weights are zero, so the objective does not penalize rapid torque changes.
- No explicit torque, joint-position, or joint-velocity bounds are configured in the initialization script.
- The link parameters are illustrative model values, not identified parameters for a physical manipulator.
- No physical robot validation or independently reproduced simulation result is included in this repository.

These choices should be reviewed before using the controller as a reference for a physical system.
