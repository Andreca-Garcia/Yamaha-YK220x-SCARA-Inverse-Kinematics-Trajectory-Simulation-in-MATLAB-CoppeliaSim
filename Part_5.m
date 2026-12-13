
clc;
clear;
close all;

load('Part4_Trajectory.mat');

jointTrajectory = zeros(length(time),4);

for i = 1:length(time)

    solutions = inverseYK220x(x(i),y(i),z(i),psi(i));

    if any(isnan(solutions(:)))
        error('No IK solution at time %.2f seconds.',time(i));
    end

    if i == 1

        jointTrajectory(i,:) = solutions(1,:);

    else

        previous = jointTrajectory(i-1,:);

        adjustedSolutions = zeros(2,4);

        for j = 1:2

            differences = solutions(j,:) - previous;

            differences(1:3) = atan2(sin(differences(1:3)), ...
                                     cos(differences(1:3)));

            adjustedSolutions(j,:) = previous + differences;

        end

        movement1 = norm(adjustedSolutions(1,:) - previous);
        movement2 = norm(adjustedSolutions(2,:) - previous);

        if movement1 <= movement2
            jointTrajectory(i,:) = adjustedSolutions(1,:);
        else
            jointTrajectory(i,:) = adjustedSolutions(2,:);
        end

    end

end

theta1 = jointTrajectory(:,1);
theta2 = jointTrajectory(:,2);
theta4 = jointTrajectory(:,3);
d3 = jointTrajectory(:,4);

fprintf('\nJoint-Space Trajectory Generated\n');
fprintf('Total samples: %d\n',length(time));

disp('First 5 joint configurations:');
disp(jointTrajectory(1:5,:));

disp('Last 5 joint configurations:');
disp(jointTrajectory(end-4:end,:));

save('Part5_JointTrajectory.mat','time','jointTrajectory', ...
     'theta1','theta2','theta4','d3');

figure;

subplot(4,1,1);
plot(time,theta1,'b','LineWidth',1.5);
grid on;
ylabel('\theta_1 (rad)');
title('Joint-Space Trajectory');

subplot(4,1,2);
plot(time,theta2,'b','LineWidth',1.5);
grid on;
ylabel('\theta_2 (rad)');

subplot(4,1,3);
plot(time,theta4,'b','LineWidth',1.5);
grid on;
ylabel('\theta_4 (rad)');

subplot(4,1,4);
plot(time,d3,'b','LineWidth',1.5);
grid on;
ylabel('d_3 (m)');
xlabel('Time (s)');


fprintf('\n JOINT TRAJECTORY CHECK: \n');

fprintf('Theta 1 range: %.4f to %.4f rad\n',min(theta1),max(theta1));
fprintf('Theta 2 range: %.4f to %.4f rad\n',min(theta2),max(theta2));
fprintf('Theta 4 range: %.4f to %.4f rad\n',min(theta4),max(theta4));
fprintf('D3 range: %.4f to %.4f m\n',min(d3),max(d3));

fprintf('\nMaximum change between samples:\n');
fprintf('Theta 1: %.4f rad\n',max(abs(diff(theta1))));
fprintf('Theta 2: %.4f rad\n',max(abs(diff(theta2))));
fprintf('Theta 4: %.4f rad\n',max(abs(diff(theta4))));
fprintf('D3: %.4f m\n',max(abs(diff(d3))));