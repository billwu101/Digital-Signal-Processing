figure
fc=10000;
fm=1000;
A=1;
M=0.9; 
mx= M.*cos(2*pi*fm*t);
c= A*sin (2*pi*fc*t) ;
am=c+A*M/2*(sin(2*pi*(fc+fm)*t+phi)+sin(2*pi*(fc-fm)*t-phi));
subplot(2,2,1); plot(t(1:250),am(1:250)); axis('tight')
subplot(2,2,2); plot(t(251:500),am(251:500)); axis('tight')
subplot(2,1,2); specgram(am)
title('AM');