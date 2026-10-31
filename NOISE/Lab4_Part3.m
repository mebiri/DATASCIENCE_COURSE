%% Lab 4 Part 3: Simulating LIGO Noise
% Simulate noise of an interferometric GW detector, using the initial LIGO
% sensitivity curve as the target PSD. 
% Note: sensitivity curve = ASD = sqrt(1-sided PSD)

% Load in provided ASD
y = load('iLIGOSensitivity.txt','-ascii');

f = y(:,1); % frequencies
asd = y(:,2); % = sqrt(1-sided PSD)
fprintf('Data frequency range: %f - %f Hz (%i pts)\n',f(1),f(length(f)),length(f));
fprintf('Length of initial asd data: %i \n',length(asd));


% Prepend f = 0 to data
fnew = [0.0; f];
fprintf('New frequency range: %f - %f Hz (%i pts)\n',fnew(1),fnew(length(fnew)),length(fnew));

% Interpolate a straight line in point-slope form to get S at f=50,700
% Indices of given points bounding these frequencies are hardcoded
m50 = (asd(43)-asd(42))/(f(43)-f(42));
sf50 = m50*(50.0 - f(42)) + asd(42);
fprintf("f=50: (%.26f - %.26f) = %.26f * (50 - %f)\n",sf50,asd(42),m50,f(42));
m700 = (asd(70)-asd(69))/(f(70)-f(69));
sf700 = m700*(700.0 - f(69)) + asd(69);
fprintf("f=700: (%.26f - %.26f) = %.26f * (700 - %f)\n",sf700,asd(69),m700,f(69));

% Flatten the ASD to constant outside of 50 < f < 700 Hz
asdnew = ones(1,length(fnew));
for i = 1:length(fnew)
    if fnew(i) <= 50.0
        asdnew(i) = sf50;
    elseif fnew(i) >= 700.0
        asdnew(i) = sf700;
    else 
        asdnew(i) = asd(i-1);
    end
end

% Simulate noise by coloring WGN using the given PSD
fsamp = fnew(length(fnew))*2;
fprintf("Sampling frequency for simulated noise: %i Hz \n",fsamp);
psdnew = (asdnew.^2)./2; % divide by 2 to get 2-sided PSD for filter
outNoise = statgaussnoisegen(16384,[fnew(:),psdnew(:)],500,fsamp);

% Estimate PSD via Welch method (output is 1-sided PSD)
[pxx,fw] = pwelch(outNoise, 512,[],[],fsamp); 

% Plot the estimated PSD, with the target PSD overlaid
figure;
loglog(fw,pxx);
hold on;
loglog(fnew,psdnew.*2); % need 1-sided PSD to cf. estimated PSD
hold off;
xlabel('Frequency (Hz)');
ylabel('1-Sided PSD');
ylim([5*10^-46 5*10^-44]);
%xlim([0 2000]);
legend('Estimate','Target');
title('LIGO Sensitivity Curve')

