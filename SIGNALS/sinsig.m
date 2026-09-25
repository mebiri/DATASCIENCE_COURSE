function sigVals = sinsig(tVals,params)
% Generate a sinusoidal signal
% S = sinsig(X,PARAMS)
% Generates a sinusoidal signal S. 
% X = vector of times at which to compute the signal sample
% PARAMS = list of 3 parameters for signal:
%   1. matched filtering signal-to-noise ratio of S
%   2. initial frequency of the sine wave
%   3. initial phase of the sine wave

%Marc Ebiri, Sept 2026

% Set signal parameters
snr = params(1);
f0 = params(2);
phi0 = params(3);

% Compute signal values
sigVals = sin(2*pi*f0*tVals + phi0);
sigVals = snr*sigVals/norm(sigVals);