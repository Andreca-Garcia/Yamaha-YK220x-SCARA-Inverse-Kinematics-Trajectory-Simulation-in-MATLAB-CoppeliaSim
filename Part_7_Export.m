clc; clear;
load('Part4_Trajectory.mat');
load('Part5_JointTrajectory.mat');

% Save [time, theta1(rad), theta2(rad), d3(m), theta4(rad), x_mat, y_mat, z_mat]
exportData = [time, theta1, theta2, d3, theta4, x, y, z];
writematrix(exportData, 'YK220x_Trajectory.csv');
disp('Exported YK220x_Trajectory.csv successfully.');
