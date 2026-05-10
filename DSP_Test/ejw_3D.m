clc;
% Define w
w = linspace(0, 4*pi, 500);  % 0 to 4π for a double loop

% Calculate real and imaginary parts
x = cos(w);  % Real part
y = sin(w);  % Imaginary part
z = w;       % Use w as the third dimension

% Plot in 3D
figure;
plot3(x, y, z, 'LineWidth', 2);
grid on;
xlabel('Real Part');
ylabel('Imaginary Part');
zlabel('w (Angle)');
title('3D Plot of e^{jw}');
axis equal;
