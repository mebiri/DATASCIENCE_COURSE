function sigVals = ltchirpsig(tVals,params)
% Generate a linear transient chirp signal
% S = ltchirpsig(X,PARAMS)
% Generates a linear transient chirp signal S, which is 
% 0 outside of specified bounds t = [a, a+L].
% X = vector of times at which to compute the signal sample
% PARAMS = list of 6 parameters for signal:
%   1. matched filtering signal-to-noise ratio of S
%   2. initial time at which signal will become nonzero
%   3. frequency of linear factor of sine argument
%   4. frequency of quadratic factor of sine argument
%   5. initial phase of the sine wave
%   6. length (in time) of region where signal is nonzero

%Marc Ebiri, Sept 2026

% Set signal parameters
snr = params(1);
ta = params(2);
f0 = params(3);
f1 = params(4);
phi0 = params(5);
L = params(6);

% Compute signal values
sigVals = sin(2*pi*(f0*(tVals - ta) + f1*(tVals - ta).^2) + phi0);
sigVals = heaviside(tVals - ta).*sigVals;
sigVals = heaviside((ta + L) - tVals).*sigVals;
sigVals = snr*sigVals/norm(sigVals);