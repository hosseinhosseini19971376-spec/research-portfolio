# FANUC S-420i Model Assumptions and Parameters

## Denavit–Hartenberg parameters

| Joint | a | alpha | d | theta |
|---:|---:|---:|---:|---|
| 1 | 0 | -90° | 1.0 | q1 |
| 2 | 0.95 | 0° | 0 | q2 - 90° |
| 3 | 0.24 | 90° | 0 | q3 |
| 4 | 0 | -90° | 1.3 | q4 |
| 5 | 0 | 90° | 0 | q5 |
| 6 | 0 | 0° | 0.2 | q6 |

The units of the length parameters are not specified. All offsets must use one consistent length unit before distances, velocities, or torques are interpreted.

## Joint conventions and limits

The current Peter Corke Robotics Toolbox model instantiates six revolute joints. Its configured intervals are:

| Joint | Model interval | Span |
|---:|---:|---:|
| 1 | 0° to 360° | 360° |
| 2 | 0° to 142° | 142° |
| 3 | 0° to 135° | 135° |
| 4 | 0° to 600° | 600° |
| 5 | 0° to 260° | 260° |
| 6 | 0° to 720° | 720° |

The interval widths agree with the published S-420i specification-sheet travel ranges. However, the model uses zero-based intervals rather than the absolute lower/upper controller settings shown in the S-420i maintenance manual for one documented configuration (J1: -180° to +180°, J2: -70° to +72°, J3: -105° to +30°, J4: -300° to +300°, J5: -130° to +130°, J6: -360° to +360°). The robot variant and the joint-frame offsets must therefore be reconciled before using the model for physical predictions. The current q-limits are travel-span settings for the example, not verified controller limits for a particular robot serial number or variant.

The toolbox example uses a zero joint vector as its demonstration configuration so that the example lies inside the configured intervals. A configuration being inside these software intervals does not establish that it is a manufacturer-approved mastering or home pose.

The maintenance manual also warns that software limits must not be used as the sole means of restricting physical robot motion; hardware overtravel protection and mechanical hardstops are separate safety provisions.

## Kinematic interpretation

- Forward kinematics maps the joint vector to the end-effector homogeneous transformation.
- The geometric Jacobian maps joint velocities to end-effector linear and angular velocity.
- The differential Jacobian is obtained from derivatives of position and orientation.
- The singularity scan checks a discrete joint grid using the determinant of the Jacobian. Its tolerance is scale-dependent and is a numerical screening criterion, not a universal singularity threshold.
- The workspace figure represents sampled end-effector positions. Position reachability does not imply that every tool orientation is attainable at the same point.

## Dynamic-model assumptions

The symbolic Lagrangian implementation uses simplified link-inertia terms and symbolic physical parameters. In particular, its translational Jacobians currently locate each link mass at the corresponding link-frame origin rather than at an identified centre of mass, its rotational inertia is represented by one scalar per link rather than a full inertia tensor, and its potential-energy terms are simplified expressions. The resulting matrices are useful for symbolic study but are not a complete identified FANUC rigid-body model.

The recursive Newton–Euler implementation uses a modified-DH parameter layout equivalent to the standard-DH chain for the supplied parameter set, but its force recursion uses point-mass centre-of-mass offsets and omits the full link rotational-inertia torque terms. It is therefore a simplified recursive formulation, not a complete rigid-body Newton–Euler model. The Coriolis matrix construction in both symbolic scripts has been corrected so that the matrix multiplied by joint velocity reproduces the quadratic velocity-dependent term.

Defensible numerical torque calculations require, at minimum:

- link masses;
- center-of-mass vectors for every link;
- complete inertia tensors expressed in consistent link frames;
- consistent length and mass units; and
- a defined gravity direction and base-frame convention.

Until these values and conventions are supplied and validated, the dynamics scripts should be treated as symbolic or exploratory formulations rather than a calibrated physical model.

## External specification references

- [FANUC S-420i specification sheet](https://tupunatron.com/wp-content/uploads/2021/09/FT-S-420i-Fanuc-robot.pdf) — variant-dependent reach and axis travel spans.
- [S-420i Mechanical Unit Maintenance Manual, B-80505EN/06](https://studylib.net/doc/28215764/s-420i-mechanical-unit-maintenance) — example controller axis-limit settings and warnings about relying on software limits alone.

## Inverse-kinematics status

The supplementary symbolic inverse-kinematics script includes a wrist-centre offset based on the desired end-effector z-axis and a positive-elbow planar branch. However, an independent numerical spot-check did not recover the test joint angles when the script's planar subproblem was compared with the configured DH chain. The analytic inverse-kinematics derivation is therefore not validated for this robot model and must not be used to command physical motion. A complete solver must be re-derived from the confirmed robot variant and checked against forward kinematics over reachable test poses.
