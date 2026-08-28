clc;
clear;
close all;

% Dados dos experimentos

R = [1000 2000 3000 5000];
tau = [1.2 2.8 3.9 7.0];

% Calculo das capacitancias

C = tau ./ R;

% Mostrar os valores no Command Window

disp('Capacitancias dos experimentos:');

fprintf('C1 = %.4f F = %.2f mF\n', C(1), C(1)*1000);
fprintf('C2 = %.4f F = %.2f mF\n', C(2), C(2)*1000);
fprintf('C3 = %.4f F = %.2f mF\n', C(3), C(3)*1000);
fprintf('C4 = %.4f F = %.2f mF\n', C(4), C(4)*1000);

% Grafico 3D
figure;

plot3(R, tau, C, '-o', 'LineWidth', 1.5);

grid on;

xlabel('Resistencia (Ohms)');
ylabel('Constante de tempo (s)');
zlabel('Capacitancia (F)');
title('Analise dos circuitos RC');


% EXPERIMENTO 3


R3 = R(3);
tau3 = tau(3);
C3 = C(3);

% Funcao de transferencia:
% G(s) = 1 / (R3*C3*s + 1)

disp(' ');
disp('Funcao de transferencia - Experimento 3:');
disp('              1');
disp('G(s) = -------------');
fprintf('        %.1fs + 1\n', tau3);


% Tempo de simulacao
t = 0:0.01:20;

% Resposta ao degrau
y = 1 - exp(-t/tau3);

% Grafico da resposta
figure;

plot(t, y, 'LineWidth', 1.5);

grid on;

xlabel('Tempo (s)');
ylabel('Amplitude');
title('Resposta ao degrau - Experimento 3');

hold on;

% Pequena janela para os primeiros 5 segundos
axes('Position',[0.55 0.55 0.3 0.3]);

plot(t, y, 'LineWidth', 1.2);

xlim([0 5]);
ylim([0 1]);

grid on;

xlabel('Tempo (s)');
ylabel('Amplitude');
title('Primeiros 5 segundos');