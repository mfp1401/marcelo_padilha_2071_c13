clc;
clear;
close all;

% Parametros do sistema

M = 4;
F = 1;
v_estavel = 0.5;

% Calculo do coeficiente de atrito

B = F / v_estavel;

% Mostrar o valor de B

fprintf('Coeficiente de atrito B: %.2f N.s/m\n', B);

% Mostrar a funcao de transferencia

disp('Funcao de transferencia do sistema:');
disp('        1');
disp('G(s) = -------');
disp('       4s + 2');

% Tempo
t = 0:0.01:10;

% Resposta do sistema a uma forca constante de 1 N

v = (F/B) * (1 - exp(-(B/M)*t));

% Grafico

figure;
plot(t, v, 'LineWidth', 1.5);
grid on;

xlabel('Tempo (s)');
ylabel('Velocidade (m/s)');
title('Resposta ao degrau - Sistema massa-atrito');