t = -10:0.01:10; % time vector from -10 to 10
u = heaviside(t); % built-in MATLAB heaviside function
plot(t, u, 'LineWidth', 2);
xlabel('Time');
ylabel('Amplitude');
title('Unit Step Function (Heaviside)');
grid on;
axis([-10 10 -0.5 1.5]);
