clc; clear;
% Define the signal parameter
a = 2;   % Decay rate for x(t) = e^{-a t} * u(t)



omega_S = 0.1;
omega_Scalar = 1e3;

% Create a grid of sigma (real part) and omega (imaginary part)
sigma = linspace(-3, -1, 10e3);     % Real axis
omega = linspace(-omega_S, omega_S, omega_Scalar);   % Imaginary axis
[Sigma, Omega] = meshgrid(sigma, omega);

% Define s = sigma + j*omega
s = Sigma + 1j * Omega;

% Calculate the Laplace Transform X(s)
X = 1 ./ (s + a);    % For x(t) = e^{-a t}, Laplace transform is 1 / (s + a)

% Plot the magnitude |X(s)|
figure;
surf(Sigma, Omega, abs(X), 'EdgeColor', 'none');
xlabel('Real part \sigma');
ylabel('Imaginary part j\omega');
zlabel('|X(s)|');
title('3D Plot of Laplace Transform Magnitude');
colorbar;
grid on;
view(45, 30);  % Adjust view angle
