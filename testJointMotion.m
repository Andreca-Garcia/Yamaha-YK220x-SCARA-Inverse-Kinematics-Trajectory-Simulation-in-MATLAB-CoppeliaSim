
clc;
clear;
close all;

% Test 1: All joints at zero
figure;
drawYK220x(0,0,0,0);
title('All Joints at Zero');
view(3);
camlight;
lighting gouraud;

% Test 2: Joint 1 rotates 45 degrees
figure;
drawYK220x(pi/4,0,0,0);
title('Joint 1: 45 Degrees');
view(3);
camlight;
lighting gouraud;

% Test 3: Joint 2 rotates 45 degrees
figure;
drawYK220x(0,pi/4,0,0);
title('Joint 2: 45 Degrees');
view(3);
camlight;
lighting gouraud;

% Test 4: Joint 4 rotates 90 degrees
figure;
drawYK220x(0,0,pi/2,0);
title('Joint 4: 90 Degrees');
view(3);
camlight;
lighting gouraud;

% Test 5: Vertical joint moves 20 mm
figure;
drawYK220x(0,0,0,0.02);
title('Vertical Joint: 20 mm');
view(3);
camlight;
lighting gouraud;
