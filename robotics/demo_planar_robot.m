function result = demo_planar_robot(showPlots)
%DEMO_PLANAR_ROBOT Forward kinematics, trajectory and Jacobian of a planar 2R arm.
% Link lengths come from the supplied tp1robo.m exercise.
if nargin < 1, showPlots = true; end
a = [0.2 0.4]; duration = 2;
t = linspace(0,duration,101);
s = t/duration;
blend = 10*s.^3 - 15*s.^4 + 6*s.^5;
q0 = [0 0]; qf = [pi/2 -pi/2];
q = bsxfun(@plus,q0,blend(:)*(qf-q0));
xy = zeros(numel(t),2); J = zeros(2,2,numel(t));
for k = 1:numel(t)
    [xy(k,:),J(:,:,k)] = forward_planar_2r(q(k,:),a);
end
result = struct('t',t,'q',q,'xy',xy,'jacobians',J,'lengths',a);
if showPlots
    figure('Name','Planar robot trajectory');
    subplot(1,2,1);
    plot(xy(:,1),xy(:,2),'LineWidth',2); hold on;
    for k = 1:20:numel(t)
        elbow = a(1)*[cos(q(k,1)) sin(q(k,1))];
        plot([0 elbow(1) xy(k,1)],[0 elbow(2) xy(k,2)],'-o');
    end
    axis equal; grid on; xlabel('x (m)'); ylabel('y (m)');
    title('End-effector and sampled arm configurations');
    subplot(1,2,2);
    plot(t,q*180/pi,'LineWidth',1.5); grid on;
    xlabel('Time (s)'); ylabel('Joint angle (deg)'); legend('Joint 1','Joint 2');
end
end
