# FANUC S-420i Robot Modeling: Workspace, Kinematics, and Joint Dynamics

This MATLAB study links the six joint angles of an industrial robot to the position and orientation of its tool. Its main visual result is a map of reachable tool positions. A second part derives how joint motion and gravity contribute to the torque required at each joint.

## From joint angles to tool position

![Local coordinate frames on the FANUC S-420i](figures/robot_coordinate_frames.avif)

Each joint has its own coordinate frame. Chaining the six Denavit–Hartenberg transformations gives the tool pose for a chosen set of joint angles. Inverse kinematics works back from a desired pose to joint angles. The Jacobian relates joint speeds to tool motion and identifies configurations where the tool loses a direction of instantaneous motion.

## Reading the workspace

![Sampled tool positions for the six-axis arm](figures/robot_workspace.avif)

Each point represents a tool position for one sampled joint configuration. Together they outline the arm’s reach. The plot shows position only: reaching a point with a specified tool orientation is a separate inverse-kinematics question.

![Simulated arm and sample tool path](figures/peter_corke_environment.avif)

The Robotics Toolbox view shows a particular path in relation to the arm and its joint axes.

## Joint torques

The symbolic model separates inertia, velocity-dependent forces and gravity:

$$
M(q)\ddot q + C(q,\dot q)\dot q + G(q) = \tau .
$$

Here $q$ contains the six joint angles and $\tau$ contains the joint torques. Evaluating those torques numerically requires link masses, centers of mass and inertia tensors. The dynamics examples include Lagrangian and recursive Newton–Euler formulations. The latter uses a point-mass approximation.

**Software** · MATLAB, Symbolic Math Toolbox and Peter Corke’s Robotics Toolbox.

[MATLAB implementations](matlab/) · [Model parameters and assumptions](EXTRACTION_NOTES.md)
