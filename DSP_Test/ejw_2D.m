% Define the range for w
w = linspace(0, 2*pi, 500);  % from 0 to 2π

% Compute e^(jw)
ejw = exp(1j * w);  % 1j is the imaginary unit in MATLAB

% Plot
figure;
plot(real(ejw), imag(ejw), 'LineWidth', 2);
axis equal;
grid on;
xlabel('Real Part');
ylabel('Imaginary Part');
title('Plot of e^{jw} in the Complex Plane');

