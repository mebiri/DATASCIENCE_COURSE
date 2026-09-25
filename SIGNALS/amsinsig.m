function sigVals = amsinsig(tVals,params)
% Generate an amplitude-modulated (AM) sinusoidal signal
% S = amsinsig(X,PARAMS)
% Generates an AM sinusoidal signal S. 
% X = vector of times at which to compute the signal sample
% PARAMS = list of 4 parameters for signal:
%   1. matched filtering signal-to-noise ratio of S
%   2. frequency of the sine wave
%   3. frequency of amplitude modulation factor
%   4. initial phase of the sine wave

%Marc Ebiri, Sept 2026

% Set signal parameters
snr = params(1);
f0 = params(2);
f1 = params(3);
phi0 = params(4);

% Compute signal values
sigVals = cos(2*pi*f1*tVals).*sin(2*pi*f0*tVals + phi0);
sigVals = snr*sigVals/norm(sigVals);