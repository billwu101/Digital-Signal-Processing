clc; clear; close all;
% Define function
x = 0:0.1:1;
f = x.^2;

% Step size
h = x(2) - x(1);

% Forward difference approximation
forward_diff = diff(f) / h;

% Define points for plotting (excluding last point)
x_diff = x(1:end-1);

% Plot
plot(x, f, 'b-', x_diff, forward_diff, 'ro-');
%plot(x);
%plot(x, f, 'b-');
%legend('f(x)', 'Forward Difference Approximation');
xlabel('x');
ylabel('Value');
title('Forward Difference Approximation');
%%

clc; clear;

x = 0:0.1:10;
[x1 , Fs] = audioread('lab2.wav');
f = x1(:,2);
f = f';

% Step size
%h = x(2) - x(1);

% Forward difference approximation
forward_diff = diff(f) / 1;

% Define points for plotting (excluding last point)
x_diff = x(1:end-1);

figure;
subplot(4,1,1);
% Plot
plot(f/max(abs(f)),'b-');
%legend('f(x)', 'Forward Difference Approximation');
xlabel('x');
ylabel('Value');
title('Forward Difference Approximation(Input)');


subplot(4,1,2);
% Plot
plot(forward_diff/max(abs(forward_diff)),'ro-');
%legend('f(x)', 'Forward Difference Approximation');
xlabel('x');
ylabel('Value');
title('Forward Difference Approximation(Output)');
