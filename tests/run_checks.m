function run_checks()
%RUN_CHECKS Deterministic assertions for the new portfolio demos.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root,'motor-control'),fullfile(root,'robotics'), ...
    fullfile(root,'image-processing'));
motor = simulate_dc_motor(false);
assert(all(isfinite(motor.speed)) && all(isfinite(motor.current)));
assert(max(abs(motor.voltage))<=60);
assert(max(abs(motor.currentReference))<=20);
assert(abs(mean(motor.speed(motor.t>0.25 & motor.t<0.29))-100)<10);
assert(abs(mean(motor.speed(motor.t>0.55))-(-80))<5);
r = demo_planar_robot(false);
assert(norm(r.xy(1,:)-[0.6 0])<1e-12);
assert(norm(r.xy(end,:)-[0.4 0.2])<1e-12);
q=[0.3 -0.6]; a=[0.2 0.4];
[~,J]=forward_planar_2r(q,a); epsQ=1e-6;
Jfd=zeros(2,2);
for k=1:2
    d=zeros(1,2); d(k)=epsQ;
    Jfd(:,k)=((forward_planar_2r(q+d,a)-forward_planar_2r(q-d,a))/(2*epsQ))';
end
assert(max(abs(J(:)-Jfd(:)))<1e-8);
im=process_grayscale(uint8([10 20;30 40]));
assert(sum(im.histogram)==4 && im.cdf(end)==1);
assert(min(im.stretch(:))==0 && max(im.stretch(:))==255);
assert(isequal(im.inverse,uint8([245 235;225 215])));
assert(isequal(im.equalized,uint8([64 128;191 255])));
constant=process_grayscale(uint8(ones(2)*10));
assert(isequal(constant.stretch,uint8(ones(2)*10)));
fprintf('Motor, robot and image checks passed.\n');
end
