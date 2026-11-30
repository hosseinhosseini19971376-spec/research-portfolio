# Optimal-Control Model Notes

The teleoperation example assembles the two robots’ dynamics and their delayed coupling into a single state-space model. Finite-horizon dynamic programming then works backward from the terminal cost before simulating the resulting state and input trajectories.

The tracking example follows a sinusoidal reference. The bounded-input example uses a Pontryagin formulation to account for actuator limits. The Euler function provides derivatives for state, costate and accumulated input energy and requires an enclosing Simulink model for integration.

[Compare the examples](README.md)
