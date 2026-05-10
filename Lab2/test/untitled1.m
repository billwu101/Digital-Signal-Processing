clc; clear;

[x1 , Fs] = audioread('lab2.wav');
x = x1(:,2);        

h = [-1 1];
y = conv(x,h);

%time = (1:length(y)) / Fs;          % 時間軸（秒）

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

