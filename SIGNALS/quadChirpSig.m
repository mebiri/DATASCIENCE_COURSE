function sigVals = quadChirpSig(tVals,params)
% Generate a quadratic chirp signal
% S = QUADCHIRPSIG(X,PARAMS)
% Generates a quadratic chirp signal S. 
% X = vector of times at which to compute the signal sample
% PARAMS = list of 4 parameters for signal:
%   1. matched filtering signal-to-noise ratio of S
%   2-4. 3 coefficients that parameterize the signal phase: a1*t+a2*t^2+a3*t^3.

%Marc Ebiri, Sept 2026

% Set signal parameters
a1 = params(2); %10;
a2 = params(3); %3;
a3 = params(4); %3;
snr = params(1); %10;

% Demo frequency guess
% Instantaneous frequency after 1 sec is 
maxFreq = a1+2*a2+3*a3;
% Nyquist frequency guess: 2 * max. instantaneous frequency
nyqFreq = 2*maxFreq;
% Sampling frequency
samplFreq = 5*nyqFreq; 
predSamplIntrvl = 1/samplFreq;
fprintf('Predicted QC sampling interval = %f s\n', predSamplIntrvl);

% Compute signal values
phaseFunc = a1*tVals + a2*tVals.^2 + a3*tVals.^3;
sigVals = sin(2*pi*phaseFunc);
sigVals = snr*sigVals/norm(sigVals);