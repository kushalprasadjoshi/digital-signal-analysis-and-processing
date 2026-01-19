% To design a low pass butterwoth filter
rp = 0.4; % Passband attenuation
rs = 30; % Stopband attenuation
fp = 400; % Passband edge frequency
fs = 800; % Stopband edge frequency
ff = 2000; % Sampling frequency
wp = 2 * pi * fp/ff; % Passband frequency in radian
ws = 2 * pi * fs/ff; % Stopband frequency in radian
[n, wn] = buttord(wp/pi, ws/pi, rp, rs); 
[b, a] = butter(n, wn);

w = 0:0.01:pi;
[h, om] = freqz(b, a, w);
an = angle(h);
m = 20 * log(abs(h)); % Convert to dB scale
subplot(2, 1, 1);
plot(om/pi, m);
grid on;
ylabel('Gain in dB');
xlabel('Normalized Frequency');
subplot(2, 1, 2);
plot(om/pi, an);
grid on;
xlabel('Normalized');
ylabel('Phase in Radian');


