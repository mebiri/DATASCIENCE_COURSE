function sigVals = singausssig(tVals,params)
% Generate a sine-Gaussian signal
% S = singausssig(X,PARAMS)
% Generates a sine-Gaussian signal S. 
% X = vector of times at which to compute the signal sample
% PARAMS = list of 5 parameters for signal:
%   1. matched filtering signal-to-noise ratio of S
%   2. initial time (mean) for Gaussian component
%   3. width (sigma) of Gaussian component 
%   4. initial frequency for the sine wave
%   3. initial phase of the sine wave

%Marc Ebiri, Sept 2026

% Set signal parameters
snr = params(1);
t0 = params(2);
sig = params(3);
f0 = params(4);
phi0 = params(5);

% Compute signal values
sigVals = exp(-((tVals - t0).^2)/(2*sig^2)).*sin(2*pi*f0*tVals + phi0);
sigVals = snr*sigVals/norm(sigVals);