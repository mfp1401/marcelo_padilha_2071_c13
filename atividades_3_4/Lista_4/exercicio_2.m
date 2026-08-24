clc;
clear;
close all;

% Parametros do circuito

R = 1000;
tau = 2;

% Calculo da capacitancia

C = tau / R;

% Mostrar o valor da capacitancia

fprintf('Valor da capacitancia: %.6f F\n', C);
fprintf('Valor da capacitancia: %.3f mF\n', C * 1000);

% Funcao de transferencia

disp('Funcao de transferencia do circuito RC:');
disp('       1');
disp('-------------');
disp('      2s + 1');

% Tempo

t = 0:0.01:10;

% Resposta ao degrau
% Para G(s) = 1/(RCs + 1)
% y(t) = 1 - exp(-t/tau)

y = 1 - exp(-t / tau);

% Grafico

figure;
plot(t, y, 'LineWidth', 1.5);

grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Resposta ao degrau - Circuito RC');