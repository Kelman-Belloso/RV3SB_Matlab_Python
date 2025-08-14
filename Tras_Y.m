function My = Tras_Y(b, tipo)
% My = Tras_Y(3,0)       %Número
% My = Tras_Y('b',1)     %simbólico 
    if(tipo==0)
        My = [1,0,0,0;0,1,0,b;0,0,1,0;0,0,0,1];
    else
        t0 = sym(b);
        My = [1,0,0,0;0,1,0,t0;0,0,1,0;0,0,0,1];
    end
end