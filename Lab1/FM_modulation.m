clear;
% FM Modulation Example in MATLAB

% Parameters
fc = 100;       % Carrier frequency (Hz)
fs = 1000;      % Sampling frequency (Hz)
t = 0:1/fs:1;   % Time vector (1 second)
Am = 1;         % Message amplitude
Ac = 1;         % Carrier amplitude
kf = 50;        % Frequency sensitivity (Hz per unit amplitude)

% Message signal (e.g., a simple sine wave)
fm = 5;         % Message frequency (Hz)
m_t = Am * cos(2*pi*fm*t);  % Message signal

% Integrate the message signal
int_m_t = cumsum(m_t) / fs;

% FM Modulated signal
s_t = Ac * cos(2*pi*fc*t + 2*pi*kf*int_m_t);

% Plot
figure;
subplot(3,1,1);
plot(t, m_t);
title('Message Signal m(t)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,2);
plot(t, cos(2*pi*fc*t));
title('Carrier Signal c(t)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,3);
plot(t, s_t);
title('FM Modulated Signal s(t)');
xlabel('Time (s)');
ylabel('Amplitude');
