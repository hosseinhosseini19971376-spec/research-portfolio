%% Riccati LQR with box-saturated control inputs
% Applies componentwise actuator saturation to the unconstrained Riccati
% feedback. This is a practical saturated-LQR approximation, not an exact
% solution of the full constrained two-point boundary-value problem.

clc;
clear;
close all;
%%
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
Am = [0 1;0 -bm/Jm];
Bm = [0;1/Jm];
Cm = [1;0];
As = [0 1;0 -bs/Js];
Bs = [0;1/Js];
Cs = [1;0];
Ts = 0.001;
Tf = 10;
t = 0:Ts:Tf ;
N = numel(t);
H = [1 0 0 0;0 2 0 0;0 0 3 0;0 0 0 4];
Q = [1 0 0 0;0 2 0 0;0 0 3 0;0 0 0 4];
R = [1 0;0 2];
M = inv(eye(2) - td * td * Bm * (Rm + G2 * Ks) * Bs * Rs);
S = inv(eye(2) - td * td * Bs * Rs * Bm * (Rm + G2 * Ks));
A11 = M * (Am + Bm * Km - td * Bm * (Rm + G2 * Ks) * Bs * Rs);
A12 = M * (Bm * (Rm + G2 * Ks) - td * Bm * (Rm + G2 * Ks) * (As + Bs * Ks));
A21 = S * (Bs * Rs - td * Bs * Rs * (Am + Bm * Km));
A22 = S * (As + Bs * Ks - td * Bs * Rs * Bm * (Rm + G2 * Ks));
B11 = -M * td * Bm * (Rm + G2 * Ks) * Bs;
B12 = M * Bm;
B21 = S * Bs;
B22 = -S * td * Bs * Rs * Bm;
A = [A11 A12;A21 A22];
B = [B11 B12;B21 B22];
P = zeros(4,4,N);
P(:,:,N) = H;
for k = N-1:-1:1
    Pnext = P(:,:,k+1);
    P(:,:,k) = Pnext + Ts*(Q - Pnext*B*(R\B')*Pnext ...
        + Pnext*A + A'*Pnext);
    P(:,:,k) = 0.5*(P(:,:,k) + P(:,:,k)');
end

%% Forward simulation with box-saturated Riccati feedback
x = zeros(4,N);
x(:,1) = [1;-1;3;-3];
u = zeros(2,N);
uMin = [-0.1;-0.1];
uMax = [0.1;0.1];

for i = 1:N-1
    uUnconstrained = -(R\(B'*P(:,:,i)*x(:,i)));
    u(:,i) = min(max(uUnconstrained,uMin),uMax);
    x(:,i+1) = x(:,i) + Ts*(A*x(:,i) + B*u(:,i));
end

figure(2) ;
subplot(211);
plot(t ,x , 'LineWidth' , 2);
grid on
xlabel('Iteration');
ylabel('X');
legend('X1' , 'X2','X3' , 'X4')
subplot(212);
plot(t ,u , 'LineWidth' , 2);
grid on
xlabel('Iteration');
ylabel('U');
legend('u1','u2')
%% Finite-horizon objective
runningCost = 0;
for k = 1:N-1
    runningCost = runningCost + Ts*(x(:,k)'*Q*x(:,k) + u(:,k)'*R*u(:,k));
end
Jopt = 0.5*(runningCost + x(:,N)'*H*x(:,N));
