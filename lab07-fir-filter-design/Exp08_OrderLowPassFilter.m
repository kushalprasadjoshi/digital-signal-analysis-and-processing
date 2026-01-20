% Design 50th order high-pass filter
Fs = 1000;
Fn = Fs/2;
F_cutoff_normalized = 200/Fn;
N = 50;
window = hamming(N+1);
b = fir1(N, F_cutoff_normalized, 'high', window);
a = 1; % For FIR filter den is 1
freqz(b, a, 1024, Fs);
title('FIR lowpass filter freq response');

% Creating sample signal
t = 0:1/Fs:1;
x = sin(2*pi*50*t) + sin(2*pi*300*t);

% Applying filter to the signal
y = filter(b, a, x);
figure;
subplot(2, 1, 1);
plot(t, x);
title('Original Signal');
subplot(2, 1, 2);
plot(t, y);
title('Filtered Signal');