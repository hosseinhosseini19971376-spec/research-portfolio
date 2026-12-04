# Supplementary and Legacy MATLAB Scripts

The scripts in this directory are additional analyses. The maintained kinematics and dynamics entry points are in the parent `matlab/` directory. These supplementary files should not be treated as a single validated simulation suite.

| File | Purpose | Important qualification |
|---|---|---|
| `Inverse.m` | Symbolic inverse-kinematics derivation | Includes a wrist-centre subproblem, but a numerical spot-check did not recover the test joint angles for the configured DH chain; do not use as a validated solver |
| `Rot_rep.m` | XYZ, ZYZ, angle-axis, and quaternion orientation representations | Angle-axis and scalar-first quaternion expressions need branch-safe handling near zero and 180° rotations |
| `Singularities.m` | Correctly named entry point for symbolic singularity analysis | Calls the retained legacy implementation |
| `Sinularities.m` | Legacy symbolic Jacobian singularity equation | Solving a six-variable symbolic determinant equation can be computationally expensive; use the parent numerical scan for sampled screening |
| `end_position.m` | Symbolic end-effector position | Supplementary forward-kinematics expression |
| `forward.m` | Legacy graphical robot demonstration | This is a separate SCARA-style demo that depends on external `ncgr_*` / `cgr_*` functions; it is not the FANUC S-420i model |
| `mycode.m` | Earlier combined kinematics and dynamics analysis | Retained for reference; prefer the organized scripts in the parent directory |
| `oyler.m` | Modified-DH recursive point-mass dynamics derivation | Simplified formulation without full rigid-body inertia tensors |
| `path_sim_6DOF.m` | Joint-space sweep and sampled singularity screening | The simultaneous joint sweep is not a Cartesian path planner |
| `workspace.m` | Reproducible random sampling of end-effector positions | Uses 5,000 joint samples; this is a point-cloud estimate, not exhaustive workspace coverage |

The standard-DH scripts in the parent directory and the modified-DH formulation in `oyler.m` / `06_newton_euler_dynamics.m` use different parameter layouts. Do not copy parameter arrays between conventions without the corresponding transformation conversion.

The robot link dimensions, joint limits, and physical inertial parameters remain subject to confirmation against manufacturer documentation. No physical robot validation is claimed.
