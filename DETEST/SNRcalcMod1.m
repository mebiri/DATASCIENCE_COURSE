%% How to normalize a signal for a given SNR
% We will normalize a signal such that the Likelihood ratio (LR) test for it has
% a given signal-to-noise ratio (SNR) in noise with a given Power Spectral 
% Density (PSD). [We often shorten this statement to say: "Normalize the
% signal to have a given SNR." ]

%%
% Path to folder containing signal and noise generation codes
addpath ../SIGNALS
addpath ../NOISE

%%
% This is the target SNR for the LR
snr = 10;

%%
% Data generation parameters
nSamples = 2048;
sampFreq = 1024;
timeVec = (0:(nSamples-1))/sampFreq;


%%
% Generate the signal that is to be normalized
% This modification computes a linear chirp signal.
a1=1; % Amplitude/SNR doesn't matter as it will be changed in the normalization
a2=5;
a3=10;
a4=pi/2;
sigVec = linechirpsig(timeVec,[a1,a2,a3,a4]);

%%
% We will use the noise PSD used in colGaussNoiseDemo.m but add a constant
% to remove the parts that are zero. (Exercise: Prove that if the noise PSD
% is zero at some frequencies but the signal added to the noise is not,
% then one can create a detection statistic with infinite SNR.)
noisePSD = @(f) (f>=100 & f<=300).*(f-100).*(300-f)/10000 + 1;

%%
% Generate the PSD vector to be used in the normalization. Should be
% generated for all positive DFT frequencies. Also used for periodogram.
dataLen = nSamples/sampFreq;
kNyq = floor(nSamples/2)+1;
posFreq = (0:(kNyq-1))*(1/dataLen);
psdPosFreq = noisePSD(posFreq);
%figure;
%plot(posFreq,psdPosFreq);
%axis([0,posFreq(end),0,max(psdPosFreq)]);
%xlabel('Frequency (Hz)');
%ylabel('PSD ((data unit)^2/Hz)');


%% Calculation of the norm
% Norm of signal squared is inner product of signal with itself
normSigSqrd = innerprodpsd(sigVec,sigVec,sampFreq,psdPosFreq);
% Normalize signal to specified SNR
sigVec = snr*sigVec/sqrt(normSigSqrd);

%% Test
%Obtain LLR values for multiple noise realizations
nH0Data = 1000;
llrH0 = zeros(1,nH0Data);
for lp = 1:nH0Data
    noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
    llrH0(lp) = innerprodpsd(noiseVec,sigVec,sampFreq,psdPosFreq);
end

%Obtain LLR for multiple data (=signal+noise) realizations
nH1Data = 1000;
llrH1 = zeros(1,nH1Data);
for lp = 1:nH0Data
    noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
    % Add normalized signal
    dataVec = noiseVec + sigVec;
    llrH1(lp) = innerprodpsd(dataVec,sigVec,sampFreq,psdPosFreq);
end
%%
% Signal to noise ratio estimate
estSNR = (mean(llrH1)-mean(llrH0))/std(llrH0);

% Plot a data realization
figure;
plot(timeVec,dataVec);
hold on;
plot(timeVec,sigVec);
xlabel('Time (sec)');
ylabel('Data');
title('Data realization with linear chirp signal');


% Plot the periodogram of the signal and data
lcfft = fft(sigVec);
lcfft = lcfft(1:kNyq); % keep only positive frequencies
datfft = fft(dataVec);
datfft = datfft(1:kNyq);

figure;
plot(posFreq,abs(datfft));
hold on;
plot(posFreq,abs(lcfft));
xlabel('Frequency (Hz)');
ylabel('Periodogram');
title('Periodogram of Linear chip signal');

% Plot spectrogram of data
lcWin = floor(0.3*kNyq);
% Make spectrogram
[lcS,lcF,lcT]=spectrogram(dataVec, lcWin,lcWin-1,[],kNyq);

figure;
imagesc(lcT,lcF,abs(lcS));axis xy;
title('Linear chirp signal');
xlabel('Time (sec)');
ylabel('Frequency (Hz)');




