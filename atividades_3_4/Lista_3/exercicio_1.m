clc;
clear;
close all;

% Vetor de tempo de 0 a 10 segundos, com passo de 0,1 segundo

t = 0:0.1:10;

% Senoide e cossenoide

seno = 2 * sin(3 * t);
cosseno = 2 * cos(3 * t);

% Gráfico

figure;
plot(t, seno, 'DisplayName', 'Senoide');
hold on;
plot(t, cosseno, 'DisplayName', 'Cossenoide');
hold off;

xlabel('Tempo (s)');
ylabel('Amplitude');
title('Senoide e Cossenoide');
legend('show');
grid on;

% Quantidade de elementos do vetor de tempo

quantidade = length(t);
fprintf('Quantidade de elementos do vetor de tempo: %d\n', quantidade);