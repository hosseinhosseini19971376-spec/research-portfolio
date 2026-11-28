# Advanced Robotics — FANUC S-420i

This project presents the kinematic and dynamic analysis of the **FANUC S-420i six-degree-of-freedom industrial manipulator**. The study was developed in MATLAB and combines Denavit–Hartenberg (DH) modeling, forward and inverse kinematics, Jacobian analysis, workspace computation, simulation with Peter Corke's Robotics Toolbox, and symbolic robot dynamics.

## 1. Coordinate frames and DH parameter extraction

![FANUC S-420i coordinate frames used for DH parameter extraction](figures/robot_coordinate_frames.avif)

**Figure 1 — Joint and link coordinate frames.** The coordinate systems assigned along the six-axis manipulator define the local (x_i) and (z_i) directions used to construct the Denavit–Hartenberg description. These frames provide the geometric basis for the link transformation matrices and the robot's forward-kinematic model.

## 2. Three-dimensional robot workspace

![Three-dimensional reachable workspace of the FANUC S-420i](figures/robot_workspace.avif)

**Figure 2 — Computed robot workspace.** The point cloud represents end-effector positions obtained by sampling the robot's joint variables and evaluating the forward kinematics. The resulting three-dimensional envelope visualizes the reachable region of the manipulator and supports assessment of its positioning capability.

## 3. Robot model in Peter Corke Robotics Toolbox

![FANUC S-420i model and end-effector path in Peter Corke Robotics Toolbox](figures/peter_corke_environment.avif)

**Figure 3 — MATLAB simulation using Peter Corke Robotics Toolbox.** The six-revolute-joint robot model is visualized together with its coordinate axes and a sampled end-effector trajectory. This environment supports inspection of the manipulator configuration and simulation-based examination of its kinematic behavior.

## 4. Kinematic and dynamic formulation

The analytical and computational work covers:

- Denavit–Hartenberg parameterization and homogeneous transformation matrices.
- Forward and inverse kinematics.
- End-effector position and orientation representations.
- Geometric and analytical Jacobians.
- Singularity analysis and joint-space sampling.
- Three-dimensional workspace computation and robot visualization.
- Lagrangian and recursive Newton–Euler dynamic formulations.

### Final dynamic result

The project derives the robot's dynamic model and obtains the **symbolic inertia (dynamic) matrix** (M(q)), together with the velocity-dependent and gravity terms. The model is expressed in the standard manipulator form:

\[
M(q)\ddot{q}+C(q,\dot{q})\dot{q}+G(q)=\tau
\]

where:

- (M(q)) is the configuration-dependent inertia matrix.
- (C(q,\dot{q})\dot{q}) represents Coriolis and centrifugal effects.
- (G(q)) is the gravity vector.
- (	au) is the vector of joint torques.

**Outcome:** the final symbolic dynamic matrix of the six-DOF robot is obtained as part of the dynamic formulation. Numerical evaluation requires the complete physical inertial data of the links (masses, centres of mass, and inertia tensors).

## 5. MATLAB implementation

The repository includes the organized MATLAB implementation and the original submitted scripts.

| Area | Included material |
| --- | --- |
| Robot geometry | DH parameters and homogeneous transformation function |
| Kinematics | Forward and inverse kinematics |
| Jacobians | Geometric and differential Jacobian formulations |
| Workspace | Joint-space sampling and 3D workspace plotting |
| Singularities | Jacobian-based singularity analysis |
| Dynamics | Lagrangian and recursive Newton–Euler formulations |
| Simulation | Peter Corke Robotics Toolbox model and visualization |

## 6. Software and dependencies

- MATLAB
- Symbolic Math Toolbox
- Peter Corke Robotics Toolbox

The original source scripts are preserved in `matlab/original/`; the organized scripts are in `matlab/`. The original files are retained for traceability and are not represented as fully validated production software.

## 7. Repository structure

```text
advanced-robotics-fanuc-s420i/
├── README.md
├── EXTRACTION_NOTES.md
├── extraction_inventory.json
├── figures/
│   ├── robot_coordinate_frames.avif
│   ├── robot_workspace.avif
│   ├── peter_corke_environment.avif
│   └── FIGURE_INDEX.md
├── matlab/
│   ├── organized MATLAB scripts
│   └── original/
│       └── original submitted MATLAB files
└── source-extracted/
    └── code blocks extracted from the report
```
