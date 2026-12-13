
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
