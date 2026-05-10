
r = linspace(0.01, 1, 10^3);      % Radius values
omega = linspace(-pi, pi, 10^3);   % Frequency values
[R, W] = meshgrid(r, omega);      % Create 2D grid

% Compute z = r * exp(jw)
Z = R .* exp(1j * W);

X = 1 ./ (Z - 0.5);    % Z - transform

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
