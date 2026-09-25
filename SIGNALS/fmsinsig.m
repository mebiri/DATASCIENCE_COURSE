function sigVals = fmsinsig(tVals,params)
% Generate a frequency modulated (FM) sinusoidal signal
% S = fmsinsig(X,PARAMS)
% Generates an FM sinusoidal signal S. 
% X = vector of times at which to compute the signal sample
% PARAMS = list of 4 parameters for signal:
%   1. matched filtering signal-to-noise ratio of S
%   2. amplitude of the frequency modulation factor
%   3. base (un-modulated) frequency of the sine wave
%   4. frequency of the frequency modulation factor

%Marc Ebiri, Sept 2026

% Set signal parameters
snr = params(1);
b = params(2);
f0 = params(3);
f1 = params(4);

% Compute signal values
sigVals = sin(2*pi*f0*tVals + b*cos(2*pi*f1*tVals));
sigVals = snr*sigVals/norm(sigVals);