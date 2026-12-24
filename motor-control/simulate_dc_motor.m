function result = simulate_dc_motor(showPlots)
%SIMULATE_DC_MOTOR Fixed-step DC drive example based on archived TP3 parameters.
% New portfolio extension; not a reproduction of the original Simulink run.
if nargin < 1, showPlots = true; end
Ra = 2; La = 0.0052; J = 1.5e-4; Bm = 1e-3; K = 0.1;
Kp = 1.2; Ki = 300; iMax = 20; Vmax = 60; h = 0.5;
dt = 2e-5; t = 0:dt:0.60; n = numel(t);
ref = zeros(1,n);
ref(t >= 0.02 & t < 0.35) = 100;
ref(t >= 0.35) = -80;
loadTorque = zeros(1,n);
loadTorque(t >= 0.15 & t < 0.30) = 1.6;
i = zeros(1,n); w = zeros(1,n);
iref = zeros(1,n); voltage = zeros(1,n);
integral = 0; relay = 0;
for k = 1:n-1
    e = ref(k)-w(k);
    raw = Kp*e + integral;
    iref(k) = min(iMax, max(-iMax, raw));
    % Conditional integration: avoid winding up further into saturation.
    if abs(raw) <= iMax || (raw > iMax && e < 0) || (raw < -iMax && e > 0)
        integral = integral + Ki*dt*e;
    end
    errI = iref(k)-i(k);
    if errI >= h
        relay = Vmax;
    elseif errI <= -h
        relay = -Vmax;
    end
    voltage(k) = relay;
    % Coupled armature and shaft differential equations, forward Euler.
    i(k+1) = i(k) + dt*(relay-Ra*i(k)-K*w(k))/La;
    w(k+1) = w(k) + dt*(K*i(k)-Bm*w(k)-loadTorque(k))/J;
end
iref(n) = min(iMax,max(-iMax,Kp*(ref(n)-w(n))+integral));
voltage(n) = relay;
result = struct('t',t,'reference',ref,'speed',w,'current',i, ...
    'currentReference',iref,'voltage',voltage,'loadTorque',loadTorque);
if showPlots
    figure('Name','DC motor drive simulation');
    subplot(3,1,1);
    plot(t,ref,'--',t,w,'LineWidth',1.3); grid on;
    ylabel('Speed (rad/s)'); legend('Reference','Motor','Location','best');
    title('Cascaded PI speed control and hysteresis current control');
    subplot(3,1,2);
    plot(t,iref,'--',t,i); grid on; ylabel('Current (A)');
    legend('Reference','Armature','Location','best');
    subplot(3,1,3);
    plot(t,loadTorque,'LineWidth',1.2); grid on;
    ylabel('Load (N m)'); xlabel('Time (s)');
end
end
