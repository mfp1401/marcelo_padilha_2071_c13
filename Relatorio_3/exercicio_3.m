clc;
clear;
close all;


wn1 = 4;
zeta1 = 0.35;

polos1 = roots([1 2.8 16]);

wd1 = wn1*sqrt(1-zeta1^2);

Mp1 = exp((-zeta1*pi)/sqrt(1-zeta1^2));

yp1 = 1 + Mp1;

tp1 = pi/wd1;


wn2 = 5;
zeta2 = 0.65;

polos2 = roots([1 6.5 25]);

wd2 = wn2*sqrt(1-zeta2^2);

Mp2 = exp((-zeta2*pi)/sqrt(1-zeta2^2));

yp2 = 1 + Mp2;

tp2 = pi/wd2;




t = 0:0.001:8;



y1 = 1 - exp(-zeta1*wn1*t) .* ...
    (cos(wd1*t) + ...
    (zeta1/sqrt(1-zeta1^2))*sin(wd1*t));




y2 = 1 - exp(-zeta2*wn2*t) .* ...
    (cos(wd2*t) + ...
    (zeta2/sqrt(1-zeta2^2))*sin(wd2*t));



indice50_1 = find(y1 >= 0.5, 1);
t50_1 = t(indice50_1);

indice50_2 = find(y2 >= 0.5, 1);
t50_2 = t(indice50_2);



indice10_1 = find(y1 >= 0.1, 1);
indice90_1 = find(y1 >= 0.9, 1);
tr1 = t(indice90_1) - t(indice10_1);

indice10_2 = find(y2 >= 0.1, 1);
indice90_2 = find(y2 >= 0.9, 1);
tr2 = t(indice90_2) - t(indice10_2);




fora1 = find(abs(y1 - 1) > 0.02);
ts1 = t(fora1(end));

fora2 = find(abs(y2 - 1) > 0.02);
ts2 = t(fora2(end));


fprintf('================ SISTEMA 1 ================\n');
fprintf('Valor final: %.2f\n', 1);
fprintf('Tempo para 50%%: %.3f s\n', t50_1);
fprintf('Tempo de subida: %.3f s\n', tr1);
fprintf('Tempo de pico: %.3f s\n', tp1);
fprintf('Primeiro pico: %.3f\n', yp1);
fprintf('Sobressinal: %.2f %%\n', Mp1*100);
fprintf('Tempo de acomodacao: %.3f s\n', ts1);
fprintf('Frequencia natural: %.2f rad/s\n', wn1);
fprintf('Coeficiente de amortecimento: %.2f\n', zeta1);
fprintf('Polos:\n');
disp(polos1);


fprintf('================ SISTEMA 2 ================\n');
fprintf('Valor final: %.2f\n', 1);
fprintf('Tempo para 50%%: %.3f s\n', t50_2);
fprintf('Tempo de subida: %.3f s\n', tr2);
fprintf('Tempo de pico: %.3f s\n', tp2);
fprintf('Primeiro pico: %.3f\n', yp2);
fprintf('Sobressinal: %.2f %%\n', Mp2*100);
fprintf('Tempo de acomodacao: %.3f s\n', ts2);
fprintf('Frequencia natural: %.2f rad/s\n', wn2);
fprintf('Coeficiente de amortecimento: %.2f\n', zeta2);
fprintf('Polos:\n');
disp(polos2);



figure;

plot(t, y1, 'LineWidth', 2);
hold on;

plot(t, y2, 'LineWidth', 2);

yline(1, '--');
yline(1.02, ':');
yline(0.98, ':');

grid on;

title('Resposta ao degrau dos dois sistemas');
xlabel('Tempo (s)');
ylabel('Saida');

legend('Sistema 1', 'Sistema 2', ...
    'Valor final', 'Limite +2%', 'Limite -2%');

xlim([0 8]);

hold off;


% =========================================================
% CONCLUSAO
% =========================================================

% O Sistema 1 apresenta sobressinal elevado e tempo de
% acomodacao superior ao limite especificado pela aplicacao.
%
% O Sistema 2 apresenta sobressinal inferior a 10% e tempo
% de acomodacao inferior a 1.5 s, portanto atende aos requisitos.