% Part_7_Validation.m
clc;
clear;
close all;

% Load the validation data recorded by CoppeliaSim
data = readtable('CoppeliaSim_Validation.csv');

t     = data.t;
x_sim = data.x_sim;
y_sim = data.y_sim;
z_sim = data.z_sim;

x_mat = data.x_mat;
y_mat = data.y_mat;
z_mat = data.z_mat;
err_m = data.err_m;

max_err  = max(err_m);
mean_err = mean(err_m);
rmse_err = sqrt(mean(err_m.^2));

fprintf('Total samples compared: %d\n', height(data));
fprintf('Maximum 3D Position Error: %.6e m (%.4f mm)\n', max_err, max_err*1000);
fprintf('Mean 3D Position Error:    %.6e m (%.4f mm)\n', mean_err, mean_err*1000);
fprintf('RMSE 3D Position Error:    %.6e m (%.4f mm)\n', rmse_err, rmse_err*1000);

figure('Name', 'CoppeliaSim vs MATLAB 3D Path', 'Color', 'w');
plot3(x_mat, y_mat, z_mat, 'b-', 'LineWidth', 2);
hold on;
plot3(x_sim, y_sim, z_sim, 'r--', 'LineWidth', 1.8);
grid on;
axis equal;
view(3);

xlabel('X (m)');
ylabel('Y (m)');
zlabel('Z (m)');
title('End-Effector Path Comparison: MATLAB vs. CoppeliaSim');
legend('MATLAB Theoretical Path', 'CoppeliaSim Simulated Path', 'Location', 'best');

figure('Name', 'Tracking Error Analysis', 'Color', 'w');

subplot(2, 1, 1);
plot(t, (x_sim - x_mat)*1000, 'r', 'LineWidth', 1.2); hold on;
plot(t, (y_sim - y_mat)*1000, 'g', 'LineWidth', 1.2);
plot(t, (z_sim - z_mat)*1000, 'b', 'LineWidth', 1.2);
grid on;
ylabel('Axis Error (mm)');
title('Component-Wise & Total 3D Position Error');
legend('\DeltaX', '\DeltaY', '\DeltaZ', 'Location', 'best');

subplot(2, 1, 2);
plot(t, err_m*1000, 'k', 'LineWidth', 1.5);
grid on;
xlabel('Trajectory Time (s)');
ylabel('Total 3D Error (mm)');
legend('Euclidean Error ||p_{sim} - p_{mat}||', 'Location', 'best');
