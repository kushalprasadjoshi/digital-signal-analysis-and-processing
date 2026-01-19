clear all;
close all;
clc;

n = -10: 10;
x = exp(-0.1 * abs(n)) .* (n >= -5 & n <= 5);
figure('position', [100 100 1000 800]);

subplot(3, 3, 1);
stem(n, x, 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
title('Original Signal x[n]');
xlabel('n');
ylabel('amplitude');

% Time Shifting
k = 4;
n_shift = n - k;
x_delayed = exp(0.1 * abs(n_shift)) .* (n_shift >= -5 & n_shift <= 5);
x_advance = exp(-0.1 * abs(n+4)) .* ((n+4) >= -5 & (n+4) <= 5);

subplot(3, 3, 2);
stem(n, x_delayed, 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
title('Time Delayed Signal');
xlabel('n shifted');
ylabel('amplitude');

subplot(3, 3, 3);
stem(n, x_advance, 'LineWidth', 1.5);
xlabel('n shifted');
ylabel('amplitude');

% Time Reversal
x_folded = fliplr(x);
n_folded = -fliplr(n);

subplot(3, 3, 4);
stem(n_folded, x_folded, 'LineWidth', 1.5);
title('Time Folded Signal');
xlabel('n folded');
ylabel('amplitude');

% Time Scaling
a = 2;
n_comp = a * n;
x_comp = zeros(size(n));
for i=1:length(n)
    if abs(n_comp(i) == round(abs(n_comp(i))))
        idx = find(n == n_comp(i));
        if ~isempty(idx)
            x_comp(i) = x(idx);
        end
    end
end

subplot(3, 3, 5);
stem(n, x_comp, 'LineWidth', 1.5);
title('Time Compressed x[2n]');
xlabel('n');
ylabel('amplitude');

a = 2;
n_exp = n / a;
x_exp = zeros(size(n));
for i=1:length(n)
    if(abs(n_exp(i)) == round(abs(n_exp(i))))
        idx = find(n == n_exp(i));
        if ~isempty(idx)
            x_exp(i) = x(idx);
        end
    end
end

subplot(3, 3, 6);
stem(n, x_exp, 'LineWidth', 1.5);
title('Time Expanded x[n/2]');
xlabel('n');a
ylabel('amplitude');

% Amplitude Scaling
subplot(3, 3, 7);
stem(n, 2*x, 'LineWidth', 1.5);
title('Amplitude Scaling 2x[n]');
xlabel('n');
ylabel('amplitude');

subplot(3, 3, 8);
stem(n, x/2, 'LineWidth', 1.5);
title('Amplitude Scaling x[n]/2');
xlabel('n');
ylabel('amplitude');
