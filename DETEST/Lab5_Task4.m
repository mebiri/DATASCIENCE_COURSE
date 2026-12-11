%% Lab 5, Task 4: Calculate GLRT for Quadratic chirp signal 
% Compute the GLRT and its significance for 3 data realizations of a 
% quadratic chirp signal of unknown amplitude. 

% Path to folder containing signal and noise generation codes.
%addpath ../SIGNALS
%addpath ../NOISE

datReals = {'data1.txt','data2.txt','data3.txt'};
% Signal parameters, given in the lab
qcParams = [10, 3, 3];
sampFreq = 1024; % This information was provided in the lab

% Noise psd
noisePSD = @(f) (f>=100 & f<=300).*(f-100).*(300-f)/10000 + 1;

% Lists to store things
posFreqs = cell(1, 3);
psdPosFreqs = cell(1, 3);
templates = cell(1, 3);
glrts = zeros(1,3);

for i = 1:3
    % Load the data realization
    dataVec = transpose(load(datReals{i}));
    
    % Agnostic method: treat length of each data realization as unknown; 
    % forces everything below to be re-computed each iteration
    nSamples = length(dataVec);
    fprintf("Data %i: %i samples\n",i,nSamples);
    timeVec = (0:(nSamples-1))/sampFreq;
    dataLen = nSamples/sampFreq;
    kNyq = floor(nSamples/2)+1;

    % Need a signal to generate templates for significance test
    sigVec = crcbgenqcsig(timeVec,1,qcParams);
    
    % Get positive-frequency PSD vals & save for later
    posFreq = (0:(kNyq-1))*(1/dataLen);
    posFreqs{i} = posFreq;
    psdPosFreq = noisePSD(posFreq);
    psdPosFreqs{i} = psdPosFreq;
    
    % Generate a template vector with unit norm, save for later
    [templateVec,~] = normsig4psd(sigVec,sampFreq,psdPosFreq,1);
    templates{i} = templateVec;
    
    % Compute GLRT
    glrt = glrtqcsig(dataVec, timeVec, psdPosFreq, qcParams);
    fprintf(" GLRT value for data %i: %f\n",i,glrt);
    glrts(i) = glrt; % save for later
end

%% Estimate the significance of the GLRT for each data set
% Number of data realizations to generate under each hypothesis
M = 0; 

num_gr = 0; % track total number of realizations with Gamma > Gamma_obs
sigf = 0; % significance value
tol = 100; % tolerance to stop loop = diff b/w prev and current sigf
nSteps = 1000; % initial number of noise realizations to inspect

% Reset the random number generator (for reproducibility)
rng('default');

%profile on -history %for debugging

while tol > .00005 % arbitrary stability criterion
    % Calculate GLRT under null hypothesis: data is pure noise
    % Each loop: do nSteps more realizations, add to total
    for lpr = 1:nSteps
        % Not using GLRT function here because it recreates the signal and
        % template every time -> slower: those vectors are always the same
        % Do just data1 first, to find best M value -> faster
    
        % Generate noise realization from a stochastic process with the specified PSD
        noiseVec = statgaussnoisegen(nSamples,[posFreqs{1}(:),psdPosFreqs{1}(:)],100,sampFreq);
        
        % Compute GLRT using template
        llr1 = innerprodpsd(noiseVec,templates{1},sampFreq,psdPosFreqs{1});
        llr1 = llr1^2;
        
        % Compare noise GLRT with data realization GLRT
        if llr1 >= glrts(1)
            num_gr = num_gr + 1;
        end
    end

    % Compute significance
    M = M + nSteps; % increase M in steps of 500
    sigf_prev = sigf;
    sigf = num_gr/M;
    tol = abs(sigf - sigf_prev);

    nSteps = 500;
    fprintf("For M = %i:\n num_gr = %i\n sig = %f\n tol = %f\n",M,num_gr,sigf,tol);
end

fprintf("Best M found: %i \n",M);
fprintf("Significance for Data 1: %f\n",sigf);

% Check profiler - debug
%p = profile('info');
%disp(p);

% Repeat significance calculation for Data 2-3 using best M value
for j = 2:3
    num_gr = 0;

    % Calculate GLRT under null hypothesis: data is pure noise
    for lpr = 1:M
        % Generate noise realization from a stochastic process with the specified PSD
        noiseVec = statgaussnoisegen(nSamples,[posFreqs{j}(:),psdPosFreqs{j}(:)],100,sampFreq);
        
        % Compute GLRT using template
        llr = innerprodpsd(noiseVec,templates{j},sampFreq,psdPosFreqs{j});
        llr = llr^2;
        
        % Compare with data GLRT value
        if llr >= glrts(j)
            num_gr = num_gr + 1;
        end
    end

    % Compute significance
    sigf = num_gr/M;
    fprintf("Significance for Data %i: %f\n",j,sigf);
end


