% Script MATLAB para plotar múltiplas linhas e salvar em arquivo com nome aleatório

% Gerar dados de exemplo para múltiplas linhas
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x) .* exp(-x/5);

% Criar o gráfico com múltiplas linhas
figure;
plot(x, y1, 'r-', 'LineWidth', 2); hold on;
plot(x, y2, 'b--', 'LineWidth', 2);
plot(x, y3, 'g:', 'LineWidth', 2);
xlabel('X');
ylabel('Y');
title('Gráfico com Múltiplas Linhas');
legend('sin(x)', 'cos(x)', 'sin(x)*exp(-x/5)');
grid on;

% Gerar nome de arquivo aleatório
random_name = ['plot_' num2str(randi(9999)) '.png'];

% Salvar o gráfico em arquivo com nome aleatório
saveas(gcf, random_name);

fprintf('Gráfico salvo como: %s\n', random_name);