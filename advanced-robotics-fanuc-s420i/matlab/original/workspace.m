%% Sampled workspace of the FANUC S-420i
% Random joint-space sampling within the configured software limits.
% The resulting point cloud is a numerical sample, not a proof of complete
% workspace coverage or a manufacturer-validated reachability boundary.

clear; clc; close all;

L(1) = Link([0, 1.0, 0, -pi/2]);
L(1).qlim = [0, 2*pi];

L(2) = Link([0, 0, 0.95, 0]);
L(2).qlim = [0, 142*(pi/180)];
L(2).offset = -pi/2;

L(3) = Link([0, 0, 0.24, pi/2]);
L(3).qlim = [0, 135*(pi/180)];

L(4) = Link([0, 1.3, 0, -pi/2]);
L(4).qlim = [0, 600*(pi/180)];

L(5) = Link([0, 0, 0, pi/2]);
L(5).qlim = [0, 260*(pi/180)];

L(6) = Link([0, 0.2, 0, 0]);
L(6).qlim = [0, 720*(pi/180)];

Robot = SerialLink(L, 'name', 'FANUC S-420i');

nSamples = 5000;
rng(1, 'twister');
qSamples = zeros(nSamples, 6);
xyz = zeros(nSamples, 3);

for joint = 1:6
    qMin = Robot.qlim(joint, 1);
    qMax = Robot.qlim(joint, 2);
    qSamples(:, joint) = qMin + (qMax - qMin)*rand(nSamples, 1);
end

for k = 1:nSamples
    T = Robot.fkine(qSamples(k, :));
    if isnumeric(T)
        xyz(k, :) = T(1:3, 4).';
    else
        xyz(k, :) = T.t(:).';
    end
end

figure('Name', 'FANUC S-420i sampled workspace');
scatter3(xyz(:,1), xyz(:,2), xyz(:,3), 8, 'filled');
grid on;
axis equal;
xlabel('X');
ylabel('Y');
zlabel('Z');
title('Sampled end-effector workspace');

save('fanuc_s420i_workspace_samples.mat', 'qSamples', 'xyz');
