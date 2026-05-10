clear;

N = 1024 * 2;
n = 0:N-1;

w0 = 4*pi/5;

%x = sin(w0*n)+10*sin(2*w0*n);

x = sin(w0 * n);

s = spectrogram(x);

figure

spectrogram(x,'yaxis')

figure

[s,f,t] = spectrogram(x,'yaxis');

waterplot(s,f,t);