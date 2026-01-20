% FIR Filter High-Pass Design Kaiser Window
n = 20;
fp = 200;
fs = 600;
f = 1000;
wp = (fp/(f/2));
ws = (fs/(f/2));
window = kaiser(n+1);
b = fir1(n, wp,'high', window);
[M, w] = freqz(b, 1);
subplot(2, 2, 1);
plot(w/pi, 20*log(abs(M)));
xlabel('Normalized frequency');
ylabel('Magnitude in dB');
title('Magnitude response');

subplot(2, 1, 2);
plot(w/pi, angle(M));
xlabel('Normalised frequency');
ylabel('Phase');
title('Phase response');