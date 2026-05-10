clear;

% Define the signal x[n]
n = 0:10^3;                  % n from 0 to 10
x = (0.5).^n;              % Example: x[n] = (0.9)^n (a decaying sequence)

% Define a grid of r and omega
r = linspace(0.01, 2, 10^3);      % Radius values
omega = linspace(-pi, pi, 10^3);   % Frequency values
[R, W] = meshgrid(r, omega);      % Create 2D grid

% Compute z = r * exp(jw)
Z = R .* exp(1j * W);

% Calculate Z-transform X(z) on the grid
X = zeros(size(Z));
for k = 1:length(n)
    X = X + x(k) .* (Z.^(-n(k)));
end

%X = 1 ./ (Z - 0.5);                 % For x(t) = e^{-a t}, Laplace transform is 1 / (s + a)

% Plot the magnitude |X(z)|
figure;
surf(r .* cos(W), r .* sin(W), abs(X), 'EdgeColor', 'none');
xlabel('Real Part of z');
ylabel('Imaginary Part of z');
zlabel('|X(z)|');
title('3D Plot of Z-transform Magnitude');
colorbar;
grid on;
view(45, 30);  % Nice viewing angle
