%% Lab 4 Part 3: Simulating LIGO Noise - overcomplicated edition
% Simulate noise of an interferometric GW detector, using the initial LIGO
% sensitivity curve as the target PSD. 
% Note: sensitivity curve = ASD = sqrt(1-sided PSD)

% Load in provided ASD
y = load('iLIGOSensitivity.txt','-ascii');

f = y(:,1); % frequencies
asd = y(:,2); % = sqrt(1-sided PSD)
fprintf('Data frequency range: %f - %f Hz (%i pts)\n',f(1),f(length(f)),length(f));
fprintf('Length of initial asd data: %i \n',length(asd));

% Choose whether to resample given frequencies or not
interp = false;
if interp == false
    % Prepend f = 0 to data
    fnew = [0.0; f];
    fprintf('New frequency range: %f - %f Hz (%i pts)\n',fnew(1),fnew(length(fnew)),length(fnew));

    % Initialize new asd array for later
    asdnew = ones(1,length(fnew));

    % Interpolate a straight line in point-slope form to get S at f=50,700
    % Indices of given points bounding these frequencies are hardcoded
    m50 = (asd(43)-asd(42))/(f(43)-f(42));
    sf50 = m50*(50.0 - f(42)) + asd(42);
    fprintf("f=50: (%.26f - %.26f) = %.26f * (50 - %f)\n",sf50,asd(42),m50,f(42));
    m700 = (asd(70)-asd(69))/(f(70)-f(69));
    sf700 = m700*(700.0 - f(69)) + asd(69);
    fprintf("f=700: (%.26f - %.26f) = %.26f * (700 - %f)\n",sf700,asd(69),m700,f(69));
else
    fintvl = 1; % fixed interval for resampled frequencies
    fnew = 0:fintvl:f(length(f));
    fprintf("Length of resampled freqs: %i (%f - %f Hz)\n",length(fnew),fnew(1),fnew(length(fnew)));
    asdnew = interp1(f,asd,fnew);
    fprintf("Length of interpolated asd: %i \n",length(asdnew));

    sf50 = asdnew((50/fintvl)+1); % asdnew(1) = 0 Hz
    sf700 = asdnew((700/fintvl)+1);
    %fprintf("f = 50 Hz: manual = %.26f, interp = %.26f\n",sf50,ints50);
    %fprintf("f = 700 Hz: manual = %.26f, interp = %.26f\n",sf700,ints700);
end

% Flatten the PSD to constant outside of 50 < f < 700 Hz
for i = 1:length(fnew)
    if fnew(i) <= 50.0
        asdnew(i) = sf50;
    elseif fnew(i) >= 700.0
        asdnew(i) = sf700;
    else 
        if interp == false
            asdnew(i) = asd(i-1);
        end
    end
end

% Simulate noise by coloring WGN using the given PSD
fsamp = fnew(length(fnew))*2;
fprintf("Sampling frequency for simulated noise: %i Hz \n",fsamp);
psdnew = (asdnew.^2)./2; % ASD = sqrt(1-sided PSD); divide by 2 to get 2-sided PSD
outNoise = statgaussnoisegen(16384,[fnew(:),psdnew(:)],500,fsamp);
fprintf('Length of output colored noise: %i\n',length(outNoise));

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
