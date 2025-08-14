function M_DH = DH_KB(theta, d, a, alpha)
% M_DH = DH(theta, d, a, alpha)
% Función que calcula la matriz de transformación Denavit-Hartenberg.
%M_DH = Rot_Z(theta,0) * transl(a, 0, d) * Rot_X(alpha,0);
M_DH = Rot_Z(theta,0) * Tras_Z(d,0) * Tras_X(a,0) * Rot_X(alpha,0);
end