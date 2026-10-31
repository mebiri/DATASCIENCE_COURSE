%% Lab 4 Part 2: Whitening Data

% Load in the provided data
dat = load('testData.txt');
times = dat(:,1);
vals = dat(:,2);

dt = times(2); % since times(1) = 0.0
fs = 1/dt;
nSamples = length(times);
fprintf('testData times: %f to %f, ',times(1),times(nSamples))
fprintf('sampled at %f (%i Hz; %i samples)\n',dt,fs,nSamples);

% Signal is added after t = 5 s
sigStartIndx = 5/dt; %(5/16)*16384

% Estimate the PSD of the noise (signal-free data)
[pEst,f] = pwelch(vals(1:sigStartIndx),256,[],[],fs);

% Design FIR filter with T(f) = 1/sqrt(noise PSD)
tf = 1./sqrt(pEst);
b = fir2(500,f/(fs/2),tf); 

% Pass the noisy data through the designed filter to whiten it
whtVals = (1/sqrt(fs))*fftfilt(b,vals);

% Create the spectrograms for initial and whitened data
[preS,preF,preT] = spectrogram(vals, 256,[],[],fs); %same setting as pwelch
[whtS,whtF,whtT] = spectrogram(whtVals, 256,[],[],fs); 

% Plot spectrograms
figure;
subplot(1,2,1)
imagesc(preT,preF,abs(preS));axis xy;
xlabel('Time (sec)');
ylabel('Frequency (Hz)');
title('Initial Data');

subplot(1,2,2)
imagesc(whtT,whtF,abs(whtS));axis xy;
xlabel('Time (sec)');
title('Whitened Data');

% Plot timeseries
figure;
subplot(1,2,1)
plot(times,vals);
xlabel('Time (s)');
ylabel('Amplitude');
title('Initial Data');

subplot(1,2,2)
plot(times,whtVals);
xlabel('Time (s)');
title('Whitened Data');
ylim([-5,5])
