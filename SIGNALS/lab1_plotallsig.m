%% Plot various signals, given sampling interval

% Choose the sampling period (delta)
samplIntrvl = 0.009;
% For smaller intervals, only the QC signal changes in shape significantly.
qcSamplIntvl = 0.002;

% Time samples t = n*delta
timeVec = 0:samplIntrvl:1.0;
qcTimeVec = 0:qcSamplIntvl:1.0;
% Number of samples
nSamples = length(timeVec);
qcSamples = length(qcTimeVec);
fprintf('Number of samples in QC signal: %i\n',qcSamples);
fprintf('Number of samples in other signals: %i\n', nSamples)

% Generate the signals
% 1. Quadratic chirp signal
qcParams = [10,3,3,10];
qcSig = quadChirpSig(qcTimeVec,qcParams);

% 2. Sinusoidal signal
sinParams = [10,5,pi/2];
sinSig = sinsig(timeVec,sinParams);

% 3. Linear Chirp signal
lcParams = [10,5,3,pi/2];
lcSig = linechirpsig(timeVec,lcParams);

% 4. Sine-Gaussian signal
sgParams = [10,0.5,0.25,5,pi/2];
sgSig = singausssig(timeVec,sgParams);

% 5. Frequency modulated (FM) sinusoid
fmParams = [10,3,5,3];
fmSig = fmsinsig(timeVec,fmParams);

% 6. Amplitude modulated (AM) sinusoid
amParams = [10,5,3,pi/2];
amSig = amsinsig(timeVec,amParams);

% 7. AM-FM sinusoid
amfmParams = [10,3,5,3];
amfmSig = amfmsinsig(timeVec,amfmParams);

% 8. Linear transient chirp signal
ltcParams = [10,0.25,5,3,pi/2,0.5];
ltcSig = ltchirpsig(timeVec,ltcParams);


% Plot all 8 signals 
markersize = 15;
figure(1);
subplot(2,4,1)
plot(qcTimeVec,qcSig,'Marker','.','MarkerSize',markersize);
title('QC signal');
xlabel('Time (sec)');

subplot(2,4,2)
plot(timeVec,sinSig,'Marker','.','MarkerSize',markersize);
title('Sine signal');
xlabel('Time (sec)');

subplot(2,4,3)
plot(timeVec,lcSig,'Marker','.','MarkerSize',markersize);
title('LC signal');
xlabel('Time (sec)');

subplot(2,4,4)
plot(timeVec,sgSig,'Marker','.','MarkerSize',markersize);
title('Sine-Gauss signal');
xlabel('Time (sec)');

subplot(2,4,5)
plot(timeVec,fmSig,'Marker','.','MarkerSize',markersize);
title('FM signal');
xlabel('Time (sec)');

subplot(2,4,6)
plot(timeVec,amSig,'Marker','.','MarkerSize',markersize);
title('AM signal');
xlabel('Time (sec)');

subplot(2,4,7)
plot(timeVec,amfmSig,'Marker','.','MarkerSize',markersize);
title('AM-FM signal');
xlabel('Time (sec)');

subplot(2,4,8)
plot(timeVec,ltcSig,'Marker','.','MarkerSize',markersize);
title('LTC signal');
xlabel('Time (sec)');
%title('Sampled signal');

%===============================================
% Plot the periodograms
%===============================================
% Length of data 
dataLen = timeVec(end)-timeVec(1);
% DFT sample corresponding to Nyquist frequency
kNyq = floor(nSamples/2)+1;
% Positive Fourier frequencies (for plot)
posFreq = (0:(kNyq-1))*(1/dataLen);

% For QC signal
qcDatLen = qcTimeVec(end)-qcTimeVec(1);
qckNyq = floor(qcSamples/2)+1;
qcPosFreq = (0:(qckNyq-1))*(1/qcDatLen);

% FFTs of signals
qcfft = fft(qcSig);
% Discard negative frequencies, not folding yet
qcfft = qcfft(1:qckNyq);


sinfft = fft(sinSig);
sinfft = sinfft(1:kNyq);

lcfft = fft(lcSig);
lcfft = lcfft(1:kNyq);

sgfft = fft(sgSig);
sgfft = sgfft(1:kNyq);

fmfft = fft(fmSig);
fmfft = fmfft(1:kNyq);

amfft = fft(amSig);
amfft = amfft(1:kNyq);

amfmfft = fft(amfmSig);
amfmfft = amfmfft(1:kNyq);

ltcfft = fft(ltcSig);
ltcfft = ltcfft(1:kNyq);

%Plot periodograms
figure(2);
%plot(posFreq,abs(qcfft));
%xlabel('Frequency (Hz)');
%ylabel('|FFT|');
subplot(2,4,1)
plot(qcPosFreq,abs(qcfft));
title('QC Periodogram');
ylabel('|FFT|');

subplot(2,4,2)
plot(posFreq,abs(sinfft));
title('Sine Periodogram');

subplot(2,4,3)
plot(posFreq,abs(lcfft));
title('LC Periodogram');

subplot(2,4,4)
plot(posFreq,abs(sgfft));
title('S-G Periodogram');

subplot(2,4,5)
plot(posFreq,abs(fmfft));
title('FM Periodogram');
xlabel('Frequency (Hz)');
ylabel('|FFT|');

subplot(2,4,6)
plot(posFreq,abs(amfft));
title('AM Periodogram');
xlabel('Frequency (Hz)');

subplot(2,4,7)
plot(posFreq,abs(amfmfft));
title('AM-FM Periodogram');
xlabel('Frequency (Hz)');

subplot(2,4,8)
plot(posFreq,abs(ltcfft));
title('LTC Periodogram');
xlabel('Frequency (Hz)');

fprintf('Done.\n\n')


