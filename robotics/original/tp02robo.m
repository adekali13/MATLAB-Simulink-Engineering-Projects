% Définir les symboles des variables articulaires
syms q1 q2 q3 q4 q5 q6

% Définir les liens du robot avec les paramètres DH
L1 = Link('d', 0, 'a', 0, 'alpha', pi/2);
L2 = Link('d', 0, 'a', 0.4318, 'alpha', 0);
L3 = Link('d', 0.15, 'a', 0.0203, 'alpha', -pi/2);
L4 = Link('d', 0.4318, 'a', 0, 'alpha', pi/2);
L5 = Link('d', 0, 'a', 0, 'alpha', -pi/2);
L6 = Link('d', 0, 'a', 0, 'alpha', 0);

% Créer un objet de modèle de robot sériel
robot = SerialLink([L1 L2 L3 L4 L5 L6], 'name', 'my_robot')

% Afficher le nombre de degrés de liberté du robot
disp('Nombre de degrés de liberté du robot :');
disp(robot.n);

% Définir des valeurs initiales pour les angles articulaires
q1 = -pi/3; q2 = 0; q3 = 0; q4 = 0; q5 = 0; q6 = 0;

% Calculer la matrice de transformation homogène pour la configuration spécifiée
T = robot.fkine([q1 q2 q3 q4 q5 q6]);

% Afficher la matrice de transformation homogène
disp('Matrice de transformation homogène pour la position spécifiée :');
disp(T);

% Tracer le robot dans la configuration initiale
robot.plot([q1 q2 q3 q4 q5 q6]);

% Définir les positions initiale (Q0) et finale (QF) pour la planification de trajectoire
Q0 = [0,0,0,0,0,0];
QF = [pi/2, -pi/2, 0, 0, 0, 0];
M = 50; % Nombre d'étapes dans la trajectoire
t = linspace(0, 2, M);

% Générer la trajectoire jointe entre Q0 et QF
[Q, QD, QDD] = jtraj(Q0, QF, t);

% Tracer la trajectoire du robot
figure;
robot.plot(Q);