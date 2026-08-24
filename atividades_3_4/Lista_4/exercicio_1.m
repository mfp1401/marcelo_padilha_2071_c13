clc;
clear;
close all;

% Parametros do sistema

M = 2;
B = 3;
K = 8;

% Funcao de transferencia

disp('Funcao de transferencia do sistema:');
disp('       1');
disp('----------------');
disp('2s^2 + 3s + 8');

% Tempo

t = 0:0.01:15;

% Condicoes iniciais

x0 = [0; 0];

% Resposta ao degrau

[t, x] = ode45(@(t,x) [x(2); (1 - B*x(2) - K*x(1))/M], t, x0);

% Grafico

figure;
plot(t, x(:,1), 'LineWidth', 1.5);

grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Resposta ao degrau - Sistema massa-mola-amortecedor');