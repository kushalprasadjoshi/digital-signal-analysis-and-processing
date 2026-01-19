% To perform convolution of two signals from user input
clc;
clear all;
close all;

a = input('Enter the starting point of x(n): ');
b = input('Enter the starting point of h(n): ');

x = input('Enter the elements of x(n): ');
h = input('Enter the elements of h(n): ');

y = conv(x,h);

% To plot input x(n)
subplot(3, 1, 1);
p = a:1:(a + length(x) - 1);
stem(p, x);
title('Input x(n)');

% To plot input h(n)
subplot(3, 1, 2);
q = b:1:(b + length(h) - 1);
stem(q, h);
title('Impulse Response');

% To plot output
subplot(3, 1, 3);
n = a + b : 1 : (a + b + length(y) - 1);
stem(n, y);
title('Output y(n)');
display(y);
