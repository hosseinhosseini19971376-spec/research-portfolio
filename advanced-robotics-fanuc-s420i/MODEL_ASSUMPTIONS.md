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

The current Peter Corke Robotics Toolbox model instantiates six revolute joints. Its configured ranges are:

| Joint | Range |
|---:|---:|
| 1 | 0° to 360° |
| 2 | 0° to 142° |
| 3 | 0° to 135° |
| 4 | 0° to 600° |
| 5 | 0° to 260° |
| 6 | 0° to 720° |

Supplementary comments describe the second and third axes differently from the current revolute-joint constructors. The intended physical joint types and limits must be confirmed against the robot's mechanical documentation before treating this model as an exact representation of the industrial manipulator.

The toolbox example uses a zero joint vector as its demonstration configuration so that the example lies inside the configured ranges. A configuration being inside the software limits does not establish that it is a manufacturer-approved home pose.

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
