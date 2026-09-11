clc;
clear;
close all;


K_A = 2;
tau_A = 1.2;

polo_A = -1/tau_A;

ganho_A = K_A;

valor_final_A = K_A;

tempo_subida_A = 2.2*tau_A;

tempo_acomodacao_A = 4*tau_A;



wn_B = 4;
zeta_B = 0.7;

wd_B = wn_B*sqrt(1-zeta_B^2);

polo_B1 = -zeta_B*wn_B + 1i*wd_B;
polo_B2 = -zeta_B*wn_B - 1i*wd_B;

ganho_B = 32/16;

valor_final_B = ganho_B;


tempo_pico_B = pi/wd_B;

Mp_B = exp((-zeta_B*pi)/sqrt(1-zeta_B^2));

primeiro_pico_B = valor_final_B*(1 + Mp_B);




t = 0:0.001:8;



y_A = K_A*(1 - exp(-t/tau_A));



y_B = valor_final_B * ...
    (1 - exp(-zeta_B*wn_B*t) .* ...
    (cos(wd_B*t) + ...
    (zeta_B/sqrt(1-zeta_B^2))*sin(wd_B*t)));



indice10_B = find(y_B >= 0.1*valor_final_B, 1);
indice90_B = find(y_B >= 0.9*valor_final_B, 1);

tempo_subida_B = t(indice90_B) - t(indice10_B);


fora_faixa_B = find(abs(y_B - valor_final_B) > ...
                    0.02*valor_final_B);

tempo_acomodacao_B = t(fora_faixa_B(end));



fprintf('========================================\n');
fprintf('DEGRAU UNITARIO\n');
fprintf('========================================\n');

fprintf('\nEQUIPAMENTO A - PRIMEIRA ORDEM\n');
fprintf('Polo: %.4f\n', polo_A);
fprintf('Ganho em regime permanente: %.2f\n', ganho_A);
fprintf('Valor final: %.2f\n', valor_final_A);
fprintf('Tempo de subida: %.3f s\n', tempo_subida_A);
fprintf('Tempo de acomodacao: %.3f s\n', tempo_acomodacao_A);

fprintf('\nEQUIPAMENTO B - SEGUNDA ORDEM\n');
fprintf('Polo 1: %.4f + %.4fj\n', ...
    real(polo_B1), imag(polo_B1));
fprintf('Polo 2: %.4f - %.4fj\n', ...
    real(polo_B1), imag(polo_B1));

fprintf('Frequencia natural: %.2f rad/s\n', wn_B);
fprintf('Coeficiente de amortecimento: %.2f\n', zeta_B);
fprintf('Ganho em regime permanente: %.2f\n', ganho_B);
fprintf('Valor final: %.2f\n', valor_final_B);
fprintf('Tempo de subida: %.3f s\n', tempo_subida_B);
fprintf('Tempo de pico: %.3f s\n', tempo_pico_B);
fprintf('Primeiro pico: %.3f\n', primeiro_pico_B);
fprintf('Sobressinal: %.2f %%\n', Mp_B*100);
fprintf('Tempo de acomodacao: %.3f s\n', tempo_acomodacao_B);


figure;

plot(t, y_A, 'LineWidth', 2);
hold on;

plot(t, y_B, 'LineWidth', 2);

grid on;

title('Resposta ao degrau unitario');
xlabel('Tempo (s)');
ylabel('Saida');

legend('Equipamento A - 1a ordem', ...
       'Equipamento B - 2a ordem');

xlim([0 8]);

hold off;



amplitude = 1.5;

y_A_15 = amplitude*K_A*(1 - exp(-t/tau_A));

y_B_15 = amplitude*valor_final_B * ...
    (1 - exp(-zeta_B*wn_B*t) .* ...
    (cos(wd_B*t) + ...
    (zeta_B/sqrt(1-zeta_B^2))*sin(wd_B*t)));

novo_valor_final = amplitude*2;

novo_primeiro_pico_B = amplitude*primeiro_pico_B;


fprintf('\n========================================\n');
fprintf('DEGRAU DE AMPLITUDE 1.5\n');
fprintf('========================================\n');

fprintf('Novo valor final dos dois equipamentos: %.2f\n', ...
    novo_valor_final);

fprintf('Primeiro pico do equipamento B: %.3f\n', ...
    novo_primeiro_pico_B);



figure;

plot(t, y_A_15, 'LineWidth', 2);
hold on;

plot(t, y_B_15, 'LineWidth', 2);

grid on;

title('Resposta ao degrau de amplitude 1.5');
xlabel('Tempo (s)');
ylabel('Saida');

legend('Equipamento A - 1a ordem', ...
       'Equipamento B - 2a ordem');

xlim([0 8]);

hold off;


% =========================================================
% COMENTARIOS FINAIS
% =========================================================

% O equipamento B apresenta uma resposta mais rapida que o
% equipamento A, com menor tempo de subida e acomodacao.
%
% O equipamento A nao apresenta sobressinal, enquanto o
% equipamento B apresenta um pequeno sobressinal de aproximadamente 4.6%.
%
% Os dois equipamentos possuem o mesmo ganho em regime permanente,
% portanto atingem o mesmo valor final para uma mesma entrada.