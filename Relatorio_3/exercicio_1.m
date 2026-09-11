clc;
clear;
close all;

K = 1.8;
tau = 1.2;

disp('Funcao de transferencia:');
disp('G(s) = 1.8 / (1.2*s + 1)');

polo = -1/tau;

tempo_subida = 2.2*tau;
tempo_acomodacao = 4*tau;

ganho_regime = K;

fprintf('Polo do sistema: %.4f\n', polo);
fprintf('Constante de tempo: %.2f s\n', tau);
fprintf('Tempo de subida: %.2f s\n', tempo_subida);
fprintf('Tempo de acomodacao: %.2f s\n', tempo_acomodacao);
fprintf('Ganho em regime permanente: %.2f\n', ganho_regime);

t = 0:0.01:8;



A1 = 1;

y1 = K*A1*(1 - exp(-t/tau));

figure;
plot(t, y1, 'LineWidth', 2);
grid on;
title('Resposta ao degrau unitario');
xlabel('Tempo (s)');
ylabel('Saida');
ylim([0 2]);


A2 = 2.5;

y2 = K*A2*(1 - exp(-t/tau));

novo_valor_final = K*A2;

fprintf('\nNovo valor final para entrada de amplitude 2.5: %.2f\n', ...
    novo_valor_final);

figure;
plot(t, y2, 'LineWidth', 2);
grid on;
title('Resposta ao degrau de amplitude 2.5');
xlabel('Tempo (s)');
ylabel('Saida');
ylim([0 5]);

% Comentario 1:
% A constante de tempo determina a rapidez da resposta.
% Quanto menor a constante de tempo, mais rapida e a resposta.

% Comentario 2:
% O polo e igual a -1/tau. Quanto mais distante da origem,
% mais rapida e a resposta do sistema.