%% FANUC S-420i — recursive Newton-Euler dynamics interface
% Numerical torque evaluation requires physically consistent link masses,
% center-of-mass vectors, and inertia tensors for all six links.
%
% Required variables:
%   Robot : SerialLink model from 02_peter_corke_robot_model.m
%   q     : 1x6 joint positions [rad]
%   qd    : 1x6 joint velocities [rad/s]
%   qdd   : 1x6 joint accelerations [rad/s^2]
%
% Populate Robot.links(i).m, .r, and .I before evaluating:
% tau = Robot.rne(q, qd, qdd);
