%% Riccati-based linear-quadratic tracking for delayed teleoperation
% Tracks [sin(t); cos(t); sin(t); cos(t)] using a time-varying quadratic
% feedback matrix and affine tracking term. The historical filename is retained.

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
r = [sin(t);cos(t);sin(t);cos(t)];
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
f = zeros(4,1,N);
f(:,:,N) = -H*r(:,N);

for k = N-1:-1:1
    Pnext = P(:,:,k+1);
    fnext = f(:,:,k+1);
    P(:,:,k) = Pnext + Ts*(Q - Pnext*B*(R\B')*Pnext ...
        + Pnext*A + A'*Pnext);
    P(:,:,k) = 0.5*(P(:,:,k) + P(:,:,k)');

    f(:,:,k) = fnext + Ts*((A' - Pnext*B*(R\B'))*fnext ...
        - Q*r(:,k+1));
end
%%%%
P11 = P(1 ,1 ,:);
P12 = P(1,2,:);
P22 = P(2,2,:);
P11 = P11(:);
P12 = P12(:);
P22 = P22(:);
P33 = P(3,3,:);
P33 = P33(:);
P44 = P(4,4,:);
P44 = P44(:);
P13 = P(1,3,:);
P13 = P13(:);
P23 = P(2,3,:);
P23 = P23(:);
P34 = P(3,4,:);
P34 = P34(:);
P14 = P(1,4,:);
P14 = P14(:);
P24 = P(2,4,:);
P24 = P24(:);
plot(t ,P11, 'LineWidth' , 2);
grid on
hold on
plot(t ,P12, 'LineWidth' , 2);
grid on
hold on
plot(t ,P13, 'LineWidth' , 2);
grid on
hold on
plot(t ,P14, 'LineWidth' , 2);
grid on
hold on
plot(t ,P22, 'LineWidth' , 2);
grid on
hold on
plot(t ,P23, 'LineWidth' , 2);
grid on
hold on
plot(t ,P24, 'LineWidth' , 2);
grid on
hold on
plot(t ,P33, 'LineWidth' , 2);
grid on
hold on
plot(t ,P34, 'LineWidth' , 2);
grid on
hold on
plot(t ,P44, 'LineWidth' , 2);
grid on
legend('P11','P12','P13','P14','P22','P23','P24','P33','P34','P44')
xlabel('Iteration');
ylabel('P');
hold on
%%
x = zeros(4 , N) ; x(: , 1) = [1;-1;3;-3];
u = zeros(2 , N) ;
for i = 1:N-1
u(:,i) = -(R\(B'*(P(:,:,i)*x(:,i)+f(:,:,i))));
x(: , i+1) = x(: , i) + Ts*(A*x(: , i) + B*u(:,i));
end
figure(2) ;
subplot(221);
plot(t , r(1 , :) , t ,   x(1,:) , 'LineWidth' , 2);
grid on
xlabel('Iteration');
ylabel('X1');
legend('X1 ref' , 'X1')
figure(2) ;
subplot(222);
plot(t , r(2 , :) , t ,   x(2,:) , 'LineWidth' , 2);
grid on
xlabel('Iteration');
ylabel('X2');
legend('X2 ref' , 'X2')
figure(2) ;
subplot(223);
plot(t , r(3 , :) , t ,   x(3,:) , 'LineWidth' , 2);
grid on
xlabel('Iteration');
ylabel('X3');
legend('X3 ref' , 'X3')
figure(2) ;
subplot(224);
plot(t , r(4 , :) , t ,   x(4,:) , 'LineWidth' , 2);
grid on
xlabel('Iteration');
ylabel('X4');
legend('X4 ref' , 'X4')
figure(3)
plot(t ,u , 'LineWidth' , 2);
grid on
xlabel('Iteration');
ylabel('U');
legend('u1','u2')
%% Tracking objective
trackingError = x - r;
runningCost = 0;
for k = 1:N-1
    runningCost = runningCost + Ts*(trackingError(:,k)'*Q*trackingError(:,k) ...
        + u(:,k)'*R*u(:,k));
end
Jopt = 0.5*(runningCost + trackingError(:,N)'*H*trackingError(:,N));
% Optional alternative tracking weights for a separate tuning study:
% Q = 200*[1 0 0 0;0 2 0 0;0 0 3 0;0 0 0 4];
% R = [0.001 0;0 0.002];
