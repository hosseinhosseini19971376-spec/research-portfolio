# Kinematic and Dynamic Modeling of the FANUC S-420i Six-Axis Robot

## Project overview

This project develops a MATLAB model of a six-axis FANUC S-420i industrial manipulator. It focuses on the relationship between joint coordinates and end-effector pose, the velocity mapping described by the Jacobian, singularity screening, and symbolic formulations of joint dynamics.

The repository includes a Denavit–Hartenberg (DH) parameter set, a Peter Corke Robotics Toolbox model, symbolic kinematics and Jacobian scripts, dynamics formulations, visualizations, and supplementary MATLAB scripts.

## Robot geometry and DH convention

The current model uses the following DH parameters. All length values must be interpreted in one consistent unit system; the repository does not specify the physical length unit.

| Joint | a | d | alpha | theta |
|---:|---:|---:|---:|---|
| 1 | 0 | 1.00 | -90° | q1 |
| 2 | 0.95 | 0 | 0° | q2 - 90° |
| 3 | 0.24 | 0 | 90° | q3 |
| 4 | 0 | 1.30 | -90° | q4 |
| 5 | 0 | 0 | 90° | q5 |
| 6 | 0 | 0.20 | 0° | q6 |

The Robotics Toolbox implementation currently instantiates all six joints as revolute joints. Some supplementary comments describe the second and third axes differently; confirm the intended joint types and limits against the robot's mechanical specification before using the model for physical predictions.

![Coordinate frames used in the robot model](figures/robot_coordinate_frames.avif)

## Kinematics and workspace

Forward kinematics chains the six homogeneous transformations to obtain the end-effector pose:

`T_0^6(q) = T_0^1(q_1) T_1^2(q_2) \cdots T_5^6(q_6)`.

The project also includes:

- geometric Jacobian construction from joint axes and origins;
- differential Jacobian construction from position and orientation derivatives;
- symbolic comparison of the two Jacobian formulations;
- a discrete joint-grid scan for configurations with a small Jacobian determinant;
- supplementary inverse-kinematics, orientation-representation, workspace, and path scripts.

![Sampled robot workspace](figures/robot_workspace.avif)

![Robot visualization and end-effector path](figures/peter_corke_environment.avif)

The workspace image is a stored visualization and has not been regenerated during this review. The supplementary workspace script now produces a reproducible 5,000-sample joint-space point cloud using a fixed random seed; exact point-by-point agreement with the stored image is not claimed. The main DH and geometric-Jacobian equations were also checked by an independent numerical spot-check against finite differences at ten sample configurations (maximum absolute discrepancy approximately 6.7×10⁻⁹). This checks the equations for the configured model, not the physical accuracy of the FANUC dimensions or MATLAB execution.

## Joint dynamics

The symbolic Lagrangian formulation is organized around:

`M(q) q̈ + C(q,q̇) q̇ + G(q) = τ`.

The repository contains a mass-matrix construction, a velocity-dependent term based on Christoffel symbols, and a gravity vector. The Christoffel-based Coriolis matrix and the velocity-dependent matrix in the simplified recursive formulation have been corrected so that multiplication by joint velocity reproduces the corresponding quadratic velocity term. A separate recursive Newton–Euler-style implementation and an interface template for Peter Corke's `rne` function are also included.

The Lagrangian script currently places each link's translational mass at its frame origin, uses scalar rotational-inertia placeholders, and employs simplified potential-energy expressions. The recursive formulation uses point-mass forces and omits complete link rotational-inertia terms. These are educational/symbolic approximations, not a fully identified six-axis rigid-body model. Numerical torque evaluation requires physically consistent link masses, centre-of-mass locations, full inertia tensors, gravity direction, and length units.

## MATLAB implementation map

| File | Purpose |
|---|---|
| `matlab/fanuc_s420i_dh.m` | Joint variables and DH parameters |
| `matlab/dh_transform.m` | Homogeneous DH transformation |
| `matlab/01_forward_kinematics.m` | Symbolic end-effector pose |
| `matlab/02_peter_corke_robot_model.m` | SerialLink robot model |
| `matlab/03_singularity_scan.m` | Discrete Jacobian-determinant scan |
| `matlab/04_jacobian_comparison.m` | Geometric and differential Jacobians |
| `matlab/05_lagrange_dynamics.m` | Symbolic Lagrangian dynamics |
| `matlab/06_newton_euler_dynamics.m` | Simplified recursive Newton–Euler formulation |
| `matlab/07_peter_corke_rne_template.m` | Numerical RNE interface template |
| `matlab/original/` | Supplementary inverse-kinematics, orientation, workspace, and path scripts |

## Software and execution

Requirements:

- MATLAB
- Symbolic Math Toolbox
- Peter Corke Robotics Toolbox for the SerialLink, Jacobian, and plotting examples

Run the symbolic kinematics from this directory:

```matlab
cd matlab
01_forward_kinematics
```

Run the Robotics Toolbox model and Jacobian scan only after installing the required toolbox and confirming that the joint conventions and limits are appropriate for the intended analysis. The RNE template requires physical link parameters to be populated before numerical torque calculations.

## Model assumptions and limitations

- The DH length unit is unspecified; do not combine the parameters with SI quantities until the unit convention is confirmed.
- The current Robotics Toolbox model treats all six axes as revolute. Confirm the physical joint classification and limits before interpreting the model as an exact robot replica.
- The determinant threshold in the singularity scan is a numerical screening value and depends on scaling and units.
- The symbolic dynamics are not a fully identified physical model. Complete masses, centers of mass, and inertia tensors are required for defensible numerical torque predictions.
- The supplementary scripts are documented individually. The ZYZ gamma extraction, fixed-XYZ roll/yaw extraction, workspace sampler, path-simulation starting pose, and legacy Coriolis constructions have received static corrections. The inverse-kinematics file remains an unvalidated symbolic draft: a numerical spot-check did not recover the test joint angles for the configured DH chain, so it must not be used for robot motion. The separate SCARA-style `forward.m` demo is retained but is not part of the FANUC S-420i model.

See [model assumptions and parameter notes](MODEL_ASSUMPTIONS.md).
