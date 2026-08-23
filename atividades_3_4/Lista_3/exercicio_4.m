clc;
clear;
close all;

% Valores de tempo

t = 1:1:1000;

% Função

y = 50000 * exp(-0.05 * t);

% Criacao dos dois graficos

figure;

% Primeiro grafico - escala comum

subplot(2, 1, 1);
plot(t, y, 'LineWidth', 1.5);
grid on;

xlabel('Tempo (s)');
ylabel('Grandeza');
title('Funcao y = 50000e^{-0.05t} - Escala comum');

% Segundo grafico - escala logaritmica no eixo vertical

subplot(2, 1, 2);
semilogy(t, y, 'LineWidth', 1.5);
grid on;

xlabel('Tempo (s)');
ylabel('Grandeza (escala logaritmica)');
title('Funcao y = 50000e^{-0.05t} - Escala logaritmica no eixo vertical');