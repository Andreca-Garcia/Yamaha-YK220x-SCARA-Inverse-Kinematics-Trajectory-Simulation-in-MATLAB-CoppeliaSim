



% matlab bugging only shows me 5-n 
clc;close all;

% Part 2
L1 = 0.111;
L2 = 0.109;

theta1 = deg2rad(30);
theta2 = deg2rad(-60);
theta4 = deg2rad(20);
d3 = 0.08;

x = L1*cos(theta1)+L2*cos(theta1+theta2);
y = L1*sin(theta1)+L2*sin(theta1+theta2);
z = 0.105-d3;
psi = theta1+theta2+theta4;

solutions = inverseYK220x(x,y,z,psi);

disp('Original Joint Variables:');
disp([theta1 theta2 theta4 d3]);

disp('Inverse Kinematics Solutions:');
disp(solutions);

for k = 1:2

    t1 = solutions(k,1);
    t2 = solutions(k,2);
    t4 = solutions(k,3);
    d = solutions(k,4);

    xcheck = L1*cos(t1)+L2*cos(t1+t2);
    ycheck = L1*sin(t1)+L2*sin(t1+t2);
    zcheck = 0.105-d;
    psicheck = t1+t2+t4;

    fprintf('\nSolution %d\n',k);
    fprintf('Position error: %.10e m\n', ...
        norm([xcheck-x,ycheck-y,zcheck-z]));

    fprintf('Orientation error: %.10e rad\n', ...
        abs(atan2(sin(psicheck-psi),cos(psicheck-psi))));

end

% To verify my inverse kinematics function, I first selected a known joint 
% configuration of theta 1 = 30deg, theta 2 = -60deg, theta 4 = 20deg, and d3 = 0.08 m. I used the
% forward kinematics equations to calculate the corresponding end-effector
% position and orientation. I then entered these values into my inverse 
% kinematics function to determine the possible joint configurations.
% 
% The function returned two solutions, representing the two possible elbow 
% configurations. The second solution successfully recovered the original 
% joint values, while the first solution produced an alternative 
% configuration. I verified both solutions by substituting their joint
% values back into the forward kinematics equations. The position errors were
% approximately zero, and the orientation error was approximately 5.55 × 10^-17
% radians for both solutions. These results confirm that my inverse kinematics 
% function correctly calculates both configurations that achieve the 
% desired end-effector pose. Below is the visual guide as at first I did
% not see it too well.

%% Compareing both configs


L1 = 0.111;
L2 = 0.109;

theta1 = deg2rad(30);
theta2 = deg2rad(-60);
theta4 = deg2rad(20);
d3 = 0.08;

x = L1*cos(theta1)+L2*cos(theta1+theta2);
y = L1*sin(theta1)+L2*sin(theta1+theta2);
z = 0.105-d3;
psi = theta1+theta2+theta4;

solutions = inverseYK220x(x,y,z,psi);

figure;

for k = 1:2

    t1 = solutions(k,1);
    t2 = solutions(k,2);
    t4 = solutions(k,3);
    d = solutions(k,4);

    subplot(2,2,k);
    drawYK220x(t1,t2,t4,d);
    axis equal;
    grid on;
    view(3);
    camlight;
    lighting gouraud;

    if k == 1
        title('Configuration 1: Elbow Up');
    else
        title('Configuration 2: Elbow Down');
    end

    subplot(2,2,k+2);
    drawYK220x(t1,t2,t4,d);
    axis equal;
    grid on;
    view(2);

    if k == 1
        title('Configuration 1: Top View');
    else
        title('Configuration 2: Top View');
    end

    xlabel('X (m)');
    ylabel('Y (m)');

end

sgtitle('YK220x Inverse Kinematics Configurations');
