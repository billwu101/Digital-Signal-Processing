close all; clear;

% 輸入各通道增益
gain_low = input('gain for Lowpass filter=? ');
gain_high = input( 'gain for Highpass filter=?');
gain_band1 = input('gain for Bandpass1 filter=? ');
gain_band2 = input('gain for Bandpass2 filter=? ');


% gain_low = 5;
% gain_high = 5;
% gain_band1 = 10;
% gain_band2 = 10;


% 輸入音檔
song = audioread ('song.wav');

in_LP = filter(LowpassIIR, song); % low pass filter
in_HP = filter(HighpassIIR, song); % high pass filter
in_BP1 = filter(BandpassIIR, song); % band pass filter1
in_BP2 = filter(Bandpass2IIR, song); % band pass

figure;
[hL wL] = freqz(LowpassIIR,128) ;
[hH wH] = freqz(HighpassIIR,128);
[hB1 wB1] = freqz(BandpassIIR,128);
[hB2 wB2] = freqz(Bandpass2IIR,128);

subplot(411);plot(wL/pi*4000,20*log10(abs(hL)),'-*');axis([0,4000,-60,5]);
title('lowpass filter');
subplot(412);plot(wH/pi*4000,20*log10(abs(hH)),'-*');axis([0,4000,-60,5]);
title('highpass filter');
subplot(413);plot(wB1/pi*4000,20*log10(abs(hB1)),'-*');axis([0,4000, -60,5]);
title( 'bandpass filter1');
subplot(414);plot(wB2/pi*4000,20*log10(abs(hB2)),'-*');axis([0,4000,-60,5]);
title('bandpass filter2');

figure;
subplot (611); specgram(song, 128,8000); axis('tight');
title( 'IIR Spectrum');
subplot(612); specgram(in_LP,128,8000); axis('tight');
title('After LowPass Filter');
subplot(613); specgram(in_HP,128,8000); axis('tight');
title('After HighPass Filter');
subplot (614); specgram(in_BP1,128,8000); axis('tight');
title('After BandPass Filter1');
subplot(615); specgram(in_BP2,128,8000); axis('tight');
title('After BandPass Filter2');

out = (in_LP*gain_low + in_HP*gain_high + in_BP1*gain_band1 + in_BP2*gain_band2)/(gain_low + gain_high + gain_band1 + gain_band2);
subplot (616); specgram(out, 128,8000); axis('tight');
title('After Equalizer');
% 輸出音檔（取樣頻率8000hz）
audiowrite( 'IIRAfterBandpassFilter2.wav', in_BP2, 8000);
audiowrite( 'IIRAfterBandpassFilter1.wav', in_BP1, 8000) ;
audiowrite('IIRAfterHighpassFilter.wav', in_HP, 8000);
audiowrite('IIRAfterLowpassFilter.wav', in_LP,8000);
audiowrite( 'IIRAfterFilter.wav', out, 8000);