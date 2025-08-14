function My = Rot_Y(tetha, tipo)
% My = Rot_Y(pi/4,0)       %Radianes
% My = Rot_Y(45,1)         %Grados 
% My = Rot_Y('phi',2)      %simbólico 
    if(tipo==0)
        My = [cos(tetha),0,sin(tetha),0;0,1,0,0;-sin(tetha),0,cos(tetha),0;0,0,0,1];
    elseif(tipo==1)
        My = [cosd(tetha),0,sind(tetha),0;0,1,0,0;-sind(tetha),0,cosd(tetha),0;0,0,0,1];        
    else
        t0 = sym(tetha);
        My = [cos(t0),0,sin(t0),0;0,1,0,0;-sin(t0),0,cos(t0),0;0,0,0,1];
    end
end