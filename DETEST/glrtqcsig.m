function glrt=glrtqcsig(dataVec, timeVec, psdVec, params)
%% Calculate GLRT for Quadratic chirp signal 
% Generalized Likelihood ratio test (GLRT) for a quadratic chirp when only
% the amplitude is unknown.
% Inputs:
%   datVec : data vector y
%   timeVec : time samples vector x corresponding to data
%   psdVec : PSD vector for positive DFT frequencies
%   params : list of 3 parameters [a1, a2, a3]

% Path to folder containing signal generation codes.
addpath ../SIGNALS

% Number of samples and sampling frequency.
%nSamples = length(timeVec);
sampFreq = floor(1/(timeVec(2) - timeVec(1)));
fprintf(" Detected sampling frequency: %i \n",sampFreq);
%timeVec = (0:(nSamples-1))/sampFreq;
%kNyq = floor(nSamples/2)+1;
%dataLen = nSamples/sampFreq;
%posFreq = (0:(kNyq-1))*(1/dataLen);

% Compute GLRT
%Generate the unit norm signal (i.e., template). As before, the value used for
%'A' does not matter because we are going to normalize the signal anyway.
%Note: the GLRT here is for the unknown amplitude case, that is all other
%signal parameters are known
sigVec = crcbgenqcsig(timeVec,1,params);
%We do not need the normalization factor, just the  template vector with unit norm.
[templateVec,~] = normsig4psd(sigVec,sampFreq,psdVec,1);
% Calculate inner product of the data with the unit norm template
llr = innerprodpsd(dataVec,templateVec,sampFreq,psdVec);
%GLRT is its square
glrt = llr^2;

