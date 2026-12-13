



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

fprintf(['Discussion:\n' ...
         'To verify my inverse kinematics function, I selected a known joint\n' ...
         'configuration of theta1 = 30 deg, theta2 = -60 deg, theta4 = 20 deg, and d3 = 0.08 m.\n' ...
         'I used the forward kinematics equations to calculate the corresponding end-effector\n' ...
         'position and orientation, and entered these values into inverseYK220x.\n\n' ...
         'The function returned two solutions representing the two possible elbow\n' ...
         'configurations. Solution 2 recovered the original joint values, while Solution 1\n' ...
         'produced the alternative elbow configuration. Substituting both solutions back\n' ...
         'into the forward kinematics equations yielded a position error of ~0 m and an\n' ...
         'orientation error of ~5.55e-17 rad, confirming the function is accurate.\n']);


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
    camlight;
    lighting gouraud;
    
    if k == 1
        title('Configuration 1: Top View');
    else
        title('Configuration 2: Top View');
    end

    xlabel('X (m)');
    ylabel('Y (m)');

end

sgtitle('YK220x Inverse Kinematics Configurations');
