t = 0:0.001:1;

fm  = input('Enter the message frequency (Hz): ');
fs1 = input('Enter sampling frequency < Nyquist rate: ');
fs2 = input('Enter sampling frequency = Nyquist rate: ');
fs3 = input('Enter sampling frequency > Nyquist rate: ');

x = sin(2*pi*fm*t);

figure;

subplot(4,2,1);
plot(t, x);
title('Original Message Signal');
xlabel('Time (s)');
ylabel('Amplitude');

% Undersampling
n = 0:1/fs1:1;
x1 = sin(2*pi*fm*n);

subplot(4,2,2);
stem(n, x1);
title('Undersampled Signal');
xlabel('Time (s)');

subplot(4,2,3);
plot(n, x1);
title('Reconstructed Undersampled Signal');

% Nyquist Rate
n = 0:1/fs2:1;
x1 = sin(2*pi*fm*n);

subplot(4,2,4);
stem(n, x1);
title('Sampling at Nyquist Rate');

subplot(4,2,5);
plot(n, x1);
title('Reconstruction at Nyquist Rate');

% Above Nyquist Rate
n = 0:1/fs3:1;
x1 = sin(2*pi*fm*n);

subplot(4,2,6);
stem(n, x1);
title('Sampling Above Nyquist Rate');

subplot(4,2,7);
plot(n, x1);
title('Properly Reconstructed Signal');
