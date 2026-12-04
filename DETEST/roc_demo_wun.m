%% Lab 5: ROC curves
% Generate ROC curves of different detection statistics for a DC signal in 
% White Uniform Noise (WUN)
% Modified from the WGN example in the 'roc_demo.mlx' script

nStats = 3; %Number of detection statistics
gamma1 = @(x) mean(x);
gamma2 = @(x) median(x);
gamma3 = @(x) (min(x)+max(x))/2;
gammaArr = {gamma1, gamma2, gamma3};

nSmpls = 100;%Number of samples 
nRlz = 10000; %Number of realizations

mu = 0.1;

gammaVals = zeros(2*nStats, nRlz);
%To allow reproducibility, we will initialize the random
%number generator
rng('default');
for lrz = 1:nRlz
    nVec = randn(1,nSmpls);
    yVec = nVec + mu;
    %Loop over the detection statistics and 
    %compute values for H_0 and H_1
    for lstat = 1:nStats
        h0Val = gammaArr{lstat}(nVec);
        h1Val = gammaArr{lstat}(yVec);
        %Store the values in two rows
        gammaVals(2*lstat-1,lrz) = h0Val;
        gammaVals(2*lstat,lrz) = h1Val;
    end
end

for lstat = 1:nStats
    figure;
    hold on;
    h0GmaVec = gammaVals(2*lstat-1,:);
    h1GmaVec = gammaVals(2*lstat,:);
    histogram(h0GmaVec,20,"Normalization","pdf");
    histogram(h1GmaVec,20,"Normalization","pdf");
    legend("H_0","H_1");
    title(['\Gamma_',num2str(lstat)]);
    drawnow;
end

Q_d = zeros(nStats,nRlz);
%Under our scheme, false alarm probabilities do not need the trial values 
Q_0 = (nRlz - (1:nRlz))/nRlz;
for lstat = 1:nStats
    h0Val = gammaVals(2*lstat-1,:);
    h1Val = gammaVals(2*lstat,:);
    h0Val = sort(h0Val,'ascend');
    h1Val = sort(h1Val,'ascend');
    %Subtract the threshold and sum up the 
    %signs of the results to get the number of 
    %trials values exceeding the threshold
    for lrz = 1:nRlz
        Q_d(lstat,lrz) = sum ((sign(h1Val-h0Val(lrz))+1)/2)/nRlz;
    end
end

figure;
hold on;
lgndStr = cell(1,nStats);%Cell array for legends
for lstat = 1:nStats
    plot(Q_0, Q_d(lstat,:));
    lgndStr{lstat} = ['\Gamma_',num2str(lstat)];
end
%Also plot the diagonal
plot([0,1],[0,1],'--');
xlabel('Q_0');
ylabel('Q_d');
legend(lgndStr,'Location','southeast');