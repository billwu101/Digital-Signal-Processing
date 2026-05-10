figure
f = 10000; 
w = 2*pi*f;
phi = pi/4;
f_mom = 2;
t = time;
A = 1;
s = A * cos(w*t + 500*cos(2*pi*f_mom*t) + phi);
subplot (2,2,1); plot(t(1:250),s(1:250)); axis('tight')
subplot (2,2,2); plot(t(251:500),s(251:500)); axis('tight')
title('FM');
subplot(2,1,2); specgram(s)