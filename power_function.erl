-module(power_function).
-export([power/2]).

%% Función recursiva para calcular la potencia de un número
%% power(Base, Exponent)
power(_, 0) ->
    1;
power(Base, 1) ->
    Base;
power(Base, Exponent) when Exponent > 1 ->
    Base * power(Base, Exponent - 1);
power(Base, Exponent) when Exponent < 0 ->
    1 / power(Base, -Exponent).