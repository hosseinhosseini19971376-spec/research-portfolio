function cineq = manipulatorIneqConFcn(X,U,e,data)
% Nonlinear MPC inequality constraint enforcing the passivity condition.
rho=0.1;
u=getPassivityInput(X(1,:)',U(1,:)');
X3=X(2,3); % q1dot
X4=X(2,4); % q2dot
cineq=X3.*u(1)+X4.*u(2)+rho*(X3.^2+X4.^2);
end
