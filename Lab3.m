%% Lab 3: Pseudo-random numbers

% Generate 10,000 random values from a uniform distribution
vals1 = rand(10000,1);

% Generate 10,000 random values from a normal distribution
vals2 = randn(10000,1);

% Plot histograms of each set of values
figure();
subplot(1,2,1)
histogram(vals1);

subplot(1,2,2)
histogram(vals2);

% Set the random number generator seed, then draw 5000 values from randn
rng(75192)
trial1 = randn(5000,1);

% Reset the rng seed and draw another 5000 values
rng(75192)
trial2 = randn(5000,1);

% Compare the lists to see if they are equal
matches = 0;
for i = 1:length(trial1)
    if trial1(i) == trial2(i)
        matches = matches + 1;
    end
end

% Print statistics; the values will always repeat and the trials will
% match.
fprintf('Number of matches: %i \n',matches);
if matches == 5000
    fprintf('The values in each trial repeat.\n');
else 
    fprintf('The values in each trial do not repeat.\n');
end


