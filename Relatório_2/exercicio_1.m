clc;
clear;
close all;

% Parametros dos sistemas
M1 = 2;
B1 = 3;

M2 = 4;
B2 = 6;

% Forca aplicada
F = 1;

% Mostrar as funcoes de transferencia
disp('Funcao de transferencia do Sistema 1:');
disp('        1');
disp('G1(s) = -----');
disp('       2s + 3');

disp(' ');

disp('Funcao de transferencia do Sistema 2:');
disp('        1');
disp('G2(s) = -----');
disp('       4s + 6');

% Tempo
t = 0:0.01:20;

% Respostas ao degrau
v1 = (F/B1) * (1 - exp(-(B1/M1)*t));
v2 = (F/B2) * (1 - exp(-(B2/M2)*t));

% Forca unitaria
forca = F * ones(size(t));


% PRIMEIRA FIGURA 


figure;

plot(t, v1, 'LineWidth', 1.5);
hold on;

plot(t, v2, 'LineWidth', 1.5);

plot(t, forca, '--', 'LineWidth', 1.2);

grid on;

xlabel('Tempo (s)');
ylabel('Velocidade / Forca');

title('Comparacao das respostas dos sistemas massa-atrito');

legend('Sistema 1', 'Sistema 2', 'Forca unitaria', ...
       'Location', 'best');

% Pequena janela mostrando os primeiros 5 segundos
axes('Position', [0.58 0.25 0.28 0.28]);

plot(t, v1, 'LineWidth', 1.2);
hold on;
plot(t, v2, 'LineWidth', 1.2);

xlim([0 5]);
grid on;

title('Primeiros 5 segundos');



% SEGUNDA FIGURA 


figure;

% Sistema 1
subplot(2,1,1);

plot(t, v1, 'LineWidth', 1.5);
hold on;
plot(t, forca, '--', 'LineWidth', 1.2);

grid on;

xlabel('Tempo (s)');
ylabel('Velocidade / Forca');

title('Sistema 1 - M = 2 kg e B = 3');

legend('Resposta', 'Forca unitaria', ...
       'Location', 'best');


% Sistema 2
subplot(2,1,2);

plot(t, v2, 'LineWidth', 1.5);
hold on;
plot(t, forca, '--', 'LineWidth', 1.2);

grid on;

xlabel('Tempo (s)');
ylabel('Velocidade / Forca');

title('Sistema 2 - M = 4 kg e B = 6');

legend('Resposta', 'Forca unitaria', ...
       'Location', 'best');