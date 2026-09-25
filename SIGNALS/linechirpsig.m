function sigVals = linechirpsig(tVals,params)
% Generate a linear chirp signal
% S = linechirpsig(X,PARAMS)
% Generates a linear chirp signal S. 
% X = vector of times at which to compute the signal sample
% PARAMS = list of 4 parameters for signal:
%   1. matched filtering signal-to-noise ratio of S
%   2. initial frequency of linear component of sine argument
%   3. initial frequency of quadratic component of sine argument
%   4. initial phase of the sine wave

%Marc Ebiri, Sept 2026

% Set signal parameters
snr = params(1);
f0 = params(2);
f1 = params(3);
phi0 = params(4);

% Compute signal values
sigVals = sin(2*pi*(f0*tVals + 0.5*f1*tVals.^2) + phi0);
sigVals = snr*sigVals/norm(sigVals);