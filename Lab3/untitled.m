clear;close all;
[x, fs] = audioread('lab1.wav');
x = x(:,1);

L = 2;
x_up = upsample(x, L);

M = 2;
x_down = downsample(x, M);

t_orig = (0:length(x)-1)/fs;
t_up = (0:length(x_up)-1)/(fs * L);
t_down = (0:length(x_down) -1)/(fs / M);


figure;
subplot (3,1,1);
plot(t_orig,x);title('原始資訊波形');xlabel('時間（s)');
subplot (3,1,2); 
plot(t_up, x_up);title('上採樣波形');xlabel('時間（s)');
subplot (3,1,3);
plot(t_down, x_down); title('下採樣波形'); xlabel('時間 (s)');
window = 256;
noverlap = 128;
nfft = 512;

figure;
subplot (3,1,1);
specgram(x, nfft, fs, window, noverlap);
%spectrogram(x,hamming(128),64,512, fs);
title('原始音訊頻譜圖');
ylabel('頻率 (Hz)');
subplot (3,1,2);
specgram(x_up, nfft, fs*L, window, noverlap);
%spectrogram(x_up,hamming(128),64,512, fs*L);
title(['上採樣', num2str(L),' 倍 頻譜圖']);
ylabel('頻率 （Hz）');
subplot (3,1,3);
specgram(x_down, nfft, fs/M, window, noverlap);
%spectrogram(x_down,hamming(128),64,512, fs/M);
title(['下採樣', num2str(M),'倍 頻譜圖']);
ylabel('頻率 （Hz）');
xlabel('時間 (s)');

figure;
subplot (3,1,1);
%specgram(x, nfft, fs, window, noverlap);
spectrogram(x,hamming(128),64,512, fs);
title('原始音訊頻譜圖');

subplot (3,1,2);
%specgram(x_up, nfft, fs*L, window, noverlap);
spectrogram(x_up,hamming(128),64,512, fs*L);
title(['上採樣', num2str(L),' 倍 頻譜圖']);

subplot (3,1,3);
%specgram(x_down, nfft, fs/M, window, noverlap);
spectrogram(x_down,hamming(128),64,512, fs/M);
title(['下採樣', num2str(M),'倍 頻譜圖']);


%spectrogram(mean(y,2),hamming(128),64,512, fs);