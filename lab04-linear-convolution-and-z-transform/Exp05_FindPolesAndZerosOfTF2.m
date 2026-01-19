% H(z) = (1 - 0.565z^-1) / (1 - 1.131z^-1 + 0.64z^-2)

% To find poles and zeros of TF
n = [1 0.565 0];
d = [1 -1.131 0.64];
[z, p, k] = tf2zp(n, d);
disp('1. Zeros at: ');
disp(z);
disp('2. Poles at: ');
disp(p);

% Plot
figure(1);
zplane(n, d);
title('Z plane');

figure(2);
freqz(n, d);
title('Frequency Respose');

figure(3);
impz(n, d);
title('Impulse Response');