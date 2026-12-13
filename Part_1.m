% Part_1
clc; clear all;
function h = drawYK220x(theta1,theta2,theta3,d)

persistent Base Base_f Link1 Link1_f Link2 Link2_f Link3 Link3_f

if isempty(Base)
    [Base,Base_f,n,c,stltitle] = stlread('Yk220x_Base.STL');
    [Link1,Link1_f,n,c,stltitle] = stlread('Yk220x_Link1.STL');
    [Link2,Link2_f,n,c,stltitle] = stlread('Yk220x_Link2.STL');
    [Link3,Link3_f,n,c,stltitle] = stlread('Yk220x_Link3.STL');
end

Base_v = Base';

Link1_v = trans(0,0,0.149)*rotz(theta1)* ...
    [Link1,ones(length(Link1),1)]';

Link2_v = trans(0,0,0.149)*rotz(theta1)* ...
    trans(0.111,0,0.022)*rotz(theta2)* ...
    [Link2,ones(length(Link2),1)]';

Link3_v = trans(0,0,0.149)*rotz(theta1)* ...
    trans(0.111,0,0.022)*rotz(theta2)* ...
    trans(0.109,0,-0.039-d)*rotz(theta3)* ...
    [Link3,ones(length(Link3),1)]';

hold on;

h(1) = patch('Faces',Base_f,'Vertices',Base_v', ...
    'EdgeColor','None','FaceColor',[1 0 0]);

h(2) = patch('Faces',Link1_f,'Vertices',Link1_v(1:3,:)', ...
    'EdgeColor','none','FaceColor',[0 1 0]);

h(3) = patch('Faces',Link2_f,'Vertices',Link2_v(1:3,:)', ...
    'EdgeColor','none','FaceColor',[0 0 1]);

h(4) = patch('Faces',Link3_f,'Vertices',Link3_v(1:3,:)', ...
    'EdgeColor','none','FaceColor',[1 0 1]);
% changed the 'k' to none bc I didn't like the effect

axis equal;
grid on;
view(3);
xlabel('X (m)');
ylabel('Y (m)');
zlabel('Z (m)');

end

function T = trans(x,y,z)
T = [1 0 0 x;
     0 1 0 y;
     0 0 1 z;
     0 0 0 1];
end

function R = rotz(theta)
R = [cos(theta) -sin(theta) 0 0;
     sin(theta) cos(theta) 0 0;
     0 0 1 0;
     0 0 0 1];
end

figure;
drawYK220x(20,40,20,.1); 

title('Yamaha YK220x Robot');
camlight;
axis equal;
grid on;
view(3);

%% Asks for the thetas, thought it be cool to include

% clc; clear all;

figure;
plotYK220x_custom(); 
title('Yamaha YK220x Robot');
camlight;
axis equal;
grid on;
view(3);

function h = plotYK220x_custom(theta1, theta2, theta3, d)
    if nargin == 0
        theta1 = input('Enter theta1 in degrees [-120 to 120]: ');
        if theta1 < -120 || theta1 > 120
            warning('theta1 is outside the physical range (-120 to 120 deg).');
        end

        theta2 = input('Enter theta2 in degrees [-140 to 140]: ');
        if theta2 < -140 || theta2 > 140
            warning('theta2 is outside the physical range (-140 to 140 deg).');
        end

        theta3 = input('Enter theta3 in degrees [-360 to 360]: ');
        if theta3 < -360 || theta3 > 360
            warning('theta3 is outside the physical range (-360 to 360 deg).');
        end

        d = input('Enter d in inches [0 to 3.93701]: ');
        if d < 0 || d > 3.93701
            warning('d is outside the physical Z-stroke range (0 to  3.93701 inches).');
        end
    end

    d = d * 0.0254; % Convert d from inches to meters

    persistent Base Base_f Link1 Link1_f Link2 Link2_f Link3 Link3_f
    if isempty(Base)
        [Base,Base_f,n,c,stltitle] = stlread('Yk220x_Base.STL');
        [Link1,Link1_f,n,c,stltitle] = stlread('Yk220x_Link1.STL');
        [Link2,Link2_f,n,c,stltitle] = stlread('Yk220x_Link2.STL');
        [Link3,Link3_f,n,c,stltitle] = stlread('Yk220x_Link3.STL');
    end

    Base_v = Base';
    Link1_v = makeTrans(0,0,0.149)*makeRotZ(theta1)* ...
              [Link1,ones(length(Link1),1)]';
    Link2_v = makeTrans(0,0,0.149)*makeRotZ(theta1)* ...
              makeTrans(0.111,0,0.022)*makeRotZ(theta2)* ...
              [Link2,ones(length(Link2),1)]';
    Link3_v = makeTrans(0,0,0.149)*makeRotZ(theta1)* ...
              makeTrans(0.111,0,0.022)*makeRotZ(theta2)* ...
              makeTrans(0.109,0,-0.039-d)*makeRotZ(theta3)* ...
              [Link3,ones(length(Link3),1)]';

    hold on;
    h(1) = patch('Faces',Base_f,'Vertices',Base_v', ...
                 'EdgeColor','none','FaceColor',[1 0 0]);
    h(2) = patch('Faces',Link1_f,'Vertices',Link1_v(1:3,:)', ...
                 'EdgeColor','none','FaceColor',[0 1 0]);
    h(3) = patch('Faces',Link2_f,'Vertices',Link2_v(1:3,:)', ...
                 'EdgeColor','none','FaceColor',[0 0 1]);
    h(4) = patch('Faces',Link3_f,'Vertices',Link3_v(1:3,:)', ...
                 'EdgeColor','none','FaceColor',[1 0 1]);

    axis equal;
    grid on;
    view(3);
    xlabel('X (m)');
    ylabel('Y (m)');
    zlabel('Z (m)');
end

function T = makeTrans(x,y,z)
    T = [1 0 0 x; 0 1 0 y; 0 0 1 z; 0 0 0 1];
end

function R = makeRotZ(theta)
    R = [cosd(theta) -sind(theta) 0 0; sind(theta) cosd(theta) 0 0; 0 0 1 0; 0 0 0 1];
end
