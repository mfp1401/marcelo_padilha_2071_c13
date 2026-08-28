clc;
clear;
close all;



t = (0:25)';

u = [0 0 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1]';

y = [0.000 0.012 0.006 0.010 0.020 0.382 0.671 0.903 ...
    1.082 1.226 1.335 1.425 1.492 1.547 1.587 1.618 ...
    1.642 1.660 1.674 1.692 1.698 1.702 1.706 1.709 ...
    1.711 1.711]';

% Tempo de amostragem
Ts = 1;

% Criacao do conjunto de dados
data = iddata(y, u, Ts);

% Identificacao da funcao de transferencia
% 1 polo e 0 zeros
G = tfest(data, 1, 0);

% Mostrar a funcao de transferencia
disp('Funcao de transferencia estimada:');
G

% Comparacao entre dados experimentais e modelo
figure;
compare(data, G);
grid on;
title('Comparacao entre dados experimentais e modelo');

% Resposta ao degrau durante 25 segundos
figure;
step(G, 25);
grid on;

xlabel('Tempo (s)');
ylabel('Saida');
title('Resposta ao degrau - Modelo identificado');