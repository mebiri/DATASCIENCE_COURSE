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
% Use the noise PSD from the initial LIGO sensitivity ASD
% Load in provided ASD
y = load('iLIGOSensitivity.txt','-ascii');

f = y(:,1); % frequencies
asd = y(:,2); % = sqrt(1-sided PSD)
fprintf('Data frequency range: %f - %f Hz (%i pts)\n',f(1),f(length(f)),length(f));
fprintf('Length of initial asd data: %i \n',length(asd));

% Generate the PSD vector to be used in the normalization. Should be
% generated for all positive DFT frequencies. 
dataLen = nSamples/sampFreq;
kNyq = floor(nSamples/2)+1;
posFreq = (0:(kNyq-1))*(1/dataLen);
fprintf("exp len: %i, Nyq: %i, posFreq range: %i - %i (len %i)\n",dataLen,kNyq,posFreq(1),posFreq(length(posFreq)),length(posFreq));

% Interpolate ASD to resample over positive frequencies
asdnew = interp1(f,asd,posFreq);

% Flatten the PSD to constant outside of 50 < f < 700 Hz
sf50 = asdnew(101); % asdnew(1) = 0 Hz
for i = 1:length(posFreq)
    if posFreq(i) <= 50.0
        asdnew(i) = sf50;
    end
end

fprintf("Length of interpolated asd: %i \n",length(asdnew));
% This only works if the flattened ASD is used. Unflattened ASD produces 
% NaNs in the normalization.
psdPosFreq = (asdnew.^2)./2; % ASD = sqrt(1-sided PSD); divide by 2 to get 2-sided PSD

figure;
loglog(posFreq,psdPosFreq);
axis([0,posFreq(end),0,max(psdPosFreq)]);
xlabel('Frequency (Hz)');
ylabel('PSD ((data unit)^2/Hz)');

%% Calculation of the norm
% Norm of signal squared is inner product of signal with itself
normSigSqrd = innerprodpsd(sigVec,sigVec,sampFreq,psdPosFreq);
% Normalize signal to specified SNR
sigVec = snr*sigVec/sqrt(normSigSqrd);
fprintf("length of sigVec, post-normalization: %.23f \n",sqrt(sum(sigVec.^2))/snr);

%% Test
% Obtain LLR values for multiple noise realizations
nH0Data = 1000;
llrH0 = zeros(1,nH0Data);
for lp = 1:nH0Data
    noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
    llrH0(lp) = innerprodpsd(noiseVec,sigVec,sampFreq,psdPosFreq);
end

% Obtain LLR for multiple data (=signal+noise) realizations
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
fprintf("Avg H0: %f \nAvg H1: %f \n",mean(llrH0),mean(llrH1));
fprintf("Std. dev of H0: %f \n",std(llrH0));
estSNR = (mean(llrH1)-mean(llrH0))/std(llrH0); % = 9.95
fprintf("Estimated SNR: %f \nTarget SNR: %f \n",estSNR,snr);
% The estimated result is indeed close to the target SNR.

figure;
histogram(llrH0);
hold on;
histogram(llrH1);
xlabel('LLR');
ylabel('Counts');
legend('H_0','H_1');
title(['Estimated SNR = ',num2str(estSNR)]);

% A data realization
figure;
plot(timeVec,dataVec);
hold on;
plot(timeVec,sigVec);
xlabel('Time (sec)');
ylabel('Data');
legend('Data Realization','Signal');



