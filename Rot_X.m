function Mx = Rot_X(tetha, tipo)
% Mx = Rot_X(pi/4,0)       %Radianes
% Mx = Rot_X(45,1)         %Grados 
% Mx = Rot_X('phi',2)      %simbólico  
    if(tipo==0)
        Mx = [1,0,0,0;0,cos(tetha),-sin(tetha),0;0,sin(tetha),cos(tetha),0;0,0,0,1];
    elseif(tipo==1)
        Mx = [1,0,0,0;0,cosd(tetha),-sind(tetha),0;0,sind(tetha),cosd(tetha),0;0,0,0,1];        
    else
        t0 = sym(tetha);
        Mx = [1,0,0,0;0,cos(t0),-sin(t0),0;0,sin(t0),cos(t0),0;0,0,0,1];
    end
end