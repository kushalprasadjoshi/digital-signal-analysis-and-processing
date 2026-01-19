% To design Butterworth Highpass Filter
alphap = 0.4;
alphas = 30;
fs = 400;
fp = 800;
ff = 2000;
omp = 2 * fp/ff;
oms = 2 * fs/ff;
[n, wn] = buttord(omp, oms, alphap, alphas);
[b, a] = butter(n, wn, 'high');

w = 0:0.01:pi;
[h, om] = freqz(b, a , w);
m = 20 * log(abs(h));
an = angle(h);
subplot(2, 1, 1);
plot(om/pi, m);
grid on;
ylabel('Gain in dB');
xlabel('Normalize Frequency');
subplot(2, 1, 2);
plot(om/pi, an);
grid on;
xlabel('Normalize Frequency');
ylabel('Phase in Radians');