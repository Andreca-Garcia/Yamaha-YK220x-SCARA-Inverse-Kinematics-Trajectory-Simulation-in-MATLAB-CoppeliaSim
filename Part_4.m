
clc;
clear;
close all;

waypointTimes = [0 0.5 3 4 5 6 7 8 8.5 11.5 12 14 ...
                 14.5 15.5 16.5 17 18 18.5 19 19.5 ...
                 20 22 23 24];

waypoints = [
    0.08  0.10   0.02   0;
    0.08  0.10   0      0;
    0.14  0.10   0      0;
    0.14  0.08   0     -pi/2;
    0.12  0.06   0     -3*pi/2;
    0.10  0.06   0     -pi;
    0.08  0.08   0      3*pi/2;
    0.08  0.10   0      pi/2;
    0.08  0.10   0.02   pi/2;
    0.08  0.04   0.02   0;
    0.08  0.04   0      0;
    0.12  0.04   0      0;
    0.11  0.04   0     -pi/4;
    0.12  0.02   0     -3*pi/4;
    0.11  0      0      0;
    0.11  0      0.02   0;
    0.08 -0.02   0.02   0;
    0.08 -0.02   0      0;
    0.14 -0.05   0      0;
    0.08 -0.08   0     -pi/2;
    0.08 -0.08   0.02  -pi/2;
    0.11 -0.035  0.02   pi/2;
    0.11 -0.035  0      pi/2;
    0.11 -0.065  0      pi
];

trajectory = [];

for i = 1:length(waypointTimes)-1

    ta = waypointTimes(i);
    tb = waypointTimes(i+1);

    ra = waypoints(i,:);
    rb = waypoints(i+1,:);

    va = zeros(1,4);
    vb = zeros(1,4);

    C = cubicPolynomial(ta,ra,va,tb,rb,vb);

    nSteps = round((tb-ta)/0.1);
    t = linspace(ta,tb,nSteps+1)';

    if i > 1
        t = t(2:end);
    end

    T = [ones(length(t),1), t, t.^2, t.^3];

    positions = T*C;

    trajectory = [trajectory; t positions];

end

time = trajectory(:,1);
x = trajectory(:,2);
y = trajectory(:,3);
z = trajectory(:,4);
psi = trajectory(:,5);

disp('Task-Space Trajectory Generated');
fprintf('Number of waypoints: %d\n',length(waypointTimes));
fprintf('Number of trajectory samples: %d\n',length(time));
fprintf('Sampling interval: 0.1 seconds\n');

figure;

subplot(4,1,1);
plot(time,x,'b','LineWidth',1.5);
hold on;
plot(waypointTimes,waypoints(:,1),'rx','MarkerSize',8,'LineWidth',2);
grid on;
ylabel('X (m)');
title('Task-Space Trajectory');
legend('Trajectory','Waypoints');

subplot(4,1,2);
plot(time,y,'b','LineWidth',1.5);
hold on;
plot(waypointTimes,waypoints(:,2),'rx','MarkerSize',8,'LineWidth',2);
grid on;
ylabel('Y (m)');

subplot(4,1,3);
plot(time,z,'b','LineWidth',1.5);
hold on;
plot(waypointTimes,waypoints(:,3),'rx','MarkerSize',8,'LineWidth',2);
grid on;
ylabel('Z (m)');

subplot(4,1,4);
plot(time,psi,'b','LineWidth',1.5);
hold on;
plot(waypointTimes,waypoints(:,4),'rx','MarkerSize',8,'LineWidth',2);
grid on;
xlabel('Time (s)');
ylabel('\psi (rad)');

figure;

plot3(x,y,z,'b','LineWidth',1.5);
hold on;
plot3(waypoints(:,1),waypoints(:,2),waypoints(:,3), ...
      'rx','MarkerSize',9,'LineWidth',2);

grid on;
axis equal;
xlabel('X (m)');
ylabel('Y (m)');
zlabel('Z (m)');
title('3D Task-Space Trajectory');
legend('Trajectory','Waypoints');
view(3);

function C = cubicPolynomial(ta,ra,va,tb,rb,vb)

ra = ra(:);
va = va(:);
rb = rb(:);
vb = vb(:);

if numel(ra) ~= numel(va) || ...
   numel(ra) ~= numel(rb) || ...
   numel(ra) ~= numel(vb)
    error('Displacement and velocity vectors must have matching sizes.');
end

A = [1 ta ta^2 ta^3;
     0 1 2*ta 3*ta^2;
     1 tb tb^2 tb^3;
     0 1 2*tb 3*tb^2];

B = [ra.'; va.'; rb.'; vb.'];

C = A\B;

end

save('Part4_Trajectory.mat','time','x','y','z','psi');