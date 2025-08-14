function Mz = Tras_Z(c, tipo)
% Mz = Tras_Z(3,0)       %Número
% Mz = Tras_Z('c',1)     %simbólico 
    if(tipo==0)
        Mz = [1,0,0,0;0,1,0,0;0,0,1,c;0,0,0,1];
    else
        t0 = sym(c);
        Mz = [1,0,0,0;0,1,0,0;0,0,1,t0;0,0,0,1];
    end
end