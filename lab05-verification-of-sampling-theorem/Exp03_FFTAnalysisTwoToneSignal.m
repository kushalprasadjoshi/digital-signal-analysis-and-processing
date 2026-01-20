% Create an analog signal with component frequency at 15Hz
% and 40Hz with fs=200Hz, i.e. analog signal y = 5 sin(2*pi*f*t).
% Using FFT analysis show its magnitude and frequency in graph

% FFT Analysis of an Analog Signal with 15 Hz and 40 Hz Components

fs = 200;                 % Sampling frequency (Hz)
fm1 = 15;                 % First signal frequency (Hz)
fm2 = 40;                 % Second signal frequency (Hz)

t = 0:1/fs:1-1/fs;        % Time vector (1 second duration)

% Analog signal
x = 5*sin(2*pi*fm1*t) + 5*sin(2*pi*fm2*t);

N = length(x);            % Number of samples

% FFT computation
Y = fft(x);
Y = fftshift(Y);          % Shift zero frequency to center
Y_mag = abs(Y)/N;         % Normalize magnitude

% Frequency axis
f = linspace(-fs/2, fs/2, N);

% Plotting
figure;

subplot(3,1,1);
plot(t, x);
xlabel('Time (s)');
ylabel('Amplitude');
title('Original Time-Domain Signal');
grid on;

subplot(3,1,2);
stem(f, Y_mag, 'filled');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Magnitude Spectrum');
grid on;

subplot(3,1,3);
plot(f, angle(Y));
xlabel('Frequency (Hz)');
ylabel('Phase (rad)');
title('Phase Spectrum');
grid on;
