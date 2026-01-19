% To design Butterworth Bandpass Filter
alphap = 2;
alphas = 20;
wp = [0.2*pi, 0.4*pi];
ws = [0.1*pi, 0.5*pi];
[n, wn] = buttord(wp/pi, ws/pi, alphap, alphas);
[b, a] = butter(n, wn);
w = 0.1:0.01:pi;
[h, ph] = freqz(b, a, w);

m = 20 * log(abs(h));
an = angle(h);
subplot(2, 1, 1);
plot(ph/pi, m);
grid on;
ylabel('Gain in dB');
xlabel('Normalized Frequency');
subplot(2, 1, 2);
plot(ph/pi, an);
grid on;
ylabel('Phase in Radians');
xlabel('Normalized Frequency');