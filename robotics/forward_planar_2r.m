function [xy,J] = forward_planar_2r(q,a)
%FORWARD_PLANAR_2R End-effector position and analytic Cartesian Jacobian.
q1=q(1); q12=q(1)+q(2);
c1=cos(q1); s1=sin(q1); c12=cos(q12); s12=sin(q12);
xy = [a(1)*c1+a(2)*c12, a(1)*s1+a(2)*s12];
J = [-a(1)*s1-a(2)*s12, -a(2)*s12; ...
      a(1)*c1+a(2)*c12,  a(2)*c12];
end
