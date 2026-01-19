% To plot CT exponential signal using subplot
hold on;
t = -10:0.01:10;
c = input('Enter the value of c: ');

% Increasing exponential
a1 = 0.2;
x1 = c * exp(a1 * t);
subplot(3, 1, 1);
plot(t,x1,'r');
title('Increasing CT Exponential');
grid on;
xlabel('time');
ylabel('amplitude');

% Decreasing exponential
a2 = -0.2;
x2 = c * exp(a2 * t);
subplot(3, 1, 2);
plot(t,x2,'g');
title('Decreasing CT Exponential');
grid on;
xlabel('time');
ylabel('amplitude');

% DC signal
a3 = 0;
x3 = c * exp(a3 * t);
subplot(3, 1, 3);
plot(t,x3,'b');
title('DC Signal')
grid on;
xlabel('time');
ylabel('amplitude');

