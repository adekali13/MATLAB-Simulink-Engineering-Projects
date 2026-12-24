clear all
clc

a1 = 0.2;a2 = 0.4; alpha1 = 0;alpha2 = 0;d1 = 0;d2 = 0;
figure;

for t = 0:1000
    theta1 = 0;
    theta2 = pi/4;

    M0_1 = MGD(alpha1, a1, d1, theta1);
    M1_2 = MGD(alpha2, a2, d2, theta2);
    M0_2 = M0_1 * M1_2;

    xlim([0 1])
    ylim([-1 1])

    o1x = M0_1(1, 4);
    o1y = M0_1(2, 4);
    o2x = M0_2(1, 4);
    o2y = M0_2(2, 4);

    link1 = line([0, o1x], [0, o1y]);
    link2 = line([o1x, o2x], [o1y, o2y]);
    set(link1, 'LineWidth', 5)
    set(link2, 'LineWidth', 5)

    drawnow
   % pause(0); % Ajoutez une pause de 0.01 seconde pour une meilleure visualisation
    clf
end
