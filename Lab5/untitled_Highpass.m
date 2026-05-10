clear; close all;
[x, fs] = audioread ('lab1.wav');
x = x(1:10*fs); % 取前 10 秒
x = x(:);
L = length(x);
N = 512;                                %設定 frame 長度 N = 512
hopsize = N/2;                          %hop size 為一半（重壘 50%）
win = hann (N+1);
win = win(1:end - 1);                   %E1Fhann window




num_frame = 2 * floor(L/N) - 2;         %frame數量計算
x = x(1:(num_frame + 1) * (N/2));
x = x(:);

                                        % ==== 設計 High pass 波形

f_cut = 10000;
h = fir1(128, f_cut/(fs/2),'high');
N_taps = length(h) ;
y = zeros(length(x) + N_taps - 1,1);    % 創建為@的序列，用於儲存frame翰出


% ==== FFT 資訊====
N_zp = 1024;
df = fs / N_zp;
ff = 0:df: (N_zp-1) * df;
x_zp = zeros (N_zp,1);
h_zp = zeros (N_zp,1);
h_zp (1:N_taps) = h;

H = fft(h_zp);                          %系統響應轉成頻域

tic

for mm = 1 : num_frame
                                        % ==== 計算每個frame從原始訊號的何處開始與結束 ====
    t_start = (mm-1)*hopsize;
    tt = (t_start+1): (t_start+N);

    % ====増加hann window =ニ==

    x_win = x(tt).*win;
    x_zp(1:N)= x_win;
    

    % ==== 以FFT 代替 linear convolution運算 ====

    X = fft(x_zp);              %轉成頻域訊號
    Y = X .* H;                 % 頻域相乘取代時域卷積
    y_win = ifft(Y);            %轉換回時域訊號
                                % ==== 將菌前frame的運算結果壘加上前一個frame的算結果 ニニニ=
    tt2 = 1: (N + N_taps-1);
    y(t_start + tt2) = y(t_start+tt2)+ y_win(tt2);
end 

toc;



figure;
plot((0:length(x)-1)/fs, x, 'b'); hold on;
plot ((0:length(y)-1)/fs, y, 'r');
xlabel( 'Time (s) ');
ylabel( 'Amplitude');
legend( 'Original', 'Filtered');
title( 'Time-Domain Waveform');


figure;
% 原始訊號的 Spectrogram
subplot (2,1,1);
specgram(x, 512, fs, hann(512), 256);
title('Spectrogram of Original Signal');
ylabel( 'Frequency (Hz)');
xlabel( 'Time (s) ');
colorbar;
% 海波後訊號的 Spectrogram

subplot (2,1,2);
specgram(y, 512, fs, hann(512), 256);
title('Spectrogram of Filtered Signal');
ylabel('Frequency (Hz) ');
xlabel( 'Time (s) ');
colorbar;



% ==== 與一般的conv比鼓結果 ====
y_direct = conv(x, h);
figure;
plot ((0: length(y)-1)/fs, y, 'r'); hold on; plot((0:length(y_direct)-1)/fs, y_direct, 'g--');
xlabel( 'Time (5)');
ylabel( 'Amplitude');
legend('OLA Output', 'Direct Filter Output');
title('Time Domain Comparison');

figure;
subplot (2,1,1);
specgram(y, 512, fs, hann(512), 256);
title('Spectrogram of OLA Output');
subplot(2,1,2);
specgram(y_direct, 512, fs, hann(512), 256);
title('Spectrogram of Direct Filter Output');