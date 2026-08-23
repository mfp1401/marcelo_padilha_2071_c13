clc;
clear;
close all;

% Entrada do coeficiente a

a = input('Digite o valor do coeficiente a: ');

% Verificação do sinal de a

if a > 0
    fprintf('O coeficiente a é positivo.\n');
elseif a < 0
    fprintf('O coeficiente a é negativo.\n');
else
    fprintf('O coeficiente a é igual a zero.\n');
end

% Valores de x

x = -10:0.1:10;

% Função

y = a * x + 2;

% Gráfico principal

figure;
plot(x, y, 'LineWidth', 1.5);
grid on;

xlabel('x');
ylabel('y');
title('Gráfico da função y = ax + 2');

% Janela menor destacando a região entre x = -2 e x = 2

inset = axes('Position', [0.62 0.58 0.28 0.28]);

x_inset = -2:0.1:2;
y_inset = a * x_inset + 2;

plot(x_inset, y_inset, 'LineWidth', 1.2);
grid on;

xlabel('x');
ylabel('y');
title('Região -2 \leq x \leq 2');