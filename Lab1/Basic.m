clear; clc; close all;
[y, fs] = audioread('lab1.wav');
%[y, fs] = audioread('0001.mp3');
audiowrite ( 'm150.wav', y * 150, fs);
audiowrite( 'e150.wav', y / 150, fs);
audiowrite( 'm10.wav', y, 2*fs);
audiowrite( 'e10.wav', y, fs/2);

% m = min (y);
% M = max(y);
even = mean (y,2);

time = (1:length(y))./fs;


[m10, fsm] = audioread ('m10.wav');
[e10, fse] = audioread ('e10.wav');


figure
subplot(3, 2, 1); plot(time, y); axis('tight')
title('原音');
subplot(3, 2, 2); plot(time, y*150); axis('tight')
title('150倍振幅');
subplot(3, 2, 3); plot(time, y/150); axis('tight')
title('1/150倍振幅');
subplot (3, 2, 4);
plot(time/2, m10); axis('tight')
title('2倍頻率');
subplot (3, 2, 5);
plot(time*2, e10); axis('tight')
title('1/2倍頻率');

% 
% figure
% subplot(3,2,1); specgram(mean(y,2),512, fs);
% title('原音頻詣');
% subplot(3,2,2); specgram(mean((y*150),2),512, fs);
% title('150倍振幅頻諧');
% subplot(3,2,3); specgram(mean((y/150),2),512, fs);
% title('1/150倍振幅頻詣');
% subplot (3,2,4); specgram(mean(m10,2), 512, fsm) ;
% title('2頻率');
% subplot (3,2,5); specgram(mean(e10,2) ,512, fse);
% title('1/2頻率');

figure
subplot(3,2,1); spectrogram(mean(y,2),hamming(128),64,512, fs);
title('原音頻詣');
subplot(3,2,2); spectrogram(mean((y*150),2),hamming(128),64,512, fs);
title('150倍振幅頻諧');
subplot(3,2,3); spectrogram(mean((y/150),2),hamming(128),64,512, fs);
title('1/150倍振幅頻詣');
subplot (3,2,4); spectrogram(mean(m10,2),hamming(128),64, 512, fsm) ;
title('2頻率');
subplot (3,2,5); spectrogram(mean(e10,2),hamming(128),64,512, fse);
title('1/2頻率');


figure

[s,f,t] = spectrogram(mean(y,2),hamming(1280),64,512, fs);

waterplot(s,f,t);