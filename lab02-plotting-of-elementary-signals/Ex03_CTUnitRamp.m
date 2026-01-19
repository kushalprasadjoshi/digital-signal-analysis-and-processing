% To plot CT unit ramp signal
hold on;
for t = -10:0.01:10
    if t < 0
        plot(t, 0, 'd');
    else
        plot(t, t, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('Continous Time Unit Ramp Signal');