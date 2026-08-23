clc;
clear;
close all;

% Valores de x e y

x = 1:0.1:10;
y = 1:0.1:20;

% Criacao da malha

[X, Y] = meshgrid(x, y);

% Funcao da superficie

Z = sin(X) + cos(Y);

% Criacao da figura

figure;

% Superficie 3D

subplot(1, 2, 1);
surf(X, Y, Z);

xlabel('X');
ylabel('Y');
zlabel('Z');
title('Superficie z = sen(x) + cos(y)');

% Aparencia e cores

shading interp;
colormap(parula);
colorbar;
grid on;

% Curvas de nivel

subplot(1, 2, 2);
contour(X, Y, Z, 20);

xlabel('X');
ylabel('Y');
title('Curvas de nivel');

colorbar;
grid on;