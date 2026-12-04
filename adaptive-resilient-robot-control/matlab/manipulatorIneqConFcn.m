function cineq = manipulatorIneqConFcn(X,U,e,data)
% Inequality constraint function to enforce passivity constraint for the
% two-link robot manipulator example. The states x are joint angles and
% velocities. The control input is the torque tau.

% Copyright 2021 The MathWorks, Inc.

%%
% Passivity gain
rho = 0.1;

% Passivity input
u = getPassivityInput(X(1,:)',U(1,:)');

% Passivity constraint
X3 = X(2,3); % q1dot
X4 = X(2,4); % q2dot
cineq = X3.*nu(1) + X4.*nu(2) + rho*(X3.^2 + X4.^2);

end