% To perform convolution of two signals
x = [1 2 3 4];
h = [2 3 1];
y = conv(x, h);
l = length(x) + length(h) - 1;
n = 0:l-1;
stem(n, y);
title('Linear Convolution');
