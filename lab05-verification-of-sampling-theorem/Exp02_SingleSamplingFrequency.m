% Sampling Theorem Demonstration Using a Single Sampling Frequency
t = 0:0.001:1;
fm = input('Enter the frequency of input: ');
f = input('Enter the sampling frequency: ');
x = sin(2*pi*fm*t);

figure(1);
plot(t,x);
title('Message Signal');
n = 0:1/f:1;
x1 = sin (2*pi*fm*n);

figure(2);
stem(n, x1);
if f < 2*fm
    title('Undersampled');
else if f == 2 *fm
        title('Freq = Nyquist Rate');
    else
        title('Freq > Nyquist Rate');
    end
end
