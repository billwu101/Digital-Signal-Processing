clc
clear
% input('press any key to read the wavefile');
[x1 , Fs] = audioread('lab2.wav');              % 輸入音檔
x = x1(:,2);                                    % 因輸入訊號為雙軌，故取其中一個

% Ts = 1 / Fs;                                  % 取樣週期
% n = 1:1ength(x1);                              % 離散時間樣本點
% T= n * Ts；%時間軸（秒）

T = (1:length(x)) / Fs;
f = 72;
w = 2 * pi * f;
S = cos(w * T);                                 % 假設一個訊號
S1 = cos (w * (2 * T)) ;
S2 = cos(w * (T/2)) ;


figure;
subplot(4,1,1); plot(S);   grid on;             %cos訊號之波形
subplot(4,1,2); plot(S1);  grid on;
subplot(4,1,3); plot(S2);  grid on;
subplot(4,1,4); plot(T,x); grid on;             %(1)輸入訊號之波

