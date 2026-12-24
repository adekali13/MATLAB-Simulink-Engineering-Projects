% DC Motour
% Armature resistance [ohm]
Ra=2;
% Armature inductance [H]
La=0.0052;
% Moment of inertia [Kg.m^2]
J=1.5e-4;
% Frictional torque cefficient
Bm=1e-3;
%Electromechanical coupling coefficient [N.m/A]
K=0.1;
% ************* Régulateur de vitesse *************
Kp=1.2;
Ki=300;
sat=20;
% ************* Régulateur de courant *************
% Switch on point:
xon=0.5;
% Switch off point:
xoff=-0.5;
% Output when on:
outon=60;
% Output when on:
outoff=-60;
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% Vector of input values:
IVCon=[0 .01 .01 .06 .06 .1];
% Table data:
TDCon=[0 0  100 100 -80 -80];
%
