clc; clear; close all;

% Define the x range
x = linspace(-10, 10, 1000); 
a = -10:0.01:10;

% Compute the sinc function manually
y = sin(x)./x;

% Handle the singularity at x = 0
y(x == 0) = 1;

% Plot
figure;
plot(x, y, 'LineWidth', 2);
%plot(x, y);
grid on;
title('Unnormalized Sinc Function');
xlabel('x');
ylabel('sinc(x) = sin(x)/x');
