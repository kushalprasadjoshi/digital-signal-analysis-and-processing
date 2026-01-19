% To plot CT exponential signal
hold on;
t = -10:0.01:10;
c = input('Enter the value of c: ');
a = input('Enter the value of a: ');
x = c * exp(a * t);
plot(t,x,'r');

grid on;
xlabel('time');
ylabel('amplitude');

if a > 0
    title('Increasing CT Exponential');
elseif a < 0
    title('Decreasing CT Exponential');
else
    title('DC Signal')
end
