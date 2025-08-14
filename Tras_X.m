function Mx = Tras(a, tipo)
% Mx = Tras_X(3,0)       %Número
% Mx = Tras_X('a',1)     %simbólico 
    if(tipo==0)
        Mx = [1,0,0,a;0,1,0,0;0,0,1,0;0,0,0,1];
    else
        t0 = sym(a);
        Mx = [1,0,0,t0;0,1,0,0;0,0,1,0;0,0,0,1];
    end
end