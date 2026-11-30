# FANUC S-420i Model Parameters and Assumptions

## Denavit–Hartenberg geometry

| Joint| a | alpha | d | theta |
|---:|---:|---:|---:|---|
| 1 | 0 | -90 deg | 1.0 | q1 |
| 2 | 0.95 | 0 deg | 0 | q2 - 90 deg |
| 3 | 0.24 | 90 deg | 0 | q3 |
| 4 | 0 | -90 deg | 1.3 | q4 |
| 5 | 0 | 90 deg | 0 | q5 |
| 6 | 0 | 0 deg | 0.2 | q6 |

The length unit for the tabulated offsets is unspecified. Use consistent units before interpreting distances or computing torques.

## Interpreting the model

- **Joint limits.** The example home pose uses −π/4 for each joint, outside the listed joint limits. A forward-kinematics calculation can still return a pose. Check limits before treating a configuration as physically reachable.
- **Joint conventions.** The descriptions of joints 2 and 3 and their Robotics Toolbox definitions disagree about the joint type. Confirm the intended convention against the robot manual before using the model for numerical predictions.
- **Workspace and singularities.** The workspace figure shows sampled tool positions. The singularity scan checks the Jacobian determinant on a joint grid. These outputs answer different questions.
- **Dynamics.** Link masses, centers of mass and inertia tensors remain symbolic. The recursive Newton–Euler example uses point-mass forces and omits the full rotational inertia contribution.

[Return to the project](README.md)
