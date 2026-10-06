%% Lab 2 Part 2: Making and Using Filters

% Generate a sinusoidal signal containing the sum of three sinusoids with 
% the following parameters:
numSamples = 2048;
samplFreq = 1024; % Hz

s1Params = [10, 100, 0];
s2Params = [5, 200, pi/6];
s3Params = [2.5, 300, pi/4];
timeVec = (0:(numSamples-1))/samplFreq;

sigLen = (nSamples-1)/sampFreq;
% Maximum frequency is the sum of the individual (constant) frequencies
maxFreq = s1Params(2) + s2Params(2) + s3Params(2); % = 600 Hz
fprintf('The maximum frequency of the total sinusoid is %f Hz\n',maxFreq);

% Generate signal
sumSig = sinsig(timeVec,s1Params) + sinsig(timeVec,s2Params) + sinsig(timeVec,s3Params);


% Make filters to capture only one signal each
% (1/2)*sample rate = 512 Hz, Wn(512) = 1.0 
% (100/512) = 0.1953
% (200/512) = 0.3906
% (300/512) = 0.5859
filtOrdr = 30;

% Filter 1: only pass signal 1 (low pass filter)
% Design filter
Wn = 0.29; % captures the majority of sin1 with minimal sin2 and sin3
b = fir1(filtOrdr,Wn); 
% Apply filter
filtSig1 = fftfilt(b,sumSig);

% Filter 2: only pass signal 2 (bandpass filter)
Wn = [0.32, 0.49]; % blocks most of sin1 and sin3
b = fir1(filtOrdr,Wn);
filtSig2 = fftfilt(b,sumSig);

% Filter 3: only pass signal 3
Wn = 0.5; % captures most of sin3 with minimal sin2 and sin1
b = fir1(filtOrdr,Wn,'high'); 
filtSig3 = fftfilt(b,sumSig);


% Periodograms
sinkNyq = floor(numSamples/2)+1;
sinPosFreq = (0:(sinkNyq-1))*(1/sigLen);

%FFTs 
sinfft = fft(sumSig);
sinfft = sinfft(1:sinkNyq);

sin1fft = fft(filtSig1);
sin1fft = sin1fft(1:sinkNyq);

sin2fft = fft(filtSig2);
sin2fft = sin2fft(1:sinkNyq);

sin3fft = fft(filtSig3);
sin3fft = sin3fft(1:sinkNyq);

% Plot periodograms, overlaying filtered signal on input signal
figure;
subplot(1,3,1)
hold on;
plot(sinPosFreq,abs(sinfft));
plot(sinPosFreq,abs(sin1fft));
legend('Input signal','Filtered signal');
title('Low pass filter Periodogram');
xlabel('Frequency (Hz)');
ylabel('|FFT|');
hold off;

subplot(1,3,2)
hold on;
plot(sinPosFreq,abs(sinfft));
plot(sinPosFreq,abs(sin2fft));
legend('Input signal','Filtered signal');
title('Bandpass filter Periodogram');
xlabel('Frequency (Hz)');
hold off;

subplot(1,3,3)
hold on;
plot(sinPosFreq,abs(sinfft));
plot(sinPosFreq,abs(sin3fft));
legend('Input signal','Filtered signal');
title('High pass filter Periodogram');
xlabel('Frequency (Hz)');
hold off;

fprintf('Done.\n\n')