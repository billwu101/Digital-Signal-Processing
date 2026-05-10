%%
% • 繪製頻率響應H（e^jw）、脈衝響應h［n］波形

h = [-1 1];
y = conv(x,h);

figure;
freqz(h,1,512);                     % （5）系統之頻率響應H（e^jw）

figure
stem(h);                            %（4）系統響應h［n］

%audiowrite('input.wav', x, 8000)
%audiowrite('output.wav', y, 8000)