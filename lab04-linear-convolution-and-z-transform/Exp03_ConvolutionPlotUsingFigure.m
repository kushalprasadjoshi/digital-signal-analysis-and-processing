% To perform convolution of two signals from user input and visualize using figure
clc;
clear all;
close all;

a = input('Enter the starting point of x(n): ');
b = input('Enter the starting point of h(n): ');

x = input('Enter the elements of x(n): ');
h = input('Enter the elements of h(n): ');

y = conv(x,h);

% To plot input x(n)
figure(1);
p = a:1:(a + length(x) - 1);
stem(p, x);
title('Input x(n)');

% To plot input h(n)
figure(2);
q = b:1:(b + length(h) - 1);
stem(q, h);
title('Impulse Response');

% To plot output
figure(3);
n = a + b : 1 : (a + b + length(y) - 1);
stem(n, y);
title('Output y(n)');
display(y);
