t = 0:0.001:2*pi;

% To plot sine and cosine wave
x = sin(t);
y = cos(t);
plot(t, x, 'r', t, y, 'b');

legend('Sine Wave', 'Cosine Wave');
xlabel('time');
ylabel('x(t)');
title('Sine and Cosine Wave');
grid on;