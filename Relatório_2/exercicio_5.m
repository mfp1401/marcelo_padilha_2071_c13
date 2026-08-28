clc;
clear;
close all;

% SISTEMA A - CAIXA BRANCA

M = 3;
B = 5;

% Funcao de transferencia:
% G_A(s) = 1 / (3s + 5)

disp('SISTEMA A - CAIXA BRANCA');


disp('Funcao de transferencia do Sistema A:');
disp('        1');
disp('G_A = ---------');
disp('       3s + 5');


% SISTEMA B - CAIXA CINZA

R = 1500;
tau = 3;

% Calculo da capacitancia
C = tau / R;

disp(' ');
disp('SISTEMA B - CAIXA CINZA');

fprintf('Capacitancia calculada: %.4f F\n', C);
fprintf('Capacitancia calculada: %.2f mF\n', C*1000);

disp(' ');
disp('Funcao de transferencia do Sistema B:');
disp('        1');
disp('G_B = ---------');
disp('        3s + 1');


% SISTEMA C - CAIXA PRETA

t = (0:20)';

u = [0 0 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1]';

y = [0.010 0.006 0.012 0.018 0.408 0.706 0.934 1.103 ...
     1.229 1.322 1.391 1.441 1.479 1.515 1.526 1.540 ...
     1.551 1.558 1.564 1.568 1.571]';

Ts = 1;

% Criacao do conjunto de dados
data = iddata(y,u,Ts);

% Identificacao da funcao de transferencia
GC = tfest(data,1,0);


% MOSTRAR MODELO IDENTIFICADO

disp(' ');
disp('SISTEMA C - CAIXA PRETA');

disp('Funcao de transferencia estimada:');
GC


% TEMPO PARA OS GRAFICOS

t_grafico = 0:0.01:20;


% RESPOSTAS DOS TRES SISTEMAS

% Sistema A
yA = (1/B) * (1 - exp(-(B/M)*t_grafico));

% Sistema B
yB = 1 - exp(-t_grafico/tau);


% Sistema C
% Simulacao utilizando o modelo identificado
[yC, tC] = step(GC, t_grafico);


% FIGURA 1 - TRES GRAFICOS VERTICAIS

figure;

subplot(3,1,1);

plot(t_grafico,yA,'LineWidth',1.5);

grid on;
xlabel('Tempo (s)');
ylabel('Velocidade');
title('Resposta ao degrau - Sistema A (Caixa Branca)');


subplot(3,1,2);

plot(t_grafico,yB,'LineWidth',1.5);

grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Resposta ao degrau - Sistema B (Caixa Cinza)');


subplot(3,1,3);

plot(tC,yC,'LineWidth',1.5);

grid on;
xlabel('Tempo (s)');
ylabel('Saida');
title('Resposta ao degrau - Sistema C (Caixa Preta)');


% FIGURA 2 - DADOS EXPERIMENTAIS DO SISTEMA C

figure;

subplot(2,1,1);

plot(t,u,'o-','LineWidth',1.2);

grid on;
xlabel('Tempo (s)');
ylabel('Entrada u');
title('Entrada experimental - Sistema C');


subplot(2,1,2);

plot(t,y,'o-','LineWidth',1.2);

grid on;
xlabel('Tempo (s)');
ylabel('Saida y');
title('Saida experimental - Sistema C');


% COMPARACAO DOS DADOS COM O MODELO

figure;

compare(data,GC);

grid on;
title('Comparacao entre dados experimentais e modelo identificado');

% Comentarios sobre os tipos de modelagem

% Caixa Branca:
% O Sistema A e classificado como caixa branca, pois seu modelo matematico
% e completamente conhecido. A funcao de transferencia foi obtida
% diretamente a partir dos parametros massa (M) e atrito (B).

% Caixa Cinza:
% O Sistema B e classificado como caixa cinza, pois a estrutura do modelo
% e conhecida, mas um de seus parametros precisa ser determinado.
% Neste caso, a capacitancia C foi calculada a partir da resistencia R
% e da constante de tempo experimental tau.

% Caixa Preta:
% O Sistema C e classificado como caixa preta, pois nao sao conhecidos
% previamente seu modelo matematico e seus parametros internos.
% A funcao de transferencia foi estimada a partir dos dados experimentais
% de entrada e saida utilizando a funcao tfest. O modelo obtido apresentou
% um ajuste de 99,2%% aos dados experimentais.