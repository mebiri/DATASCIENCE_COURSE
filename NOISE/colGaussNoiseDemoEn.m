function colGaussNoiseDemoEn(nSamplesFac, plotHist)
%% Enhanced demo for colored Gaussian noise generation
% nSamplesFac : factor by which to increase/decrease the number of samples
% plotHist : whether to plot a histogram of the noise realization

% Sampling frequency for noise realization
sampFreq = 1024; %Hz
% Number of samples to generate
nSamples = 16384*nSamplesFac;
% Time samples
timeVec = (0:(nSamples-1))/sampFreq;

% Target two-sided PSD given by the inline function handle
targetPSD = @(f) (f>=100 & f<=300).*(f-100).*(300-f)/10000;

% PSD values
freqVec = 0:0.1:512;
psdVec = targetPSD(freqVec);

% Generate WGN realization and filter it via FIR filter with T(f)=sqrt(PSD)
fltrOrdr = 500;
outNoise = statgaussnoisegen(nSamples,[freqVec(:),psdVec(:)],fltrOrdr,sampFreq);

% Estimate the PSD via Welch's method
[pxx,f]=pwelch(outNoise, 256,[],[],sampFreq);

% Plot PSDs
if plotHist ~= true
    figure;
    subplot(1,2,1)
    plot(freqVec,psdVec); 
    xlabel('Frequency (Hz)');
    ylabel('PSD');
    title('Target PSD')
    
    subplot(1,2,2)
    % pwelch plots in dB (= 10*log10(x)); plot on a linear scale
    plot(f,pxx);
    xlabel('Frequency (Hz)');
    title('Estimated PSD')
end

% Plot the colored noise realization
figure;
if plotHist == true 
    subplot(1,2,1)
    % Zoom in on the noise realization
    plot(timeVec(1000:1300),outNoise(1000:1300));
    xlabel('Time (s)');
    ylabel('Amplitude');
    title('Colored Noise Realization')

    subplot(1,2,2)
    histogram(outNoise);
    xlabel('Bins');
    ylabel('Count');
    title('Colored Noise PDF')
else
    plot(timeVec,outNoise);
    xlabel('Time (s)');
    ylabel('Amplitude');
    title('Colored Noise Realization')
end


