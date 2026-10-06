%% Lab 2 Part 3: Spectrograms
% Make a spectrogram for each of 8 types of signals (see part 1).

% Frequency multiplier:
fMult = 10;
% When sampling at Nyquist frequency, the spectrogram has too few samples 
% to really show the signal's frequency behavior over time (excluding the 
% quadratic chirp). Increase this multiplier's value to increase the 
% sampling rate to f = n*fs. 

% Generate the signals & their spectrogram STFTs, cyclical frequencies, and 
% time instants
% 1. Quadratic chirp signal
qcParams = [10,3,3,10];
% Nyquist frequency fs = 2*fb (see part 1):
qcNyq = 2*(qcParams(2)+2*qcParams(3)+3*qcParams(4));
% Time vector for Nyquist sampling frequency
qcTime = 0:(1.0/qcNyq):1.0;
% Generate signal for time vector
qcSig = quadChirpSig(qcTime,qcParams);
% Make spectrogram, with hand-tuned time-frequency resolution
[qcS,qcF,qcT]=spectrogram(qcSig, 20,19,[],qcNyq);

% 2. Sinusoidal signal
sinParams = [10,5,pi/2];
sinNyq = 2*sinParams(2)*fMult;
sinTime = 0:(1.0/sinNyq):1.0;
sinSig = sinsig(sinTime,sinParams);
sinWin = floor(2.5*fMult);
% Make spectrogram
[sinS,sinF,sinT]=spectrogram(sinSig, sinWin,sinWin-10,[],sinNyq);

% 3. Linear Chirp signal
lcParams = [10,5,3,pi/2];
lcNyq = 2*(lcParams(2) + lcParams(3))*fMult;
lcTime = 0:(1.0/lcNyq):1.0;
lcSig = linechirpsig(lcTime,lcParams);
lcWin = (lcNyq/fMult)*(1+floor(.4*fMult));
% Make spectrogram
[lcS,lcF,lcT]=spectrogram(lcSig, lcWin,lcWin-10,[],sinNyq);

% 4. Sine-Gaussian signal
sgParams = [10,0.5,0.25,5,pi/2];
% Reuse times and Nyquist frequency from sine signal
sgSig = singausssig(sinTime,sgParams);
sgWin = sinWin*(1+floor(.1*fMult));
% Make spectrogram
[sgS,sgF,sgT]=spectrogram(sgSig, sgWin,sgWin-1,[],sinNyq);

% 5. Frequency modulated (FM) sinusoid
fmParams = [10,3,5,3];
fmNyq = 2*(fmParams(3) + fmParams(2)*fmParams(4))*fMult;
fmTime = 0:(1.0/fmNyq):1.0;
fmSig = fmsinsig(fmTime,fmParams);
fmWin = 28*(1+floor(.1*fMult));
% Make spectrogram
[fmS,fmF,fmT]=spectrogram(fmSig, fmWin,fmWin-1,[],fmNyq);

% 6. Amplitude modulated (AM) sinusoid
amParams = [10,5,3,pi/2];
% Reuse times and Nyquist frequency from sine signal
amSig = amsinsig(sinTime,amParams);
% Make spectrogram
[amS,amF,amT]=spectrogram(amSig, sinWin,sinWin-1,[],sinNyq);

% 7. AM-FM sinusoid
amfmParams = [10,3,5,3];
% Reuse times and Nyquist frequency from FM signal
amfmSig = amfmsinsig(fmTime,amfmParams);
% Make spectrogram
[amfmS,amfmF,amfmT]=spectrogram(amfmSig, fmWin,fmWin-1,[],fmNyq);

% 8. Linear transient chirp signal
ltcParams = [10,0.25,5,3,pi/2,0.5];
ltcNyq = 2*(fmParams(3) + fmParams(4))*fMult;
ltcTime = 0:(1.0/ltcNyq):1.0;
ltcSig = ltchirpsig(ltcTime,ltcParams);
ltcWin = 16*(1+floor(fMult/8));
% Make spectrogram
[ltcS,ltcF,ltcT]=spectrogram(ltcSig, ltcWin,ltcWin-1,[],ltcNyq);


% Plot spectrograms
figure;
subplot(2,4,1)
imagesc(qcT,qcF,abs(qcS));axis xy;
xlabel('Time (sec)');
ylabel('Frequency (Hz)');
title('QC signal');

subplot(2,4,2)
imagesc(sinT,sinF,abs(sinS));axis xy;
title('Sine signal');
xlabel('Time (sec)');

subplot(2,4,3)
imagesc(lcT,lcF,abs(lcS));axis xy;
title('LC signal');
xlabel('Time (sec)');

subplot(2,4,4)
imagesc(sgT,sgF,abs(sgS));axis xy;
title('Sine-Gauss signal');
xlabel('Time (sec)');

subplot(2,4,5)
imagesc(fmT,fmF,abs(fmS));axis xy;
title('FM signal');
xlabel('Time (sec)');
ylabel('Frequency (Hz)');

subplot(2,4,6)
imagesc(amT,amF,abs(amS));axis xy;
title('AM signal');
xlabel('Time (sec)');

subplot(2,4,7)
imagesc(amfmT,amfmF,abs(amfmS));axis xy;
title('AM-FM signal');
xlabel('Time (sec)');

subplot(2,4,8)
imagesc(ltcT,ltcF,abs(ltcS));axis xy;
title('LTC signal');
xlabel('Time (sec)');

fprintf('Done.\n\n')


