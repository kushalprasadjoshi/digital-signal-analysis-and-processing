% To plot CT unit step signal
hold on;
for t = -10:0.01:10
    if t < 0
        plot(t, 0, 'd');
    else
        plot(t, 1, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('Continuous Time Unit Step');