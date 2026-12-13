
clc;
clear;
close all;

ta = 0;
ra = 10;
va = 0;

tb = 2;
rb = 90;
vb = 0;

C = cubicPolynomial(ta,ra,va,tb,rb,vb);

A = [1 ta ta^2 ta^3;
     0 1 2*ta 3*ta^2;
     1 tb tb^2 tb^3;
     0 1 2*tb 3*tb^2];

B = [ra; va; rb; vb];

a = C(1);
b = C(2);
c = C(3);
d = C(4);

t = ta:0.1:tb;

r = a+b*t+c*t.^2+d*t.^3;
v = b+2*c*t+3*d*t.^2;

disp('Matrix A:');
disp(A);

disp('Vector B:');
disp(B);

disp('Polynomial Coefficients [a; b; c; d]:');
disp(C);

fprintf('\nCalculated Polynomial:\n');
fprintf('r(t) = %.4f + %.4ft + %.4ft^2 + %.4ft^3\n',a,b,c,d);

fprintf('\nCalculated Velocity Equation:\n');
fprintf('v(t) = %.4f + %.4ft + %.4ft^2\n\n',b,2*c,3*d);

fprintf('Initial position: %.4f \n',r(1));
fprintf('Final position: %.4f \n',r(end));
fprintf('Initial velocity: %.4f \n',v(1));
fprintf('Final velocity: %.4f \n',v(end));

figure;

subplot(2,1,1);
plot(t,r,'b','LineWidth',2);
hold on;
plot([ta tb],[ra rb],'rx','MarkerSize',10,'LineWidth',2);
grid on;
xlabel('Time (s)');
ylabel('Position');
title('Cubic Polynomial Position');

subplot(2,1,2);
plot(t,v,'b','LineWidth',2);
grid on;
xlabel('Time (s)');
ylabel('Velocity');
title('Cubic Polynomial Velocity');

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

B = [ra.';
     va.';
     rb.';
     vb.'];

C = A\B;

end
