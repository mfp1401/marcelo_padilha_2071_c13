clc;
clear;
close all;


zeta = [0.35 0.55 0.70 0.80];
wn = [6 5 4 3.2];

nomes = {'Configuracao A', 'Configuracao B', ...
         'Configuracao C', 'Configuracao D'};

t = 0:0.001:8;



figure;
hold on;
grid on;


for i = 1:4

    z = zeta(i);
    w = wn(i);

    wd = w*sqrt(1-z^2);

    y = 1 - exp(-z*w*t) .* ...
        (cos(wd*t) + ...
        (z/sqrt(1-z^2))*sin(wd*t));

    plot(t, y, 'LineWidth', 2);



    polo1 = -z*w + 1i*wd;
    polo2 = -z*w - 1i*wd;



    Mp = exp((-z*pi)/sqrt(1-z^2));

    primeiro_pico = 1 + Mp;



    tp = pi/wd;



    indice10 = find(y >= 0.1, 1);
    indice90 = find(y >= 0.9, 1);

    tr = t(indice90) - t(indice10);


   
    fora_faixa = find(abs(y - 1) > 0.02);

    ts = t(fora_faixa(end));


    
    fprintf('\n==============================\n');
    fprintf('%s\n', nomes{i});
    fprintf('==============================\n');

    fprintf('Zeta: %.2f\n', z);
    fprintf('Frequencia natural: %.2f rad/s\n', w);

    fprintf('Polo 1: %.4f + %.4fj\n', ...
        real(polo1), imag(polo1));

    fprintf('Polo 2: %.4f - %.4fj\n', ...
        real(polo1), imag(polo1));

    fprintf('Sobressinal: %.2f %%\n', Mp*100);

    fprintf('Primeiro pico: %.4f\n', primeiro_pico);

    fprintf('Tempo de subida: %.3f s\n', tr);

    fprintf('Tempo de pico: %.3f s\n', tp);

    fprintf('Tempo de acomodacao (2%%): %.3f s\n', ts);

    fprintf('Valor final: %.2f\n', 1);

end


title('Resposta ao degrau das quatro configuracoes');
xlabel('Tempo (s)');
ylabel('Saida');

legend(nomes);

xlim([0 8]);

hold off;


fprintf('\n\n========================================\n');
fprintf('ANALISE DOS REQUISITOS\n');
fprintf('========================================\n');

fprintf('\nConfiguracao C: atende aos dois requisitos.\n');
fprintf('Configuracao D: atende aos dois requisitos.\n');

fprintf('\nConfiguracao escolhida: C\n');
fprintf('Motivo: menor tempo de subida entre as configuracoes validas.\n');


% =========================================================
% COMENTARIOS FINAIS
% =========================================================

% O aumento do coeficiente de amortecimento reduz o sobressinal,
% porem tende a deixar a resposta mais lenta.
%
% Entre as configuracoes que atendem aos requisitos, a configuracao
% C apresenta menor tempo de subida que a configuracao D, sendo
% portanto a melhor escolha.