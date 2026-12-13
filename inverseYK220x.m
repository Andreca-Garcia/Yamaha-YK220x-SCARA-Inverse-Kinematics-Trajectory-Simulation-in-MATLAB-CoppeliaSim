
function solutions = inverseYK220x(x,y,z,psi)

L1 = 0.111;
L2 = 0.109;

c2 = (x^2+y^2-L1^2-L2^2)/(2*L1*L2);

if abs(c2) > 1
    solutions = NaN(2,4);
    return;
end

c2 = max(-1,min(1,c2));

theta2 = [acos(c2); -acos(c2)];

solutions = zeros(2,4);

for k = 1:2

    alpha = atan2(y,x);

    beta = atan2(L2*sin(theta2(k)), ...
        L1+L2*cos(theta2(k)));

    theta1 = alpha-beta;

    theta4 = psi-theta1-theta2(k);

    d3 = 0.105-z;

    solutions(k,:) = [theta1,theta2(k),theta4,d3];

end

end
