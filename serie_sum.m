% Bucle en MATLAB para calcular la suma de una serie
% La serie elegida es la suma de 1/n^2 para n de 1 a N

N = 1000;  % Número de términos en la serie
suma = 0;  % Inicializar la suma

for n = 1:N
    suma = suma + 1/n^2;
end

fprintf('La suma de la serie es: %.6f\n', suma);