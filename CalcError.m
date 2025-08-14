function error = CalcError(Vect1, Vect2)
    error = 100 * abs((Vect1 - Vect2) ./ Vect1);
end