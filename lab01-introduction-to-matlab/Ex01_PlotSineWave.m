% To plot sine wave
t = 0:0.001:2*pi;
x = sin(t);
plot(t, x, 'r');
xlabel('time');
ylabel('x(t)');
title('Sine Wave');
grid on;