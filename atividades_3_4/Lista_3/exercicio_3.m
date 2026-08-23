clc;
clear;
close all;

% Criação dos cinco primeiros múltiplos de 3

multiplos = zeros(1, 5);

for i = 1:5
    multiplos(i) = 3 * i;
end

% Dobro dos valores

dobro = multiplos * 2;

% Gráficos

figure;

% Primeiro gráfico

subplot(2, 1, 1);
plot(multiplos, 'o-', 'LineWidth', 1.5);
grid on;

xlabel('Posição');
ylabel('Valor');
title('Cinco primeiros múltiplos de 3');

% Segundo gráfico

subplot(2, 1, 2);
plot(dobro, 'o-', 'LineWidth', 1.5);
grid on;

xlabel('Posição');
ylabel('Valor');
title('Dobro dos múltiplos de 3');