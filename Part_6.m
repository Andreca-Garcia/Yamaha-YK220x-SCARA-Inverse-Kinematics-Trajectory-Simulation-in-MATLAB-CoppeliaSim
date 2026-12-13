clc;
clear;
close all;

load('Part4_Trajectory.mat');
load('Part5_JointTrajectory.mat');

figure('Name', 'YK220x Multi-View Animation', 'Color', [0.94 0.94 0.94], 'Position', [100 100 1100 600]);

ax1 = subplot(2, 2, [1 3]);
plot3(ax1, x, y, z, 'b-', 'LineWidth', 1.5);
hold(ax1, 'on'); grid(ax1, 'on');
set(ax1, 'Color', 'w');
title(ax1, '3D Front-Isometric View');
xlabel(ax1, 'X (m)'); ylabel(ax1, 'Y (m)'); zlabel(ax1, 'Z (m)');
view(ax1, 130, 35);

ax2 = subplot(2, 2, 2);
plot3(ax2, x, y, z, 'b-', 'LineWidth', 1.5);
hold(ax2, 'on'); grid(ax2, 'on');
set(ax2, 'Color', 'w');
title(ax2, 'Top-Down View (Robot Perspective)');
xlabel(ax2, 'X (m)'); ylabel(ax2, 'Y (m)');
view(ax2, -90, 90);

ax3 = subplot(2, 2, 4);
plot3(ax3, x, y, z, 'b-', 'LineWidth', 2);
hold(ax3, 'on'); grid(ax3, 'on');
set(ax3, 'Color', 'w');
title(ax3, 'Over-the-Shoulder View (Workspace)');
xlabel(ax3, 'X (m)'); ylabel(ax3, 'Y (m)'); zlabel(ax3, 'Z (m)');
view(ax3, -80, 55);

for ax = [ax1, ax2]
    xlim(ax, [-0.20, 0.25]);
    ylim(ax, [-0.20, 0.25]);
    zlim(ax, [-0.05, 0.50]);
    daspect(ax, [1 1 1]);
    axis(ax, 'manual');
    axis(ax, 'vis3d');
    camlight(ax, 'headlight');
    lighting(ax, 'gouraud');
end

xlim(ax3, [0.05, 0.17]);
ylim(ax3, [-0.11, 0.13]);
zlim(ax3, [-0.01, 0.12]);
daspect(ax3, [1 1 1]);
axis(ax3, 'manual');
axis(ax3, 'vis3d');
camlight(ax3, 'headlight');
lighting(ax3, 'gouraud');

allAxes = [ax1, ax2, ax3];


for i = 1:length(time)
    axes(ax1);
    drawYK220x(theta1(i), theta2(i), theta4(i), d3(i));
    
    xlim(ax1, [-0.20, 0.25]);
    ylim(ax1, [-0.20, 0.25]);
    zlim(ax1, [-0.05, 0.50]);
    

    robotParts = findobj(ax1, 'Type', 'Patch');
    set(robotParts, 'EdgeColor', 'none', ...
                    'FaceLighting', 'gouraud', ...
                    'AmbientStrength', 0.45, ...
                    'DiffuseStrength', 0.8, ...
                    'SpecularStrength', 0.3);
    
    topDownParts = copyobj(robotParts, ax2);
    blueLink = findobj(topDownParts, 'FaceColor', [0 0 1]);
    set(blueLink, 'FaceAlpha', 0.35);
    
    closeUpParts = copyobj(robotParts, ax3);
    set(closeUpParts, 'FaceAlpha', 0.35);
    
    pause(0.05);
    
    if i < length(time)
        delete(findobj(allAxes, 'Type', 'Patch'));
    end
end
