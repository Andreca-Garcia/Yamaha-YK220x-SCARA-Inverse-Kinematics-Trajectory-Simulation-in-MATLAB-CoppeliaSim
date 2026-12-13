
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
