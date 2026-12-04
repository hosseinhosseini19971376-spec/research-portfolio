%% Finite-horizon dynamic programming for delayed teleoperation
% Builds the delayed master-slave continuous-time model, discretizes it
% with a zero-order hold, and solves the finite-horizon discrete LQR problem.

clc;
clear;
close all;

%% Master/slave plant and delay-compensation parameters
Jm = 1.5; bm = 11;
Js = 2; bs = 15;
ke = 100; be = 1;
kf = 0.1;
td = 0.1;
Km = [-192.71 -21.32];
Ks = [-227.25 -29.894];
Rs = [-13.157 -0.13];
G2 = 1.315;
Rm = [kf*ke kf*be];

Am = [0 1; 0 -bm/Jm];
Bm = [0; 1/Jm];
As = [0 1; 0 -bs/Js];
Bs = [0; 1/Js];

%% Time horizon and continuous-time cost weights
Ts = 0.001;
Tf = 0.1;
t = 0:Ts:Tf;
N = numel(t);

Q = diag([1 2 3 4]);
R = diag([1 2]);
H = diag([1 2 3 4]);

%% Delayed coupled continuous-time state-space matrices
M = (eye(2) - td^2*Bm*(Rm + G2*Ks)*Bs*Rs)  eye(2);
S = (eye(2) - td^2*Bs*Rs*Bm*(Rm + G2*Ks))  eye(2);

A11 = M*(Am + Bm*Km - td*Bm*(Rm + G2*Ks)*Bs*Rs);
A12 = M*(Bm*(Rm + G2*Ks) - td*Bm*(Rm + G2*Ks)*(As + Bs*Ks));
A21 = S*(Bs*Rs - td*Bs*Rs*(Am + Bm*Km));
A22 = S*(As + Bs*Ks - td*Bs*Rs*Bm*(Rm + G2*Ks));
B11 = -M*td*Bm*(Rm + G2*Ks)*Bs;
B12 = M*Bm;
B21 = S*Bs;
B22 = -S*td*Bs*Rs*Bm;

A = [A11 A12; A21 A22];
B = [B11 B12; B21 B22];

%% Exact zero-order-hold discretization
nx = size(A,1);
nu = size(B,2);
augmented = [A B; zeros(nu,nx+nu)];
augmentedDiscrete = expm(augmented*Ts);
Ad = augmentedDiscrete(1:nx,1:nx);
Bd = augmentedDiscrete(1:nx,nx+1:nx+nu);

% Approximate the continuous running cost over one sample interval.
Qd = Q*Ts;
Rd = R*Ts;

%% Backward finite-horizon Riccati recursion
P = zeros(nx,nx,N);
F = zeros(nu,nx,N-1);
P(:,:,N) = H;

for k = N-1:-1:1
    G = Rd + Bd'*P(:,:,k+1)*Bd;
    F(:,:,k) = -(G  (Bd'*P(:,:,k+1)*Ad));
    P(:,:,k) = Qd + Ad'*P(:,:,k+1)*Ad ...
        + Ad'*P(:,:,k+1)*Bd*F(:,:,k);
    P(:,:,k) = 0.5*(P(:,:,k) + P(:,:,k)');
end

%% Forward state and input simulation
x = zeros(nx,N);
x(:,1) = [1;1;1;1];
u = zeros(nu,N-1);

for k = 1:N-1
    u(:,k) = F(:,:,k)*x(:,k);
    x(:,k+1) = Ad*x(:,k) + Bd*u(:,k);
end

figure(1);
subplot(2,1,1);
plot(t,x,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('State');
legend('x_1','x_2','x_3','x_4','Location','best');

subplot(2,1,2);
stairs(t(1:end-1),u','LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Control input');
legend('u_1','u_2','Location','best');

%% Finite-horizon objective
runningCost = 0;
for k = 1:N-1
    runningCost = runningCost + x(:,k)'*Qd*x(:,k) + u(:,k)'*Rd*u(:,k);
end
Jopt = 0.5*(runningCost + x(:,N)'*H*x(:,N));
