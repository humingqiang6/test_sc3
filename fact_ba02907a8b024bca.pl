% Definição recursiva do fatorial em Prolog

% Caso base: fatorial de 0 é 1
fatorial(0, 1).

% Caso recursivo: fatorial(N, Resultado) é N * fatorial(N-1, ResultadoParcial)
fatorial(N, Resultado) :-
    N > 0,
    N1 is N - 1,
    fatorial(N1, ResultadoParcial),
    Resultado is N * ResultadoParcial.