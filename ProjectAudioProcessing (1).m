[audio, Fs] = audioread('music_test_fayrouz.mp3');
disp(['Sampling Frequency: ', num2str(Fs), ' Hz']);

% Total number of samples in the audio
totalSamples = length(audio);

% Number of samples for 3 seconds
numSamples = 3* Fs;

% Calculate the starting sample to extract 3 seconds from the middle
startSample = floor((totalSamples - numSamples) / 2);

% Extract 3 seconds from the middle (1st channel)
AudioX = audio(startSample : startSample + numSamples - 1 );

% Create time vector
t = (0:length(AudioX)-1) / Fs;

 % sound(AudioX,Fs)

figure;
plot(t, AudioX);
xlabel('Time (seconds)');
title('Middle 3 Seconds of Audio Signal');
  plot_spectrum(AudioX,Fs,1)

%% adding the interference
tone_freq=15.2e3;
Amplitude=1.8;
x_interference = Amplitude * cos(2*pi*tone_freq*t).';  % already transposed

% Ensure both are column vectors
AudioX = AudioX(:);
x_interference = x_interference(:);

X_total = AudioX + x_interference;
  

figure;    
 plot(t, X_total);
 hold on ; plot(t, AudioX);
xlabel('Time (seconds)');
title(['Audio Signal with the interference']);
% plot_spectrum(X_total,Fs,0)
 plot_spectrum(X_total,Fs,1)
% plot_spectrum(X_total,Fs,2)
% plot_spectrum(X_total,Fs,3)
sound(X_total,Fs)

 pause(8)


% ---------------------------------------------------------------------

%% Designing Filter
Fs = 32000;  % Sampling Frequency

N     = 180;   % Order
Fpass = 14.6e3;  % Passband Frequency
Fstop = 15e3;    % Stopband Frequency
Wpass = 1;     % Passband Weight
Wstop = 5;     % Stopband Weight
dens  = 20;    % Density Factor

% Calculate the coefficients using the FIRPM function.
equfir  = firpm(N, [0 Fpass Fstop Fs/2]/(Fs/2), [1 1 0 0], [Wpass Wstop], ...
           {dens});
 fvtool(equfir, 1)
 y= filter(equfir,1,X_total);
 plot_spectrum(y,Fs,1)
 sound(y,Fs);

 pause(8)

%%
Fs = 32000;  % Sampling Frequency

N     = 170;    % Order
Fpass = 14800;  % Passband Frequency
Fstop = 15000;  % Stopband Frequency
Wpass =10;      % Passband Weight
Wstop = 20;     % Stopband Weight

% Calculate the coefficients using the FIRLS function.
ls  = firls(N, [0 Fpass Fstop Fs/2]/(Fs/2), [1 1 0 0], [Wpass Wstop]);
fvtool(ls, 1)
y= filter(ls,1,X_total);
  plot_spectrum(y,Fs,1)
  sound(y,Fs); 
  pause(8);
 
  %%
Fs = 32000;  % Sampling Frequency

N    = 200;      % Order
Fc1  = 1e-06;    % First Cutoff Frequency
Fc2  = 14800;    % Second Cutoff Frequency
flag = 'scale';  % Sampling Flag
% Create the window vector for the design algorithm.
win = rectwin(N+1);

% Calculate the coefficients using the FIR1 function.
Bprect  = fir1(N, [Fc1 Fc2]/(Fs/2), 'bandpass', win, flag);

fvtool(Bprect, 1)
y= filter(Bprect,1,X_total);
  plot_spectrum(y,Fs,1)
  sound(y,Fs); 
  pause(8);
  
  %%
  Fs = 32000;  % Sampling Frequency

N    = 150;      % Order
Fc   = 14800;    % Cutoff Frequency
flag = 'scale';  % Sampling Flag
Beta = 3;        % Window Parameter

% Create the window vector for the design algorithm.
win = kaiser(N+1, Beta);

% Calculate the coefficients using the FIR1 function.
kaiserw  = fir1(N, Fc/(Fs/2), 'low', win, flag);
fvtool(kaiserw, 1)
 y= filter(kaiserw,1,X_total);
 plot_spectrum(y,Fs,1)
  sound(y,Fs); 




















