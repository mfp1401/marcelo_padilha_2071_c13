clc;
clear;
close all;

wn = 5;

sistemas = {
    [1 3 25], 'Sistema A';
    [1 10 25], 'Sistema B';
    [1 16 25], 'Sistema C'
};

t = 0:0.01:8;

figure;
hold on;
grid on;

for i = 1:3

    den = sistemas{i,1};

    polos = roots(den);

    zeta = den(2)/(2*wn);

    if zeta < 1
        wd = wn*sqrt(1-zeta^2);

        y = 1 - exp(-zeta*wn*t) .* ...
            (cos(wd*t) + ...
            (zeta/sqrt(1-zeta^2))*sin(wd*t));

    elseif zeta == 1

        y = 1 - exp(-wn*t).*(1 + wn*t);

    else

        p1 = polos(1);
        p2 = polos(2);

        A = -p2/(p1-p2);
        B = p1/(p1-p2);

        y = 1 + A*exp(p1*t) + B*exp(p2*t);

    end

    plot(t, y, 'LineWidth', 2);

    fprintf('\n%s\n', sistemas{i,2});
    fprintf('Frequencia natural: %.2f rad/s\n', wn);
    fprintf('Coeficiente de amortecimento: %.2f\n', zeta);
    fprintf('Polos:\n');
    disp(polos);
    fprintf('Ganho em regime permanente: %.2f\n', 1);

end

title('Resposta ao degrau dos tres sistemas');
xlabel('Tempo (s)');
ylabel('Saida');
legend('Sistema A', 'Sistema B', 'Sistema C');

hold off;



figure;
hold on;
grid on;

for i = 1:3

    polos = roots(sistemas{i,1});

    plot(real(polos), imag(polos), 'x', ...
        'MarkerSize', 12, 'LineWidth', 2);

end

title('Posicao dos polos dos tres sistemas');
xlabel('Parte real');
ylabel('Parte imaginaria');

legend('Sistema A', 'Sistema B', 'Sistema C');

xline(0);
yline(0);

hold off;


% ---------------------------------------------------------
% CONCLUSAO
% ---------------------------------------------------------

% O Sistema A e subamortecido e apresenta sobressinal,
% portanto nao atende a aplicacao.
%
% O Sistema B e criticamente amortecido, nao apresenta
% sobressinal e possui a resposta mais rapida entre os
% sistemas que atendem a condicao da aplicacao.