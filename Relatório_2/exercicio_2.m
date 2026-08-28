clc;
clear;
close all;


R = 2000;
tau = 2.5;

% Calculo da capacitancia

C = tau / R;

% Mostrar capacitancia

fprintf('Valor da capacitancia: %.5f F\n', C);
fprintf('Valor da capacitancia: %.2f mF\n', C * 1000);


% FUNCAO DE TRANSFERENCIA


disp(' ');
disp('Funcao de transferencia do circuito RC:');
disp('        1');
disp('G(s) = ---------');
disp('       2.5s + 1');

% RESPOSTA AO DEGRAU DURANTE 15 SEGUNDOS

t = 0:0.01:15;

y = 1 - exp(-t/tau);

figure;

plot(t, y, 'LineWidth', 1.5);

grid on;

xlabel('Tempo (s)');
ylabel('Amplitude');

title('Resposta ao degrau - Circuito RC');


% VETOR DE RESISTENCIAS

Rteste = 100:100:10000;

% Constante de tempo para cada resistencia

tau_teste = Rteste * C;


% COMPARACAO DE ESCALAS

figure;

% 1 - Escala comum nos dois eixos

subplot(2,2,1);

plot(Rteste, tau_teste, 'LineWidth', 1.5);

grid on;

xlabel('Resistencia (Ohms)');
ylabel('Constante de tempo (s)');

title('Escala comum');


% 2 - Escala logaritmica apenas no eixo vertical

subplot(2,2,2);

semilogy(Rteste, tau_teste, 'LineWidth', 1.5);

grid on;

xlabel('Resistencia (Ohms)');
ylabel('Constante de tempo (s)');

title('Escala logaritmica no eixo vertical');


% 3 - Escala logaritmica apenas no eixo horizontal


subplot(2,2,3);

semilogx(Rteste, tau_teste, 'LineWidth', 1.5);

grid on;

xlabel('Resistencia (Ohms)');
ylabel('Constante de tempo (s)');

title('Escala logaritmica no eixo horizontal');


% 4 - Escala logaritmica nos dois eixos

subplot(2,2,4);

loglog(Rteste, tau_teste, 'LineWidth', 1.5);

grid on;

xlabel('Resistencia (Ohms)');
ylabel('Constante de tempo (s)');

title('Escala logaritmica nos dois eixos');