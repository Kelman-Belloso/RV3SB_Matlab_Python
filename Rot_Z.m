function Mz = Rot_Z(tetha, tipo)
% Mz = Rot_Z(pi/4,0)       %Radianes
% Mz = Rot_Z(45,1)         %Grados 
% Mz = Rot_Z('phi',2)      %simbólico 
    if(tipo==0)
        Mz = [cos(tetha),-sin(tetha),0,0;sin(tetha),cos(tetha),0,0;0,0,1,0;0,0,0,1];
    elseif(tipo==1)
        Mz = [cosd(tetha),-sind(tetha),0,0;sind(tetha),cosd(tetha),0,0;0,0,1,0;0,0,0,1];
    else
        t0 = sym(tetha);
        Mz = [cos(t0),-sin(t0),0,0;sin(t0),cos(t0),0,0;0,0,1,0;0,0,0,1];
    end
end