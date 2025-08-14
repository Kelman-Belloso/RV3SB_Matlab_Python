function [x, y, z, Yaw, Pitch, Roll] = KineFwd_RV3SB(q1, q2, q3, q4, q5, q6, Tool)
% Tool = 0,         Robot físico
% Tool = 1,         Robot sin herramienta
% Tool = 2,3.....   Nuestro robot agregandole la herramienta

% Cinemática directa
%{
clc
clear all
%}

format short
format compact
%addpath 'D:\Documents\MATLAB\2023\RoboKel'
%addpath 'D:\Documents\MATLAB\ToolboxRoboticaChavez_v3\Toolbox_Robotica_Chavez_Matlab_R2016b'

% Dentro de las caracterısticas mas importantes del RV-3SB están:
% 6 grados de libertad
% Repetividad: 0.02 mm
% Velocidad m´axima: 5500 mm/s
% Rango de movilidad (grados): J1=340, J2=225, J3=191, J4=320, J5=240, J6=720
% Velocidad m´axima por articulaci´on (grados/seg): J1=250, J2=187, J3=250, J4=412, J5=412, J6=660
% Peso: 37 Kg

% *****************************************************************
% DH robot RV-3SB
% *****************************************************************
% https://porprofesionalmic.wordpress.com/wp-content/uploads/2015/09/proyecto-de-asignatura-cinematica-directa.pdf
%  n       tetha     di    ai    alpha  
% j1         tetha1  350    95    -90°
% j2   tetha2 +  90    0  -245      0°
% j3   tetha3 -  90    0  -135     90°
% j4   tetha4 + 180  270     0     90°      
% j5   tetha5 + 180    0     0     90°
% j6   tetha6        235     0      0°

% *****************************************************************
% Declaración de variables simbólicas
% *****************************************************************
%{
syms q1 q2 q3 q4 q5 q6
Deg = [q1, q2 + (pi/2), q3 - (pi/2), q4 + pi, q5 + pi, q6];
Tool = 1;
%}
Deg = [deg2rad(q1), deg2rad(q2) + (pi/2), deg2rad(q3) - (pi/2), deg2rad(q4) + pi, deg2rad(q5) + pi, deg2rad(q6)];
if (Tool == 0)
    Dlast = 235;
    Ang = 45;
else
    Dlast = 55;
    Ang = 0;
end
Dx = [350, 0, 0, 270, 0, Dlast];
Ax = [95, -245, -135, 0, 0, 0];
Phi = [-90, 0, 90, 90, 90, 0];
Mx = 1;
% DH_KB = Rot_Z(theta,W) * Tras_Z(d,X) * Tras_X(a,Y) * Rot_X(alpha,Z);
for Ki=1:6
    %T{Ki} = DH_KB(Deg(Ki), Wx(Ki), Dx(Ki), Xy(Ki), Ax(Ki), Yx(Ki), Phi(Ki), Zx(Ki));
    %T{Ki} = DH_KB(Deg(Ki), Dx(Ki), 0, Ax(Ki), Phi(Ki));
    T{Ki} = DH_KB(Deg(Ki), Dx(Ki), Ax(Ki), deg2rad(Phi(Ki)));
    Mx = Mx * T{Ki};
end
%Mx
if (Tool == 0)
    MT = Mx * Rot_Z(Ang,1);
elseif (Tool == 1)
    MT = Mx * Rot_Z(Ang,1);
else
    %MT = Mx * Rot_Z(Ang,1);
    Desp = 235 - 55;
    %p0 = [-40,0,1100,1]';
    MT = Mx * Rot_Z(45,1) * Tras_Z(Desp,0);
end
%{
Ki = 1;
T1 = DH_KB(Deg(Ki), Wx(Ki), Dx(Ki), Xy(Ki), Ax(Ki), Yx(Ki), Phi(Ki), Zx(Ki));
Ki = 2;
T2 = DH_KB(Deg(Ki), Wx(Ki), Dx(Ki), Xy(Ki), Ax(Ki), Yx(Ki), Phi(Ki), Zx(Ki));
Ki = 3;
T3 = DH_KB(Deg(Ki), Wx(Ki), Dx(Ki), Xy(Ki), Ax(Ki), Yx(Ki), Phi(Ki), Zx(Ki));
Ki = 4;
T4 = DH_KB(Deg(Ki), Wx(Ki), Dx(Ki), Xy(Ki), Ax(Ki), Yx(Ki), Phi(Ki), Zx(Ki));
Ki = 5;
T5 = DH_KB(Deg(Ki), Wx(Ki), Dx(Ki), Xy(Ki), Ax(Ki), Yx(Ki), Phi(Ki), Zx(Ki));
Ki = 6;
T6 = DH_KB(Deg(Ki), Wx(Ki), Dx(Ki), Xy(Ki), Ax(Ki), Yx(Ki), Phi(Ki), Zx(Ki));
%}

x = MT(1,4);
y = MT(2,4);
z = MT(3,4);
teta = asin(-MT(3,1));
psi = atan2((MT(3,2)/cos(teta)),(MT(3,3)/cos(teta)));
phi = atan2((MT(2,1)/cos(teta)),(MT(1,1)/cos(teta)));
Yaw = rad2deg(psi);
Pitch = rad2deg(teta);
Roll = rad2deg(phi);

%T1 = [cos(q1),-sin(q1),0,0;sin(q1),cos(q1),0,0;0,0,1,0;0,0,0,1];
%T2 = [cos(q2),0,sin(q2),95*(1-cos(q2))-350*sin(q2);
%      0,1,0,0;-sin(q2),0,cos(q2),350*(1-cos(q2))+95*sin(q2);0,0,0,1];
%T3 = [cos(q3),0,sin(q3),95*(1-cos(q3))-595*sin(q3);
%      0,1,0,0;-sin(q3),0,cos(q3),595*(1-cos(q3))+95*sin(q3);0,0,0,1];
%T4 = [cos(q4),-sin(q4),0,-40*(1-cos(q4));sin(q4),cos(q4),0,40*sin(q4);0,0,1,0;0,0,0,1];
%T5 = [cos(q5),0,sin(q5),-40*(1-cos(q5))-865*sin(q5);
%      0,1,0,0;-sin(q5),0,cos(q5),865*(1-cos(q5))-40*sin(q5);0,0,0,1];
%T6 = [cos(q6),-sin(q6),0,-40*(1-cos(q6));sin(q6),cos(q6),0,40*sin(q6);0,0,1,0;0,0,0,1];

%resultado = subs(expr, [q1, q], [valor_x, valor_y]);

%Rot_Z(,2).*Tras_Z(3,0)
%MT = T1.*T2.*T3.*T4.*T5.*T6
%M0 = MT(1:3,1:3)
%R = M0.*RotZ(45,1)

% Observese que a continuación se va a multiplicar la matriz de rotación que resulta de rotar 45°
% sobre el eje z es debido a la sujeción de la herramienta para el acceso a los tornillos se hace
% en esa posición, home se encuentra rotado 45° respecto al sistema base.
%p0 = [-40,0,1100,1]';
%Mf = MT.*p0
%Mf = R.*p0

end