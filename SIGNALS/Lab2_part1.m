%% Lab 2 Part 1: Plot various signals by estimating their Nyquist frequency

% Generate the signals at each of these sampling frequencies:
%  1. Nyquist rate (2 x highest instantaneous frequency)
%  2. 2*Nyquist rate
%  3. 10*Nyquist rate
freqMults = [1,2,10];

% 1. Quadratic chirp signal
qcParams = [10,3,3,10];
% Maximum instantaneous frequency fb occurs at t = 1 s: 
qcMaxFreq = qcParams(2)+2*qcParams(3)+3*qcParams(4);
fprintf('Approx. bandwidth for quadratic chirp signal: %f Hz\n', qcMaxFreq);
% Nyquist frequency fs = 2 * fb:
qcNyq = 2*qcMaxFreq;
% Sampling intervals for each sampling frequency
qcInts = {1.0/(freqMults(1)*qcNyq),1.0/(freqMults(2)*qcNyq),1.0/(freqMults(3)*qcNyq)};
% Time vectors for each sampling interval
qcTimes = {0:qcInts{1}:1.0, 0:qcInts{2}:1.0, 0:qcInts{3}:1.0};
% Generate signals for each time vector
qcSigs = {quadChirpSig(qcTimes{1},qcParams),...
    quadChirpSig(qcTimes{2},qcParams),...
    quadChirpSig(qcTimes{3},qcParams)};


% 2. Sinusoidal signal
sinParams = [10,5,pi/2];
% Instantaneous frequency is constant in time: fb = f0
fprintf('Approx. bandwidth for sinusoidal signal: %f Hz\n', sinParams(2));
% Nyquist frequency fs = 2*fb:
sinNyq = 2*sinParams(2);
% Sampling intervals for each sampling frequency
sinInts = {1.0/(freqMults(1)*sinNyq),1.0/(freqMults(2)*sinNyq),1.0/(freqMults(3)*sinNyq)};
% Time vectors for each sampling interval
sinTimes = {0:sinInts{1}:1.0, 0:sinInts{2}:1.0, 0:sinInts{3}:1.0};
% Generate signals for each time vector
sinSigs = {sinsig(sinTimes{1},sinParams),sinsig(sinTimes{2},sinParams),...
    sinsig(sinTimes{3},sinParams)};


% 3. Linear Chirp signal
lcParams = [10,5,3,pi/2];
% Instantaneous frequency f(t) = f0 + f1*t; max at t = 1s: fb = f0 + f1
% Nyquist frequency fs = 2*fb:
lcNyq = 2*(lcParams(2) + lcParams(3));
fprintf('Approx. bandwidth for linear chirp signal: %f Hz\n', (lcNyq/2));
% Sampling intervals for each sampling frequency
lcInts = {1.0/(freqMults(1)*lcNyq),1.0/(freqMults(2)*lcNyq),1.0/(freqMults(3)*lcNyq)};
% Time vectors for each sampling interval
lcTimes = {0:lcInts{1}:1.0, 0:lcInts{2}:1.0, 0:lcInts{3}:1.0};
% Generate signals for each time vector
lcSigs = {linechirpsig(lcTimes{1},lcParams),linechirpsig(lcTimes{2},lcParams),...
    linechirpsig(lcTimes{3},lcParams)};


% 4. Sine-Gaussian signal
sgParams = [10,0.5,0.25,5,pi/2];
% Instantaneous frequency same as pure sine signal: fb = f0
fprintf('Approx. bandwidth for sine-Gaussian signal: %f Hz\n',sgParams(4));
% Reuse time vectors for sine signal above (f0 has the same value)
% Generate signals for each time vector
sgSigs = {singausssig(sinTimes{1},sgParams),singausssig(sinTimes{2},sgParams),...
    singausssig(sinTimes{3},sgParams)};


% 5. Frequency modulated (FM) sinusoid
fmParams = [10,3,5,3];
% Instantaneous frequency f(t) = f0 - b*f1*sin(2*pi*f1*t)
% Max frequency at t = 3/(4*f1), fb = f0 + b*f1
% Nyquist frequency fs = 2*fb:
fmNyq = 2*(fmParams(3) + fmParams(2)*fmParams(4));
fprintf('Approx. bandwidth for FM signal: %f Hz\n',(fmNyq/2));
% Sampling intervals for each sampling frequency
fmInts = {1.0/(freqMults(1)*fmNyq),1.0/(freqMults(2)*fmNyq),1.0/(freqMults(3)*fmNyq)};
% Time vectors for each sampling interval
fmTimes = {0:fmInts{1}:1.0, 0:fmInts{2}:1.0, 0:fmInts{3}:1.0};
% Generate signals for each time vector
fmSigs = {fmsinsig(fmTimes{1},fmParams),fmsinsig(fmTimes{2},fmParams),...
    fmsinsig(fmTimes{3},fmParams)};


% 6. Amplitude modulated (AM) sinusoid
amParams = [10,5,3,pi/2];
% Instantaneous frequency same as pure sine signal: fb = f0
fprintf('Approx. bandwidth for AM signal: %f Hz\n',amParams(2));
% Reuse time vectors for sine signal above (f0 has the same value)
% Generate signals for each time vector
amSigs = {amsinsig(sinTimes{1},amParams),amsinsig(sinTimes{2},amParams),...
    amsinsig(sinTimes{3},amParams)};


% 7. AM-FM sinusoid
amfmParams = [10,3,5,3];
% Max instantaneous frequency same as FM signal: fb = f0 + b*f1
fprintf('Approx. bandwidth for AM-FM signal: %f Hz\n',(fmNyq/2));
% Reuse time vectors for FM signal above (f0, f1, & b have the same values)
% Generate signals for each time vector
amfmSigs = {amfmsinsig(fmTimes{1},amfmParams),...
    amfmsinsig(fmTimes{2},amfmParams),...
    amfmsinsig(fmTimes{3},amfmParams)};


% 8. Linear transient chirp signal
ltcParams = [10,0.25,5,3,pi/2,0.5];
% Instantaneous frequency f(t) = f0 + 2*f1*(t - ta), ta < t < ta + L
% For ta = 0.25, L = 0.5, max f(t) at t = 0.75: fb = f0 + f1
% Nyquist frequency fs = 2*fb:
ltcNyq = 2*(fmParams(3) + fmParams(4));
fprintf('Approx. bandwidth for linear transient chirp signal: %f Hz\n',(ltcNyq/2));
% Sampling intervals for each sampling frequency
ltcInts = {1.0/(freqMults(1)*ltcNyq),1.0/(freqMults(2)*ltcNyq),1.0/(freqMults(3)*ltcNyq)};
% Time vectors for each sampling interval
ltcTimes = {0:ltcInts{1}:1.0, 0:ltcInts{2}:1.0, 0:ltcInts{3}:1.0};
% Generate signals for each time vector
ltcSigs = {ltchirpsig(ltcTimes{1},ltcParams),...
    ltchirpsig(ltcTimes{2},ltcParams),...
    ltchirpsig(ltcTimes{3},ltcParams)};


% Plot all 8 signals at all 3 sampling rates 
% (24 plots total, split across two figures)
markersize = 15;
figure(1);
for i = 1:3
    subplot(3,4,1+(i-1)*4)
    plot(qcTimes{i},qcSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('QC signal',['f = ',num2str(freqMults(i)*qcNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*qcNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end

    subplot(3,4,2+(i-1)*4)
    plot(sinTimes{i},sinSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('Sine signal',['f = ',num2str(freqMults(i)*sinNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*sinNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end
    
    subplot(3,4,3+(i-1)*4)
    plot(lcTimes{i},lcSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('LC signal',['f = ',num2str(freqMults(i)*lcNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*lcNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end
    
    subplot(3,4,4+(i-1)*4)
    plot(sinTimes{i},sgSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('Sine-Gauss signal',['f = ',num2str(freqMults(i)*sinNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*sinNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end
end

figure(2);
for i = 1:3
    subplot(3,4,1+(i-1)*4)
    plot(fmTimes{i},fmSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('FM signal',['f = ',num2str(freqMults(i)*fmNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*fmNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end
    
    subplot(3,4,2+(i-1)*4)
    plot(sinTimes{i},amSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('AM signal',['f = ',num2str(freqMults(i)*sinNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*sinNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end
    
    subplot(3,4,3+(i-1)*4)
    plot(fmTimes{i},amfmSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('AM-FM signal',['f = ',num2str(freqMults(i)*fmNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*fmNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end
    
    subplot(3,4,4+(i-1)*4)
    plot(ltcTimes{i},ltcSigs{i},'Marker','.','MarkerSize',markersize);
    if i == 1
        title('LTC signal',['f = ',num2str(freqMults(i)*ltcNyq),' Hz']);
    else
        title(['f = ',num2str(freqMults(i)*ltcNyq),' Hz']);
    end
    if i == 3
        xlabel('Time (sec)');
    end
end

%===============================================
% Periodograms
%===============================================
% Example:
% Number of samples
%nSamples = length(timeVec);
% Length of data 
%dataLen = timeVec(end)-timeVec(1);
% DFT sample corresponding to Nyquist frequency
%kNyq = floor(nSamples/2)+1;
% Positive Fourier frequencies (for plot)
%posFreq = (0:(kNyq-1))*(1/dataLen);

% Construct and plot FFTs of each signal at each sampling frequency
figure(3);
for i = 1:3
    % QC signal
    qcDatLen = qcTimes{i}(end)-qcTimes{i}(1); % time span
    qcSamples = length(qcTimes{i}); % # of samples
    qckNyq = floor(qcSamples/2)+1;
    qcPosFreq = (0:(qckNyq-1))*(1/qcDatLen);
    qcfft = fft(qcSigs{i});
    % Discard negative frequencies, not folding yet
    qcfft = qcfft(1:qckNyq);
    
    subplot(3,4,1+(i-1)*4)
    plot(qcPosFreq,abs(qcfft));
    if i == 1
        title('QC Periodogram');
    end
    ylabel('|FFT|');
    if i == 3
        xlabel('Frequency (Hz)');
    end
    
    % sine signal
    sinDatLen = sinTimes{i}(end)-sinTimes{i}(1); % time span
    sinSamples = length(sinTimes{i}); % # of samples
    sinkNyq = floor(sinSamples/2)+1;
    sinPosFreq = (0:(sinkNyq-1))*(1/sinDatLen);
    sinfft = fft(sinSigs{i});
    sinfft = sinfft(1:sinkNyq);

    subplot(3,4,2+(i-1)*4)
    plot(sinPosFreq,abs(sinfft));
    if i == 1
        title('Sine Periodogram');
    end
    if i == 3
        xlabel('Frequency (Hz)');
    end

    % linear chirp signal
    lcDatLen = lcTimes{i}(end)-lcTimes{i}(1); % time span
    lcSamples = length(lcTimes{i}); % # of samples
    lckNyq = floor(lcSamples/2)+1;
    lcPosFreq = (0:(lckNyq-1))*(1/lcDatLen);
    lcfft = fft(lcSigs{i});
    lcfft = lcfft(1:lckNyq);

    subplot(3,4,3+(i-1)*4)
    plot(lcPosFreq,abs(lcfft));
    if i == 1
        title('LC Periodogram');
    end
    if i == 3
        xlabel('Frequency (Hz)');
    end
    
    % sine-Gauss signal
    % re-use variables from sine analysis
    sgfft = fft(sgSigs{i});
    sgfft = sgfft(1:sinkNyq);

    subplot(3,4,4+(i-1)*4)
    plot(sinPosFreq,abs(sgfft));
    if i == 1
        title('Sine-Gauss Periodogram');
    end
    if i == 3
        xlabel('Frequency (Hz)');
    end
end

figure(4);
for i = 1:3
    % FM signal
    fmDatLen = fmTimes{i}(end)-fmTimes{i}(1); % time span
    fmSamples = length(fmTimes{i}); % # of samples
    fmkNyq = floor(fmSamples/2)+1;
    fmPosFreq = (0:(fmkNyq-1))*(1/fmDatLen);
    fmfft = fft(fmSigs{i});
    fmfft = fmfft(1:fmkNyq);

    subplot(3,4,1+(i-1)*4)
    plot(fmPosFreq,abs(fmfft));
    if i == 1
        title('FM Periodogram');
    end
    ylabel('|FFT|');
    if i == 3
        xlabel('Frequency (Hz)');
    end

    % AM signal
    amDatLen = sinTimes{i}(end)-sinTimes{i}(1); % time span
    amSamples = length(sinTimes{i}); % # of samples
    amkNyq = floor(amSamples/2)+1;
    amPosFreq = (0:(amkNyq-1))*(1/amDatLen);
    amfft = fft(amSigs{i});
    amfft = amfft(1:amkNyq);

    subplot(3,4,2+(i-1)*4)
    plot(amPosFreq,abs(amfft));
    if i == 1
        title('AM Periodogram');
    end
    if i == 3
        xlabel('Frequency (Hz)');
    end

    % AM-FM signal
    % re-use variables from FM analysis
    amfmfft = fft(amfmSigs{i});
    amfmfft = amfmfft(1:fmkNyq);

    subplot(3,4,3+(i-1)*4)
    plot(fmPosFreq,abs(amfmfft));
    if i == 1
        title('AM-FM Periodogram');
    end
    if i == 3
        xlabel('Frequency (Hz)');
    end

    % linear transient chirp signal
    ltcDatLen = ltcTimes{i}(end)-ltcTimes{i}(1); % time span
    ltcSamples = length(ltcTimes{i}); % # of samples
    ltckNyq = floor(ltcSamples/2)+1;
    ltcPosFreq = (0:(ltckNyq-1))*(1/ltcDatLen);
    ltcfft = fft(ltcSigs{i});
    ltcfft = ltcfft(1:ltckNyq);

    subplot(3,4,4+(i-1)*4)
    plot(ltcPosFreq,abs(ltcfft));
    if i == 1
        title('LTC Periodogram');
    end
    if i == 3
        xlabel('Frequency (Hz)');
    end
end

fprintf('Done.\n\n')


