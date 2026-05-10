clc; clear; close all;

[x1 , Fs] = audioread('lab2.wav');
x = x1(:,2);

h = ones(1,(length(x))) / (length(x) + 1);
y = conv(x,h);

figure;
subplot(4,1,1);
plot(x/max(abs(x))); grid;          %（1）輸入訊號之波形
title('Input signal');
axis('tight');
v = axis;


subplot(4,1,2);
plot(y/max(abs(y))); grid;         %（6）輸出訊號之波形
title('Output signal')


axis (v);
subplot(4,1,3);
specgram(x); grid;                  %（2）輸入訊號之頻譜
title('Input spectrum')
v = axis;


subplot(4,1,4);
specgram(y); grid;                  % （7）輸出訊號之頻譜
title('Output spectrum')
axis (v);


figure;
freqz(h,1,512);                     % （5）系統之頻率響應H（e^jw）

figure
stem(h); 

audiowrite('output(Moving Average).wav', y, 48000)
